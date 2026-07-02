import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/auth_controller.dart';
import '../../controllers/profile_controller.dart';
import '../widgets/custom_text_field.dart';
import '../widgets/custom_button.dart';

class EditProfileView extends StatefulWidget {
  const EditProfileView({super.key});

  @override
  State<EditProfileView> createState() => _EditProfileViewState();
}

class _EditProfileViewState extends State<EditProfileView> {
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final addressController = TextEditingController();

  @override
  void initState() {
    super.initState();
    final ac = Get.find<AuthController>();
    if (ac.user.value != null) {
      nameController.text = ac.user.value!.name;
      emailController.text = ac.user.value!.email;
      phoneController.text = ac.user.value!.phone;
      addressController.text = ac.user.value!.address;
    }
  }

  @override
  Widget build(BuildContext context) {
    final pc = Get.find<ProfileController>();

    return Scaffold(
      appBar: AppBar(title: const Text('Edit Profile')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            CustomTextField(
              label: 'Full Name',
              hint: 'John Doe',
              controller: nameController,
              prefixIcon: Icons.person_outline,
            ),
            const SizedBox(height: 16),
            CustomTextField(
              label: 'Email Address',
              hint: 'john.doe@example.com',
              controller: emailController,
              prefixIcon: Icons.email_outlined,
            ),
            const SizedBox(height: 16),
            CustomTextField(
              label: 'Phone Number',
              hint: '+1 (555) 019-2834',
              controller: phoneController,
              prefixIcon: Icons.phone_outlined,
            ),
            const SizedBox(height: 16),
            CustomTextField(
              label: 'Shipping Address',
              hint: '128 Elegant Avenue, San Francisco, CA',
              controller: addressController,
              prefixIcon: Icons.location_on_outlined,
            ),
            const SizedBox(height: 32),
            CustomButton(
              text: 'Save Profile Changes',
              onPressed: () {
                pc.updateProfile(
                  name: nameController.text,
                  email: emailController.text,
                  phone: phoneController.text,
                  address: addressController.text,
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
