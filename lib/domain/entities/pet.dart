class Pet {
  final String id;
  final String name;
  final String species;
  final String breed;
  final String? color;
  final DateTime? dateOfBirth;
  final String? gender;
  final double? weight;
  final String? microchipNumber;
  final String? ownerId;
  final String? ownerName;
  final String? profileImage;
  final List<String>? images;
  final Map<String, dynamic>? medicalInfo;
  final Map<String, dynamic>? behaviorInfo;
  final List<String>? tags;
  final String status;
  final DateTime createdAt;
  final DateTime updatedAt;
  final bool isActive;
  final String? qrCodeId;

  Pet({
    required this.id,
    required this.name,
    required this.species,
    required this.breed,
    this.color,
    this.dateOfBirth,
    this.gender,
    this.weight,
    this.microchipNumber,
    this.ownerId,
    this.ownerName,
    this.profileImage,
    this.images,
    this.medicalInfo,
    this.behaviorInfo,
    this.tags,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
    required this.isActive,
    this.qrCodeId,
  });

  Pet copyWith({
    String? id,
    String? name,
    String? species,
    String? breed,
    String? color,
    DateTime? dateOfBirth,
    String? gender,
    double? weight,
    String? microchipNumber,
    String? ownerId,
    String? ownerName,
    String? profileImage,
    List<String>? images,
    Map<String, dynamic>? medicalInfo,
    Map<String, dynamic>? behaviorInfo,
    List<String>? tags,
    String? status,
    DateTime? createdAt,
    DateTime? updatedAt,
    bool? isActive,
    String? qrCodeId,
  }) {
    return Pet(
      id: id ?? this.id,
      name: name ?? this.name,
      species: species ?? this.species,
      breed: breed ?? this.breed,
      color: color ?? this.color,
      dateOfBirth: dateOfBirth ?? this.dateOfBirth,
      gender: gender ?? this.gender,
      weight: weight ?? this.weight,
      microchipNumber: microchipNumber ?? this.microchipNumber,
      ownerId: ownerId ?? this.ownerId,
      ownerName: ownerName ?? this.ownerName,
      profileImage: profileImage ?? this.profileImage,
      images: images ?? this.images,
      medicalInfo: medicalInfo ?? this.medicalInfo,
      behaviorInfo: behaviorInfo ?? this.behaviorInfo,
      tags: tags ?? this.tags,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      isActive: isActive ?? this.isActive,
      qrCodeId: qrCodeId ?? this.qrCodeId,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Pet && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;

  @override
  String toString() {
    return 'Pet(id: $id, name: $name, species: $species, breed: $breed)';
  }
}
