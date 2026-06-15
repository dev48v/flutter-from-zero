// One async function that fetches + parses countries. Returns a Future the UI
// hands straight to a FutureBuilder — no manual loading flags anywhere.

import 'dart:convert';
import 'package:http/http.dart' as http;
import 'country.dart';

Future<List<Country>> fetchCountries() async {
  // free, no API key. ask only for the fields we render → smaller payload.
  final url = Uri.parse(
    'https://restcountries.com/v3.1/all?fields=name,capital,population,region,flags',
  );
  final res = await http.get(url);
  if (res.statusCode != 200) {
    throw Exception('Failed to load countries (${res.statusCode})');
  }
  final List data = jsonDecode(res.body) as List;
  final countries = data
      .map((c) => Country.fromJson(c as Map<String, dynamic>))
      .toList();
  countries.sort((a, b) => a.name.compareTo(b.name));
  return countries;
}
