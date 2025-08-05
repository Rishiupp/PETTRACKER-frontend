// lib/presentation/auth/screens/parent_selection_screen.dart

import 'package:flutter/material.dart';
import '../../../core/constants/colors.dart';
import '../../../core/router/app_router.dart';
import '../../common/widgets/custom_button.dart';
import '../widgets/pet_parent_card.dart';

class ParentSelectionScreen extends StatefulWidget {
  const ParentSelectionScreen({Key? key}) : super(key: key);

  @override
  State<ParentSelectionScreen> createState() => _ParentSelectionScreenState();
}

class _ParentSelectionScreenState extends State<ParentSelectionScreen> {
  int _selectedIndex = -1;

  final List<ParentOption> _options = [
    ParentOption(
      title: 'Be a responsible\npet parent',
      subtitle: 'Tag, Protect, Relax',
      imagePath: 'assets/images/parent1.png',
    ),
    ParentOption(
      title: 'Register them once,\nprotect them for life',
      subtitle: 'Enter Phone/Email',
      imagePath: 'assets/images/parent2.png',
    ),
    ParentOption(
      title: 'If they\'re lost, we\nhelp bring them home',
      subtitle: 'Enter Phone/Email',
      imagePath: 'assets/images/parent3.png',
    ),
    ParentOption(
      title: 'Care for them\nlike they care for you',
      subtitle: 'Enter Phone/Email',
      imagePath: 'assets/images/parent4.png',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Select Your Role'),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Choose how you want to continue',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 24),
              Expanded(
                child: ListView.builder(
                  itemCount: _options.length,
                  itemBuilder: (context, index) {
                    return PetParentCard(
                      title: _options[index].title,
                      subtitle: _options[index].subtitle,
                      imagePath: _options[index].imagePath,
                      isSelected: _selectedIndex == index,
                      onTap: () {
                        setState(() {
                          _selectedIndex = index;
                        });
                      },
                    );
                  },
                ),
              ),
              CustomButton(
                text: 'Continue',
                onPressed: _selectedIndex == -1
                    ? () {}
                    : () {
                        Navigator.pushNamed(context, AppRouter.mainNavigation);
                      },
                backgroundColor:
                    _selectedIndex == -1 ? AppColors.disabled : AppColors.secondary,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ParentOption {
  final String title;
  final String subtitle;
  final String imagePath;

  ParentOption({
    required this.title,
    required this.subtitle,
    required this.imagePath,
  });
}