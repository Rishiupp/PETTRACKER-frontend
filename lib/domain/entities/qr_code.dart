class QrCode {
  final String id;
  final String code;
  final String? petId;
  final String? petName;
  final String? ownerId;
  final String? ownerName;
  final String status;
  final DateTime? lastScannedAt;
  final String? lastScannedBy;
  final String? lastScannedLocation;
  final Map<String, dynamic>? locationData;
  final DateTime createdAt;
  final DateTime updatedAt;
  final bool isActive;
  final String? description;
  final Map<String, dynamic>? metadata;

  QrCode({
    required this.id,
    required this.code,
    this.petId,
    this.petName,
    this.ownerId,
    this.ownerName,
    required this.status,
    this.lastScannedAt,
    this.lastScannedBy,
    this.lastScannedLocation,
    this.locationData,
    required this.createdAt,
    required this.updatedAt,
    required this.isActive,
    this.description,
    this.metadata,
  });

  QrCode copyWith({
    String? id,
    String? code,
    String? petId,
    String? petName,
    String? ownerId,
    String? ownerName,
    String? status,
    DateTime? lastScannedAt,
    String? lastScannedBy,
    String? lastScannedLocation,
    Map<String, dynamic>? locationData,
    DateTime? createdAt,
    DateTime? updatedAt,
    bool? isActive,
    String? description,
    Map<String, dynamic>? metadata,
  }) {
    return QrCode(
      id: id ?? this.id,
      code: code ?? this.code,
      petId: petId ?? this.petId,
      petName: petName ?? this.petName,
      ownerId: ownerId ?? this.ownerId,
      ownerName: ownerName ?? this.ownerName,
      status: status ?? this.status,
      lastScannedAt: lastScannedAt ?? this.lastScannedAt,
      lastScannedBy: lastScannedBy ?? this.lastScannedBy,
      lastScannedLocation: lastScannedLocation ?? this.lastScannedLocation,
      locationData: locationData ?? this.locationData,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      isActive: isActive ?? this.isActive,
      description: description ?? this.description,
      metadata: metadata ?? this.metadata,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is QrCode && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;

  @override
  String toString() {
    return 'QrCode(id: $id, code: $code, petId: $petId, status: $status)';
  }
}
