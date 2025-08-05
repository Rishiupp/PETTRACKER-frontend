// lib/presentation/pets/screens/my_pets_screen.dart

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/colors.dart';
import '../../../core/router/app_router.dart';
import '../../common/widgets/custom_button.dart';
import '../../common/widgets/loading_widget.dart';
import '../../common/widgets/error_widget.dart';
import '../providers/pet_provider.dart';
import '../widgets/pet_card.dart';

class MyPetsScreen extends StatefulWidget {
  const MyPetsScreen({Key? key}) : super(key: key);

  @override
  State<MyPetsScreen> createState() => _MyPetsScreenState();
}

class _MyPetsScreenState extends State<MyPetsScreen> {
  @override
  void initState() {
    super.initState();
    _loadPets();
  }

  Future<void> _loadPets() async {
    final petProvider = Provider.of<PetProvider>(context, listen: false);
    await petProvider.loadPets();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Pets'),
      ),
      body: Consumer<PetProvider>(
        builder: (context, petProvider, child) {
          if (petProvider.isLoading) {
            return const LoadingWidget(message: 'Loading your pets...');
          }

          if (petProvider.error != null) {
            return CustomErrorWidget(
              message: petProvider.error!,
              onRetry: _loadPets,
            );
          }

          if (petProvider.pets.isEmpty) {
            return _buildEmptyState();
          }

          return RefreshIndicator(
            onRefresh: _loadPets,
            child: ListView.builder(
              padding: const EdgeInsets.all(24),
              itemCount: petProvider.pets.length,
              itemBuilder: (context, index) {
                final pet = petProvider.pets[index];
                return PetCard(
                  pet: pet,
                  onTap: () {
                    Navigator.pushNamed(
                      context,
                      AppRouter.petDetails,
                      arguments: pet['id'],
                    );
                  },
                  onBuyTags: () {
                    Navigator.pushNamed(
                      context,
                      AppRouter.petCheckout,
                      arguments: {'petData': pet},
                    );
                  },
                );
              },
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.pushNamed(context, AppRouter.addPet);
        },
        label: const Text('Add New Pet'),
        icon: const Icon(Icons.add),
        backgroundColor: AppColors.secondary,
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.pets,
              size: 100,
              color: AppColors.textSecondary.withOpacity(0.5),
            ),
            const SizedBox(height: 24),
            const Text(
              'No pets yet added',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Add your first pet to get started',
              style: TextStyle(
                fontSize: 16,
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: 32),
            CustomButton(
              text: 'Add my Pet',
              onPressed: () {
                Navigator.pushNamed(context, AppRouter.addPet);
              },
              width: 200,
            ),
          ],
        ),
      ),
    );
  }
}