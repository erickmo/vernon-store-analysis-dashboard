import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/constants/app_strings.dart';

/// Form untuk login.
class LoginForm extends StatefulWidget {
  final GlobalKey<FormState> formKey;
  final TextEditingController usernameController;
  final TextEditingController passwordController;
  final VoidCallback onLogin;
  final bool isLoading;

  const LoginForm({
    super.key,
    required this.formKey,
    required this.usernameController,
    required this.passwordController,
    required this.onLogin,
    required this.isLoading,
  });

  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  bool _passwordVisible = false;

  @override
  Widget build(BuildContext context) {
    return Form(
      key: widget.formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Username field
          TextFormField(
            controller: widget.usernameController,
            enabled: !widget.isLoading,
            decoration: InputDecoration(
              labelText: AppStrings.username,
              hintText: AppStrings.usernameHint,
              prefixIcon: const Icon(Icons.person_outline),
              filled: true,
              fillColor: AppColors.surface,
            ),
            validator: (value) {
              if (value?.isEmpty ?? true) {
                return 'Username tidak boleh kosong';
              }
              return null;
            },
          ),

          const SizedBox(height: AppDimensions.spacingL),

          // Password field
          TextFormField(
            controller: widget.passwordController,
            enabled: !widget.isLoading,
            obscureText: !_passwordVisible,
            decoration: InputDecoration(
              labelText: AppStrings.password,
              hintText: AppStrings.passwordHint,
              prefixIcon: const Icon(Icons.lock_outline),
              suffixIcon: IconButton(
                icon: Icon(
                  _passwordVisible ? Icons.visibility : Icons.visibility_off,
                ),
                onPressed: () {
                  setState(() {
                    _passwordVisible = !_passwordVisible;
                  });
                },
              ),
              filled: true,
              fillColor: AppColors.surface,
            ),
            validator: (value) {
              if (value?.isEmpty ?? true) {
                return 'Password tidak boleh kosong';
              }
              return null;
            },
          ),

          const SizedBox(height: AppDimensions.spacingXXL),

          // Login button
          ElevatedButton(
            onPressed: widget.isLoading ? null : widget.onLogin,
            child: widget.isLoading
                ? const SizedBox(
                  height: 20,
                  width: 20,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    valueColor: AlwaysStoppedAnimation<Color>(
                      AppColors.textOnPrimary,
                    ),
                  ),
                )
                : const Text(AppStrings.login),
          ),
        ],
      ),
    );
  }
}
