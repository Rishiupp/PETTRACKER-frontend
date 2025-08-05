// import '../../domain/entities/pet.dart';
// import '../../domain/repositories/pet_repository_interface.dart';
// import '../datasources/remote/pet_remote_datasource.dart';
// import '../datasources/local/local_storage.dart';
// import '../models/pet_model.dart';

// class PetRepository implements PetRepositoryInterface {
//   final PetRemoteDataSource _remoteDataSource;
//   final LocalStorage _localStorage;

//   PetRepository(this._remoteDataSource, this._localStorage);

//   @override
//   Future<List<Pet>> getPets() async {
//     try {
//       final List<PetModel> petModels = await _remoteDataSource.getPets();
//       return petModels.map((model) => model.toEntity()).toList();
//     } catch (e) {
//       throw Exception('Failed to get pets: $e');
//     }
//   }

//   @override
//   Future<Pet> getPetById(String petId) async {
//     try {
//       final PetModel petModel = await _remoteDataSource.getPetById(petId);
//       return petModel.toEntity();
//     } catch (e) {
//       throw Exception('Failed to get pet: $e');
//     }
//   }

//   @override
//   Future<Pet> createPet(Map<String, dynamic> petData) async {
//     try {
//       final PetModel petModel = await _remoteDataSource.createPet(petData);
//       return petModel.toEntity();
//     } catch (e) {
//       throw Exception('Failed to create pet: $e');
//     }
//   }

//   @override
//   Future<Pet> updatePet(String petId, Map<String, dynamic> petData) async {
//     try {
//       final PetModel petModel = await _remoteDataSource.updatePet(petId, petData);
//       return petModel.toEntity();
//     } catch (e) {
//       throw Exception('Failed to update pet: $e');
//     }
//   }

//   @override
//   Future<void> deletePet(String petId) async {
//     try {
//       await _remoteDataSource.deletePet(petId);
//     } catch (e) {
//       throw Exception('Failed to delete pet: $e');
//     }
//   }

//   @override
//   Future<Pet> uploadPetImage(String petId, String imagePath) async {
//     try {
//       final PetModel petModel = await _remoteDataSource.uploadPetImage(petId, imagePath);
//       return petModel.toEntity();
//     } catch (e) {
//       throw Exception('Failed to upload pet image: $e');
//     }
//   }

//   @override
//   Future<List<Pet>> searchPets(String query) async {
//     try {
//       final List<PetModel> petModels = await _remoteDataSource.searchPets(query);
//       return petModels.map((model) => model.toEntity()).toList();
//     } catch (e) {
//       throw Exception('Failed to search pets: $e');
//     }
//   }

//   @override
//   Future<List<Pet>> getPetsByCategory(String category) async {
//     try {
//       final List<PetModel> petModels = await _remoteDataSource.getPetsByCategory(category);
//       return petModels.map((model) => model.toEntity()).toList();
//     } catch (e) {
//       throw Exception('Failed to get pets by category: $e');
//     }
//   }
// }
