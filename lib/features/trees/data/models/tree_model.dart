class Tree {
  final int treeId;
  final String commonName;
  final String scientificName;
  final String? family;
  final int? lifespanMin;
  final int? lifespanMax;
  final int? growthTimeMaturity;
  final String? description;
  final String? imageUrl;
  final List<String> categories;
  final GrowthConditions? growthConditions;
  final List<Distribution> distribution;
  final List<TreeFact> facts;

  Tree({
    required this.treeId,
    required this.commonName,
    required this.scientificName,
    this.family,
    this.lifespanMin,
    this.lifespanMax,
    this.growthTimeMaturity,
    this.description,
    this.imageUrl,
    required this.categories,
    this.growthConditions,
    required this.distribution,
    required this.facts,
  });

  factory Tree.fromJson(Map<String, dynamic> json) {
    return Tree(
      treeId: json['treeId'] ?? 0,
      commonName: json['commonName'] ?? '',
      scientificName: json['scientificName'] ?? '',
      family: json['family'],
      lifespanMin: json['lifespanMin'],
      lifespanMax: json['lifespanMax'],
      growthTimeMaturity: json['growthTimeMaturity'],
      description: json['description'],
      imageUrl: json['imageUrl'],
      categories: List<String>.from(json['categories'] ?? []),
      growthConditions: json['growthConditions'] != null
          ? GrowthConditions.fromJson(json['growthConditions'])
          : null,
      distribution: (json['distribution'] as List? ?? [])
          .map((e) => Distribution.fromJson(e))
          .toList(),
      facts: (json['facts'] as List? ?? [])
          .map((e) => TreeFact.fromJson(e))
          .toList(),
    );
  }

  String get lifespanText {
    if (lifespanMin != null && lifespanMax != null) {
      return '$lifespanMin - $lifespanMax years';
    } else if (lifespanMin != null) {
      return '$lifespanMin+ years';
    }
    return 'Unknown';
  }

  String get growthTimeText {
    if (growthTimeMaturity != null) {
      return '$growthTimeMaturity years to maturity';
    }
    return 'Growth time unknown';
  }
}

class TreeSummary {
  final int treeId;
  final String commonName;
  final String scientificName;
  final String? imageUrl;
  final List<String> categories;

  TreeSummary({
    required this.treeId,
    required this.commonName,
    required this.scientificName,
    this.imageUrl,
    required this.categories,
  });

  factory TreeSummary.fromJson(Map<String, dynamic> json) {
    return TreeSummary(
      treeId: json['treeId'] ?? 0,
      commonName: json['commonName'] ?? '',
      scientificName: json['scientificName'] ?? '',
      imageUrl: json['imageUrl'],
      categories: List<String>.from(json['categories'] ?? []),
    );
  }
}

class GrowthConditions {
  final String? sunlight;
  final String? soilType;
  final String? hardinessZone;
  final String? waterRequirements;
  final String? climate;

  GrowthConditions({
    this.sunlight,
    this.soilType,
    this.hardinessZone,
    this.waterRequirements,
    this.climate,
  });

  factory GrowthConditions.fromJson(Map<String, dynamic> json) {
    return GrowthConditions(
      sunlight: json['sunlight'],
      soilType: json['soilType'],
      hardinessZone: json['hardinessZone'],
      waterRequirements: json['waterRequirements'],
      climate: json['climate'],
    );
  }
}

class Distribution {
  final int distributionId;
  final String regionName;
  final String? country;
  final double? latitude;
  final double? longitude;
  final String? abundance;

  Distribution({
    required this.distributionId,
    required this.regionName,
    this.country,
    this.latitude,
    this.longitude,
    this.abundance,
  });

  factory Distribution.fromJson(Map<String, dynamic> json) {
    return Distribution(
      distributionId: json['distributionId'] ?? 0,
      regionName: json['regionName'] ?? '',
      country: json['country'],
      latitude: json['latitude']?.toDouble(),
      longitude: json['longitude']?.toDouble(),
      abundance: json['abundance'],
    );
  }
}

class TreeFact {
  final int factId;
  final String factType;
  final String factDescription;
  final String? significanceLevel;

  TreeFact({
    required this.factId,
    required this.factType,
    required this.factDescription,
    this.significanceLevel,
  });

  factory TreeFact.fromJson(Map<String, dynamic> json) {
    return TreeFact(
      factId: json['factId'] ?? 0,
      factType: json['factType'] ?? '',
      factDescription: json['factDescription'] ?? '',
      significanceLevel: json['significanceLevel'],
    );
  }
}