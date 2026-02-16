import 'package:evently/core/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:fluttertoast/fluttertoast.dart';

import '../core/app_routes.dart';
import '../core/widgets/app_text_form_field.dart';
import 'auth_provider.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();
  final nameController = TextEditingController();

  bool obscurePassword = true;

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Center(
          child: Image.asset('assets/images/Evently_header_light.png'),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(17),
          child: Form(
            key: formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
              const SizedBox(height: 12),
              const Text(
                'Create your account',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 16),
              AppTextFormField(
                controller: nameController,
                labelText: 'Name',
                hintText: 'Enter Your Name',
                keyboardType: TextInputType.name,
                textInputAction: TextInputAction.next,
                perfixIcon: const Icon(Icons.person_2_outlined),
                validator: (value) {
                  final v = value?.trim() ?? '';
                  if (v.isEmpty) return 'Name is required';
                  return null;
                },
              ),
              const SizedBox(height: 12),
              AppTextFormField(
                controller: emailController,
                labelText: 'Email',
                hintText: 'example@email.com',
                keyboardType: TextInputType.emailAddress,
                textInputAction: TextInputAction.next,
                perfixIcon: const Icon(Icons.email_outlined),
                validator: (value) {
                  final v = value?.trim() ?? '';
                  if (v.isEmpty) return 'Email is required';
                  final emailRegex = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');
                  if (!emailRegex.hasMatch(v)) return 'Enter a valid email';
                  return null;
                },
              ),
              const SizedBox(height: 12),

              AppTextFormField(
                controller: passwordController,
                labelText: 'Password',
                obscureText: obscurePassword,
                textInputAction: TextInputAction.done,
                perfixIcon: const Icon(Icons.lock_outline),
                suffixIcon: IconButton(
                  onPressed: () {
                    setState(() => obscurePassword = !obscurePassword);
                  },
                  icon: Icon(
                    obscurePassword
                        ? Icons.visibility_off_outlined
                        : Icons.visibility_outlined,
                  ),
                ),
                validator: (value) {
                  final v = value ?? '';
                  if (v.isEmpty) return 'Password is required';
                  if (v.length < 6) return 'Password must be at least 6 chars';
                  return null;
                },
              ),
              const SizedBox(height: 12),

              AppTextFormField(
                controller: confirmPasswordController,
                labelText: 'Confirm Password',
                obscureText: obscurePassword,
                textInputAction: TextInputAction.done,
                perfixIcon: const Icon(Icons.lock_outline),
                suffixIcon: IconButton(
                  onPressed: () {
                    setState(() => obscurePassword = !obscurePassword);
                  },
                  icon: Icon(
                    obscurePassword
                        ? Icons.visibility_off_outlined
                        : Icons.visibility_outlined,
                  ),
                ),
                validator: (value) {
                  final v = value ?? '';
                  if (v.isEmpty) return 'Password is required';
                  if (v.length < 6) return 'Password must be at least 6 chars';
                  if (v != passwordController.text) return 'Passwords do not match';
                  return null;
                },
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () async {
                  if (!formKey.currentState!.validate()) return;

                  final auth = context.read<AuthProvider>();
                  final cred = await auth.signUpWithEmailPassword(
                    email: emailController.text.trim(),
                    password: passwordController.text,
                  );

                  if (!mounted) return;

                  if (cred != null) {
                    await auth.updateDisplayName(nameController.text.trim());
                    if (!mounted) return;
                    Navigator.of(context).pushReplacementNamed(AppRoutes.home);
                  } else {
                    final msg = auth.errorMessage ?? 'Signup failed';
                    ScaffoldMessenger.of(context)
                        .showSnackBar(SnackBar(content: Text(msg)));
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.mainColor,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  padding: EdgeInsets.all(16),
                ),
                child: Consumer<AuthProvider>(
                  builder: (context, auth, _) {
                    if (!auth.isLoading) return const Text('Sign Up');
                    return const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    );
                  },
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('Already have an account?'),
                  TextButton(
                    onPressed: () {
                      Navigator.of(context).pushReplacementNamed(AppRoutes.login);
                    },
                    child: const Text('Login'),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Text('Or ', textAlign: TextAlign.center),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () async {
                  final auth = context.read<AuthProvider>();
                  final cred = await auth.signInWithGoogle();

                  if (!mounted) return;

                  if (cred != null) {
                    Navigator.of(context).pushReplacementNamed(AppRoutes.home);
                  } else {
                    final msg = auth.errorMessage;
                    if (msg != null && msg != 'Sign in cancelled') {
                      Fluttertoast.showToast(
                        msg: msg,
                        toastLength: Toast.LENGTH_LONG,
                        gravity: ToastGravity.BOTTOM,
                        backgroundColor: Colors.red,
                        textColor: Colors.white,
                      );
                    }
                  }
                },
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset('assets/images/google.png', height: 24, width: 24),
                    const SizedBox(width: 8),
                    const Text('Sign in with Google'),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      )
    );
  }
}
