class QrCodeModel {
  final String id;
  final String code;
  final String? petId;
  final bool isActive;
  final List<ScanModel> scans;
  final DateTime createdAt;
  final DateTime updatedAt;

  QrCodeModel({
    required this.id,
    required this.code,
    this.petId,
    required this.isActive,
    required this.scans,
    required this.createdAt,
    required this.updatedAt,
  });

  factory QrCodeModel.fromJson(Map<String, dynamic> json) {
    return QrCodeModel(
      id: json['id'] ?? '',
      code: json['code'] ?? '',
      petId: json['petId'],
      isActive: json['isActive'] ?? false,
      scans: (json['scans'] as List? ?? [])
          .map((s) => ScanModel.fromJson(s))
          .toList(),
      createdAt: DateTime.parse(json['createdAt'] ?? DateTime.now().toIso8601String()),
      updatedAt: DateTime.parse(json['updatedAt'] ?? DateTime.now().toIso8601String()),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'code': code,
      'petId': petId,
      'isActive': isActive,
      'scans': scans.map((s) => s.toJson()).toList(),
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }
}

class ScanModel {
  final String id;
  final String qrCodeId;
  final LocationModel location;
  final Map<String, dynamic>? scanner;
  final DateTime timestamp;

  ScanModel({
    required this.id,
    required this.qrCodeId,
    required this.location,
    this.scanner,
    required this.timestamp,
  });

  factory ScanModel.fromJson(Map<String, dynamic> json) {
    return ScanModel(
      id: json['id'] ?? '',
      qrCodeId: json['qrCodeId'] ?? '',
      location: LocationModel.fromJson(json['location'] ?? {}),
      scanner: json['scanner'],
      timestamp: DateTime.parse(json['timestamp'] ?? DateTime.now().toIso8601String()),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'qrCodeId': qrCodeId,
      'location': location.toJson(),
      'scanner': scanner,
      'timestamp': timestamp.toIso8601String(),
    };
  }
}

class LocationModel {
  final double lat;
  final double lng;
  final String? address;

  LocationModel({
    required this.lat,
    required this.lng,
    this.address,
  });

  factory LocationModel.fromJson(Map<String, dynamic> json) {
    return LocationModel(
      lat: (json['lat'] ?? 0).toDouble(),
      lng: (json['lng'] ?? 0).toDouble(),
      address: json['address'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'lat': lat,
      'lng': lng,
      'address': address,
    };
  }
}

