// Country Explorer — the whole app. Entry point, the searchable list screen
// (StatefulWidget + FutureBuilder + ListView.builder), and the detail screen
// reached via Navigator. Run with `flutter run`.

import 'package:flutter/material.dart';
import 'country.dart';
import 'api.dart';

void main() => runApp(const CountryExplorerApp());

class CountryExplorerApp extends StatelessWidget {
  const CountryExplorerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Country Explorer',
      theme: ThemeData(
        colorSchemeSeed: const Color(0xFF84CC16), // lime — matches the series
        useMaterial3: true,
      ),
      home: const CountryListScreen(),
    );
  }
}

class CountryListScreen extends StatefulWidget {
  const CountryListScreen({super.key});
  @override
  State<CountryListScreen> createState() => _CountryListScreenState();
}

class _CountryListScreenState extends State<CountryListScreen> {
  late final Future<List<Country>> _future; // kicked off once in initState
  String _query = '';

  @override
  void initState() {
    super.initState();
    _future = fetchCountries();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('🌍 Countries'),
        backgroundColor: const Color(0xFF84CC16),
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              decoration: const InputDecoration(
                hintText: 'Search a country…',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
              // setState → build() re-runs with the new query → list re-filters
              onChanged: (v) => setState(() => _query = v.toLowerCase()),
            ),
          ),
          Expanded(
            child: FutureBuilder<List<Country>>(
              future: _future,
              builder: (context, snap) {
                if (snap.hasError) {
                  return Center(child: Text('Error: ${snap.error}'));
                }
                if (!snap.hasData) {
                  return const Center(child: CircularProgressIndicator());
                }
                final list = snap.data!
                    .where((c) => c.name.toLowerCase().contains(_query))
                    .toList();
                return ListView.builder( // lazy: only builds visible rows
                  itemCount: list.length,
                  itemBuilder: (context, i) {
                    final c = list[i];
                    return ListTile(
                      leading: c.flagUrl.isEmpty
                          ? const Text('🏳️')
                          : Image.network(c.flagUrl, width: 40),
                      title: Text(c.name),
                      subtitle: Text('${c.capital} · ${c.region}'),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => DetailScreen(c)),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class DetailScreen extends StatelessWidget {
  final Country country;
  const DetailScreen(this.country, {super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(country.name)),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (country.flagUrl.isNotEmpty)
              Image.network(country.flagUrl, height: 120),
            const SizedBox(height: 20),
            _row('Capital', country.capital),
            _row('Region', country.region),
            _row('Population', country.population.toString()),
          ],
        ),
      ),
    );
  }

  Widget _row(String label, String value) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label, style: const TextStyle(color: Colors.grey)),
            Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),
      );
}
