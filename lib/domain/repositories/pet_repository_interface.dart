import '../entities/pet.dart';

abstract class PetRepositoryInterface {
  Future<List<Pet>> getPets();
  Future<Pet> getPetById(String petId);
  Future<Pet> createPet(Map<String, dynamic> petData);
  Future<Pet> updatePet(String petId, Map<String, dynamic> petData);
  Future<void> deletePet(String petId);
  Future<Pet> uploadPetImage(String petId, String imagePath);
  Future<List<Pet>> searchPets(String query);
  Future<List<Pet>> getPetsByCategory(String category);
}
