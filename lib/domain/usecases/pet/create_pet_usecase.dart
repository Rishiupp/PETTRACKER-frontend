import '../../repositories/pet_repository_interface.dart';
import '../../entities/pet.dart';

class CreatePetUseCase {
  final PetRepositoryInterface _petRepository;

  CreatePetUseCase(this._petRepository);

  Future<Pet> call(Map<String, dynamic> petData) async {
    try {
      return await _petRepository.createPet(petData);
    } catch (e) {
      throw Exception('Failed to create pet: $e');
    }
  }
}
