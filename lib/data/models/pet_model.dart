class PetModel {
  final String id;
  final String userId;
  final String name;
  final String species;
  final String breed;
  final String gender;
  final DateTime dateOfBirth;
  final String? age;
  final String? imageUrl;
  final String? qrCodeId;
  final List<VaccinationModel> vaccinations;
  final DateTime createdAt;
  final DateTime updatedAt;

  PetModel({
    required this.id,
    required this.userId,
    required this.name,
    required this.species,
    required this.breed,
    required this.gender,
    required this.dateOfBirth,
    this.age,
    this.imageUrl,
    this.qrCodeId,
    required this.vaccinations,
    required this.createdAt,
    required this.updatedAt,
  });

  factory PetModel.fromJson(Map<String, dynamic> json) {
    return PetModel(
      id: json['id'] ?? '',
      userId: json['userId'] ?? '',
      name: json['name'] ?? '',
      species: json['species'] ?? '',
      breed: json['breed'] ?? '',
      gender: json['gender'] ?? '',
      dateOfBirth: DateTime.parse(json['dateOfBirth'] ?? DateTime.now().toIso8601String()),
      age: json['age'],
      imageUrl: json['imageUrl'],
      qrCodeId: json['qrCodeId'],
      vaccinations: (json['vaccinations'] as List? ?? [])
          .map((v) => VaccinationModel.fromJson(v))
          .toList(),
      createdAt: DateTime.parse(json['createdAt'] ?? DateTime.now().toIso8601String()),
      updatedAt: DateTime.parse(json['updatedAt'] ?? DateTime.now().toIso8601String()),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userId': userId,
      'name': name,
      'species': species,
      'breed': breed,
      'gender': gender,
      'dateOfBirth': dateOfBirth.toIso8601String(),
      'age': age,
      'imageUrl': imageUrl,
      'qrCodeId': qrCodeId,
      'vaccinations': vaccinations.map((v) => v.toJson()).toList(),
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }
}

class VaccinationModel {
  final String id;
  final String vaccineName;
  final DateTime date;
  final DateTime? nextDueDate;
  final String? veterinarian;
  final String? notes;

  VaccinationModel({
    required this.id,
    required this.vaccineName,
    required this.date,
    this.nextDueDate,
    this.veterinarian,
    this.notes,
  });

  factory VaccinationModel.fromJson(Map<String, dynamic> json) {
    return VaccinationModel(
      id: json['id'] ?? '',
      vaccineName: json['vaccineName'] ?? '',
      date: DateTime.parse(json['date'] ?? DateTime.now().toIso8601String()),
      nextDueDate: json['nextDueDate'] != null ? DateTime.parse(json['nextDueDate']) : null,
      veterinarian: json['veterinarian'],
      notes: json['notes'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'vaccineName': vaccineName,
      'date': date.toIso8601String(),
      'nextDueDate': nextDueDate?.toIso8601String(),
      'veterinarian': veterinarian,
      'notes': notes,
    };
  }
}
