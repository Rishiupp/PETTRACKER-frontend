// lib/presentation/registration/screens/pet_info_screen.dart

import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/colors.dart';
import '../../../core/router/app_router.dart';
import '../../common/widgets/custom_button.dart';
import '../../common/widgets/custom_text_field.dart';
import '../providers/registration_provider.dart';

class PetInfoScreen extends StatefulWidget {
  const PetInfoScreen({Key? key}) : super(key: key);

  @override
  State<PetInfoScreen> createState() => _PetInfoScreenState();
}

class _PetInfoScreenState extends State<PetInfoScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _petNameController = TextEditingController();
  final TextEditingController _dobController = TextEditingController();
  final TextEditingController _rabiesController = TextEditingController();

  String? _selectedGender;
  String? _selectedBreed;
  DateTime? _dateOfBirth;
  String? _selectedAge;
  String? _selectedRabiesStatus;
  DateTime? _rabiesDate;
  String? _selectedDoctor;
  File? _petPhoto;
  bool _acceptTerms = false;

  final List<String> _genderOptions = ['Male', 'Female'];
  final List<String> _breedOptions = ['Persian', 'Siamese', 'Maine Coon', 'British Shorthair'];
  final List<String> _ageOptions = ['0-1 year', '1-3 years', '3-5 years', '5+ years'];
  final List<String> _doctorOptions = [
    'Dr. Sharma - City Vet Clinic',
    'Dr. Patel - Pet Care Hospital',
    'Dr. Gupta - Animal Healthcare',
  ];

  @override
  void dispose() {
    _petNameController.dispose();
    _dobController.dispose();
    _rabiesController.dispose();
    super.dispose();
  }

  Future<void> _selectDate(bool isRabiesDate) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );

    if (picked != null) {
      setState(() {
        if (isRabiesDate) {
          _rabiesDate = picked;
          _rabiesController.text = '${picked.day}/${picked.month}/${picked.year}';
        } else {
          _dateOfBirth = picked;
          _dobController.text = '${picked.day}/${picked.month}/${picked.year}';
        }
      });
    }
  }

  Future<void> _pickImage() async {
    // TODO: Implement image picker
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Image picker not implemented')),
    );
  }

  void _proceed() {
    if (_formKey.currentState!.validate() && _acceptTerms) {
      final registrationProvider =
          Provider.of<RegistrationProvider>(context, listen: false);
      registrationProvider.setPetData({
        'name': _petNameController.text,
        'gender': _selectedGender,
        'breed': _selectedBreed,
        'dateOfBirth': _dateOfBirth?.toIso8601String(),
        'age': _selectedAge,
        'rabiesStatus': _selectedRabiesStatus,
        'rabiesDate': _rabiesDate?.toIso8601String(),
        'doctor': _selectedDoctor,
      });

      Navigator.pushNamed(context, AppRouter.checkout);
    } else if (!_acceptTerms) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please accept the terms and conditions'),
          backgroundColor: AppColors.error,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pet Information'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: GestureDetector(
                    onTap: _pickImage,
                    child: Container(
                      width: 120,
                      height: 120,
                      decoration: BoxDecoration(
                        color: AppColors.background,
                        border: Border.all(color: AppColors.divider),
                        borderRadius: BorderRadius.circular(60),
                      ),
                      child: const Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.camera_alt,
                            size: 40,
                            color: AppColors.textSecondary,
                          ),
                          SizedBox(height: 8),
                          Text(
                            'Pet Photo',
                            style: TextStyle(
                              fontSize: 12,
                              color: AppColors.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                CustomTextField(
                  label: 'Pet Name',
                  hint: 'Enter your pet name',
                  controller: _petNameController,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter pet name';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),
                DropdownButtonFormField<String>(
                  value: _selectedGender,
                  decoration: const InputDecoration(
                    labelText: 'Gender',
                    filled: true,
                    fillColor: Colors.white,
                  ),
                  items: _genderOptions
                      .map((gender) => DropdownMenuItem(
                            value: gender,
                            child: Text(gender),
                          ))
                      .toList(),
                  onChanged: (value) => setState(() => _selectedGender = value),
                  validator: (value) => value == null || value.isEmpty
                      ? 'Please select gender'
                      : null,
                ),
                const SizedBox(height: 16),
                DropdownButtonFormField<String>(
                  value: _selectedBreed,
                  decoration: const InputDecoration(
                    labelText: 'Breed',
                    filled: true,
                    fillColor: Colors.white,
                  ),
                  items: _breedOptions
                      .map((breed) => DropdownMenuItem(
                            value: breed,
                            child: Text(breed),
                          ))
                      .toList(),
                  onChanged: (value) => setState(() => _selectedBreed = value),
                  validator: (value) => value == null || value.isEmpty
                      ? 'Please select breed'
                      : null,
                ),
                const SizedBox(height: 16),
                CustomTextField(
                  label: 'Date Of Birth',
                  hint: 'dd/mm/yyyy',
                  readOnly: true,
                  onTap: () => _selectDate(false),
                  controller: _dobController,
                  suffixIcon: const Icon(Icons.calendar_today),
                  validator: (value) => _dateOfBirth == null
                      ? 'Please select date of birth'
                      : null,
                ),
                const SizedBox(height: 16),
                DropdownButtonFormField<String>(
                  value: _selectedAge,
                  decoration: const InputDecoration(
                    labelText: 'Age As On Date Of Registration',
                    filled: true,
                    fillColor: Colors.white,
                  ),
                  items: _ageOptions
                      .map((age) => DropdownMenuItem(
                            value: age,
                            child: Text(age),
                          ))
                      .toList(),
                  onChanged: (value) => setState(() => _selectedAge = value),
                  validator: (value) => value == null || value.isEmpty
                      ? 'Please select age'
                      : null,
                ),
                const SizedBox(height: 24),
                const Text(
                  'Date Of Last Rabies Vaccination',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 16),
                CustomTextField(
                  label: 'Vaccination Date',
                  hint: 'dd/mm/yyyy',
                  readOnly: true,
                  onTap: () => _selectDate(true),
                  controller: _rabiesController,
                  suffixIcon: const Icon(Icons.calendar_today),
                ),
                const SizedBox(height: 16),
                DropdownButtonFormField<String>(
                  value: _selectedDoctor,
                  decoration: const InputDecoration(
                    labelText: 'Veterinary Doctor Name',
                    filled: true,
                    fillColor: Colors.white,
                  ),
                  items: _doctorOptions
                      .map((doctor) => DropdownMenuItem(
                            value: doctor,
                            child: Text(doctor),
                          ))
                      .toList(),
                  onChanged: (value) => setState(() => _selectedDoctor = value),
                ),
                const SizedBox(height: 24),
                CheckboxListTile(
                  value: _acceptTerms,
                  onChanged: (value) => setState(() => _acceptTerms = value ?? false),
                  title: const Text(
                    'I accept Terms And Condition',
                    style: TextStyle(fontSize: 14),
                  ),
                  controlAffinity: ListTileControlAffinity.leading,
                  contentPadding: EdgeInsets.zero,
                ),
                const SizedBox(height: 24),
                CustomButton(
                  text: 'Next',
                  onPressed: _proceed,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
