class Plant {
  final int id;
  final String? commonName;
  final String? scientificName;
  final String? family;
  final String? genus;
  final String? year;
  final String? bibliography;
  final String? author;
  final String? status;
  final bool? extinct;
  final String? imageUrl;
  final List<String> distributions;

  Plant({
    required this.id,
    this.commonName,
    this.scientificName,
    this.family,
    this.genus,
    this.year,
    this.bibliography,
    this.author,
    this.status,
    this.extinct,
    this.imageUrl,
    required this.distributions,
  });

  factory Plant.fromJson(Map<String, dynamic> json) {
    return Plant(
      id: json['id'] ?? 0,
      commonName: json['common_name'],
      scientificName: json['scientific_name'],
      family: json['family'],
      genus: json['genus'],
      year: json['year'],
      bibliography: json['bibliography'],
      author: json['author'],
      status: json['status'],
      extinct: json['extinct'],
      imageUrl: json['image_url'],
      distributions: (json['distributions'] as List? ?? [])
          .map((d) => d['name']?.toString() ?? '')
          .toList(),
    );
  }

  String get displayName => commonName ?? scientificName ?? 'Unknown Plant';
  String get displayScientificName => scientificName ?? 'Unknown';
}

class PlantResponse {
  final List<Plant> data;
  final Map<String, dynamic>? links;
  final int? currentPage;
  final int? totalPages;

  PlantResponse({
    required this.data,
    this.links,
    this.currentPage,
    this.totalPages,
  });

  factory PlantResponse.fromJson(Map<String, dynamic> json) {
    final dataList = (json['data'] as List? ?? [])
        .map((plant) => Plant.fromJson(plant))
        .toList();

    return PlantResponse(
      data: dataList,
      links: json['links'],
      currentPage: json['links']?['current_page'],
      totalPages: json['links']?['total_pages'],
    );
  }
}
