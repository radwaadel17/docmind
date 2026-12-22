import 'package:docmind/core/utlis/app_colors.dart';
import 'package:docmind/core/utlis/assets.dart';
import 'package:docmind/core/utlis/text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class RegisterFormFields extends StatelessWidget {
  const RegisterFormFields({
    super.key,
    required this.nameController,
    required this.emailController,
    required this.passwordController,
    required this.isPasswordObscured,
    required this.onTogglePassword,

  });

  final TextEditingController nameController;
  final TextEditingController emailController;
  final TextEditingController passwordController;
  final bool isPasswordObscured;
  final VoidCallback onTogglePassword;

 

  InputDecoration _decoration({
    required String hint,
    String? prefixIcon,
    String? visabilityIcon,
    String? unvisabilityIcon,
    required BuildContext context,
  }) {
    return InputDecoration(
      hintText: hint,
      hintStyle: AppTextStyles.textStyle14Regular(context).copyWith(color: AppColors.ink.withOpacity(0.5)),
      filled: true,
      fillColor: AppColors.surface,
      prefixIcon: prefixIcon == null
          ? null
          : Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: SvgPicture.asset(prefixIcon),
            ),
      prefixIconConstraints: const BoxConstraints(minWidth: 0, minHeight: 0),
      suffixIcon: visabilityIcon == null
          ? null
          : Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: GestureDetector(
                onTap: onTogglePassword,
                child: SvgPicture.asset(
                  height: 24 , 
                  width: 24 ,
                   isPasswordObscured ? visabilityIcon : unvisabilityIcon ?? visabilityIcon,),
              ),
            ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: AppColors.border),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: AppColors.primary, width: 1.5),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: AppColors.error),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: AppColors.error, width: 1.5),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text('Full name', style: AppTextStyles.textStyle14SemiBold(context).copyWith(color: AppColors.ink)),
        const SizedBox(height: 8),
        TextFormField(
          controller: nameController,
          textInputAction: TextInputAction.next,
          decoration: _decoration(hint: 'Your name', context: context),
          validator: (value) {
            if (value == null || value.trim().isEmpty) {
              return 'Full name is required';
            }
            if (value.trim().length < 2) {
              return 'Enter at least 2 characters';
            }
            return null;
          },
        ),
        const SizedBox(height: 16),
        Text('Email', style: AppTextStyles.textStyle14SemiBold(context).copyWith(color: AppColors.ink)),
        const SizedBox(height: 8),
        TextFormField(
          controller: emailController,
          keyboardType: TextInputType.emailAddress,
          textInputAction: TextInputAction.next,
          decoration: _decoration(
            hint: 'you@example.com',
            prefixIcon: Assets.assetsIconsMail,
            context: context,
          ),
          validator: (value) {
            final text = value?.trim() ?? '';
            if (text.isEmpty) return 'Email is required';
            final emailRegex = RegExp(r'^[\w\-.]+@([\w\-]+\.)+[\w-]{2,4}$');
            if (!emailRegex.hasMatch(text)) return 'Enter a valid email';
            return null;
          },
        ),
        const SizedBox(height: 16),
        Text('Password', style: AppTextStyles.textStyle14SemiBold(context).copyWith(color: AppColors.ink)),
        const SizedBox(height: 8),
        TextFormField(
          controller: passwordController,
          obscureText: isPasswordObscured,
          textInputAction: TextInputAction.done,
          decoration: _decoration(
            hint: 'At least 8 characters',
            prefixIcon: Assets.assetsIconsLock , 
           visabilityIcon: Assets.assetsIconsEye , 
           unvisabilityIcon: Assets.assetsIconsEyeOff ,
           context: context,
          ),
          validator: (value) {
            final text = value ?? '';
            if (text.isEmpty) return 'Password is required';
            if (text.length < 8) return 'Password must be at least 8 characters';
            return null;
          },
        ),
      ],
    );
  }
}
