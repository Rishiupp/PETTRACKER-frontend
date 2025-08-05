import '../../repositories/pet_repository_interface.dart';
import '../../entities/pet.dart';

class GetPetsUseCase {
  final PetRepositoryInterface _petRepository;

  GetPetsUseCase(this._petRepository);

  Future<List<Pet>> call() async {
    try {
      return await _petRepository.getPets();
    } catch (e) {
      throw Exception('Failed to get pets: $e');
    }
  }
}
