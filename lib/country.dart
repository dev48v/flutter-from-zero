// The data model. One class that knows how to build itself from the API's JSON.
// Keeping parsing in `fromJson` means the rest of the app never touches raw maps.

class Country {
  final String name;
  final String capital;
  final String region;
  final int population;
  final String flagUrl;

  Country({
    required this.name,
    required this.capital,
    required this.region,
    required this.population,
    required this.flagUrl,
  });

  // REST Countries v3.1 nests things, so we dig in defensively with `?` and `??`.
  factory Country.fromJson(Map<String, dynamic> json) {
    final caps = json['capital'] as List?;
    return Country(
      name: json['name']?['common'] as String? ?? 'Unknown',
      capital: (caps != null && caps.isNotEmpty) ? caps.first as String : '—',
      region: json['region'] as String? ?? '—',
      population: json['population'] as int? ?? 0,
      flagUrl: json['flags']?['png'] as String? ?? '',
    );
  }
}
