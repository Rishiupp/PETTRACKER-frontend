import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../../../core/constants/colors.dart';
import '../../../core/constants/app_constants.dart';
import '../../common/widgets/custom_text_field.dart';
import '../../common/widgets/custom_button.dart';

class PetInfoForm extends StatefulWidget {
  final Map<String, dynamic>? initialData;
  final Function(Map<String, dynamic>) onSubmit;
  final bool isLoading;

  const PetInfoForm({
    Key? key,
    this.initialData,
    required this.onSubmit,
    this.isLoading = false,
  }) : super(key: key);

  @override
  State<PetInfoForm> createState() => _PetInfoFormState();
}

class _PetInfoFormState extends State<PetInfoForm> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _breedController = TextEditingController();
  final _colorController = TextEditingController();
  final _weightController = TextEditingController();
  final _microchipController = TextEditingController();
  
  String? _selectedSpecies;
  String? _selectedGender;
  DateTime? _selectedDate;
  String? _selectedImagePath;

  final List<String> _species = ['Dog', 'Cat', 'Bird', 'Fish', 'Rabbit', 'Other'];
  final List<String> _genders = ['Male', 'Female', 'Unknown'];

  @override
  void initState() {
    super.initState();
    if (widget.initialData != null) {
      _populateForm();
    }
  }

  void _populateForm() {
    final data = widget.initialData!;
    _nameController.text = data['name'] ?? '';
    _breedController.text = data['breed'] ?? '';
    _colorController.text = data['color'] ?? '';
    _weightController.text = data['weight']?.toString() ?? '';
    _microchipController.text = data['microchipNumber'] ?? '';
    _selectedSpecies = data['species'];
    _selectedGender = data['gender'];
    if (data['dateOfBirth'] != null) {
      _selectedDate = DateTime.parse(data['dateOfBirth']);
    }
    _selectedImagePath = data['profileImage'];
  }

  Future<void> _pickImage() async {
    final ImagePicker picker = ImagePicker();
    final XFile? image = await picker.pickImage(source: ImageSource.gallery);
    
    if (image != null) {
      setState(() {
        _selectedImagePath = image.path;
      });
    }
  }

  void _selectDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );
    
    if (picked != null) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      final formData = {
        'name': _nameController.text.trim(),
        'species': _selectedSpecies,
        'breed': _breedController.text.trim(),
        'color': _colorController.text.trim(),
        'gender': _selectedGender,
        'weight': _weightController.text.isNotEmpty 
            ? double.tryParse(_weightController.text) 
            : null,
        'microchipNumber': _microchipController.text.trim(),
        'dateOfBirth': _selectedDate?.toIso8601String(),
        'profileImage': _selectedImagePath,
      };
      
      widget.onSubmit(formData);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Profile Image Section
          Center(
            child: GestureDetector(
              onTap: _pickImage,
              child: Container(
                width: 120,
                height: 120,
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.circular(60),
                  border: Border.all(color: AppColors.primary, width: 2),
                ),
                child: _selectedImagePath != null
                    ? ClipRRect(
                        borderRadius: BorderRadius.circular(58),
                        child: Image.asset(
                          _selectedImagePath!,
                          fit: BoxFit.cover,
                        ),
                      )
                    : Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.camera_alt,
                            size: 40,
                            color: Colors.grey[600],
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Add Photo',
                            style: TextStyle(
                              color: Colors.grey[600],
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
              ),
            ),
          ),
          
          const SizedBox(height: 24),
          
          // Name Field
          CustomTextField(
            controller: _nameController,
            label: 'Pet Name',
            hint: 'Enter your pet\'s name',
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return 'Please enter your pet\'s name';
              }
              return null;
            },
          ),
          
          const SizedBox(height: 16),
          
          // Species Dropdown
          DropdownButtonFormField<String>(
            value: _selectedSpecies,
            decoration: InputDecoration(
              labelText: 'Species',
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 12,
              ),
            ),
            items: _species.map((String species) {
              return DropdownMenuItem<String>(
                value: species,
                child: Text(species),
              );
            }).toList(),
            onChanged: (String? newValue) {
              setState(() {
                _selectedSpecies = newValue;
              });
            },
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Please select a species';
              }
              return null;
            },
          ),
          
          const SizedBox(height: 16),
          
          // Breed Field
          CustomTextField(
            controller: _breedController,
            label: 'Breed',
            hint: 'Enter your pet\'s breed',
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return 'Please enter your pet\'s breed';
              }
              return null;
            },
          ),
          
          const SizedBox(height: 16),
          
          // Color Field
          CustomTextField(
            controller: _colorController,
            label: 'Color',
            hint: 'Enter your pet\'s color',
          ),
          
          const SizedBox(height: 16),
          
          // Gender Dropdown
          DropdownButtonFormField<String>(
            value: _selectedGender,
            decoration: InputDecoration(
              labelText: 'Gender',
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 12,
              ),
            ),
            items: _genders.map((String gender) {
              return DropdownMenuItem<String>(
                value: gender,
                child: Text(gender),
              );
            }).toList(),
            onChanged: (String? newValue) {
              setState(() {
                _selectedGender = newValue;
              });
            },
          ),
          
          const SizedBox(height: 16),
          
          // Weight Field
          CustomTextField(
            controller: _weightController,
            label: 'Weight (kg)',
            hint: 'Enter weight in kg',
            keyboardType: TextInputType.number,
          ),
          
          const SizedBox(height: 16),
          
          // Date of Birth
          GestureDetector(
            onTap: _selectDate,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey[400]!),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  Icon(Icons.calendar_today, color: Colors.grey[600]),
                  const SizedBox(width: 12),
                  Text(
                    _selectedDate != null
                        ? 'Date of Birth: ${_selectedDate!.day}/${_selectedDate!.month}/${_selectedDate!.year}'
                        : 'Select Date of Birth',
                    style: TextStyle(
                      color: _selectedDate != null ? Colors.black : Colors.grey[600],
                    ),
                  ),
                ],
              ),
            ),
          ),
          
          const SizedBox(height: 16),
          
          // Microchip Number
          CustomTextField(
            controller: _microchipController,
            label: 'Microchip Number',
            hint: 'Enter microchip number (optional)',
          ),
          
          const SizedBox(height: 32),
          



































































          //DONEEEEEEEEEE byeeeeeeeeeeeeeemeeeeeeeeeeeeeeee
          // Submit Button
          // CustomButton(
          //   text: widget.isLoading ? 'Saving...' : 'Save Pet',
          //   onPressed: widget.isLoading ? null : _submitForm,
          //   isLoading: widget.isLoading,
          // ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _breedController.dispose();
    _colorController.dispose();
    _weightController.dispose();
    _microchipController.dispose();
    super.dispose();
  }
}
