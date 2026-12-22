import 'package:docmind/Auth/presentation/widgets/custom_header.dart';
import 'package:docmind/Auth/presentation/widgets/custom_footer.dart';
import 'package:docmind/Auth/presentation/widgets/sign_in_form_fields.dart';
import 'package:docmind/Auth/presentation/widgets/social_auth_section.dart';
import 'package:docmind/core/utlis/app_colors.dart';
import 'package:docmind/core/utlis/routes_name.dart';
import 'package:docmind/core/utlis/text_styles.dart';
import 'package:docmind/core/utlis/widgets/back_button_row.dart';
import 'package:docmind/core/utlis/widgets/custom_app_button.dart';
import 'package:flutter/material.dart';

class SignInViewBody extends StatefulWidget {
  const SignInViewBody({super.key});

  @override
  State<SignInViewBody> createState() => _SignInViewBodyState();
}

class _SignInViewBodyState extends State<SignInViewBody> {
  final GlobalKey<FormState> _formkey = GlobalKey<FormState>();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _isPasswordObscured = true;
  void _onTogglePassword() {
    setState(() {
      _isPasswordObscured = !_isPasswordObscured;
    });
  }
 void _onSignInPressed() {
    final bool isFormValid = _formkey.currentState?.validate() ?? false;
    if (!isFormValid) return;
    Navigator.pushReplacementNamed(context, RoutesName.homeScreen);
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 16, ),
      child: SafeArea(
        child: Form(
          key: _formkey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              const BackButtonRow(),
              const SizedBox(height: 12),
              CustomHeader(
                title: 'Welcome Back',
                subtitle: 'Please enter your details to continue',
              ),
              const SizedBox(height: 28),
              SignInFormFields(
                emailController: _emailController,
                passwordController: _passwordController,
                isPasswordObscured: _isPasswordObscured,
                onTogglePassword: _onTogglePassword,
              ),
              Text(
                'Forgot Password?',
                style: AppTextStyles.textStyle12Bold(context).copyWith(color: AppColors.primary),
              ),
              const SizedBox(height: 20),
              CustomButton(
                buttonText: 'Sign In',
                buttonColor: AppColors.primary,
                onPressed: _onSignInPressed
                ,
              ),
              const SizedBox(height: 20),
              SocialAuthSection(onGoogleTap: () {}),
              const SizedBox(height: 24),
              CustomFooter(
                title1: 'Don\'t have an account?',
                title2: 'Sign up',
                onPressed: () {
                  Navigator.pushNamed(context, RoutesName.registerScreen);
                },
              ),
              SizedBox(height: 15),
            ],
          ),
        ),
      ),
    );
  }
}
