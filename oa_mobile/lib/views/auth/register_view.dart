import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/auth_controller.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_text_field.dart';

class RegisterView extends StatefulWidget {
  const RegisterView({super.key});

  @override
  State<RegisterView> createState() => _RegisterViewState();
}

class _RegisterViewState extends State<RegisterView> {
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final ac = Get.find<AuthController>();

    return Scaffold(
      appBar: AppBar(title: const Text('Create Account')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text("Let's Get Started!",
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
              const Text('Create an account to track orders and save details',
                  style: TextStyle(color: Colors.grey)),
              const SizedBox(height: 32),
              CustomTextField(
                label: 'Full Name',
                hint: 'Enter your Name',
                controller: nameController,
                prefixIcon: Icons.person_outline,
              ),
              const SizedBox(height: 16),
              CustomTextField(
                label: 'Email Address',
                hint: 'Enter your email',
                controller: emailController,
                prefixIcon: Icons.email_outlined,
              ),
              const SizedBox(height: 16),
              CustomTextField(
                label: 'Password',
                hint: '••••••••',
                controller: passwordController,
                prefixIcon: Icons.lock_outline,
                isPassword: true,
              ),
              const SizedBox(height: 16),
              CustomTextField(
                label: 'Confirm Password',
                hint: '••••••••',
                controller: confirmPasswordController,
                prefixIcon: Icons.lock_outline,
                isPassword: true,
              ),
              const SizedBox(height: 32),
              Obx(() => CustomButton(
                    text: 'Create Account',
                    isLoading: ac.isLoading.value,
                    onPressed: () {
                      if (passwordController.text ==
                          confirmPasswordController.text) {
                        ac.register(nameController.text, emailController.text,
                            passwordController.text);
                      } else {
                        Get.snackbar('Error', 'Passwords do not match');
                      }
                    },
                  )),
            ],
          ),
        ),
      ),
    );
  }
}
