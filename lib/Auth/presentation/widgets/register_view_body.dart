import 'package:docmind/Auth/presentation/widgets/social_auth_section.dart';
import 'package:docmind/Auth/presentation/widgets/terms_check_box.dart';
import 'package:docmind/Auth/presentation/widgets/register_form_fields.dart';
import 'package:docmind/Auth/presentation/widgets/custom_header.dart';
import 'package:docmind/Auth/presentation/widgets/custom_footer.dart';
import 'package:docmind/core/utlis/app_colors.dart';
import 'package:docmind/core/utlis/routes_name.dart';
import 'package:docmind/core/utlis/widgets/back_button_row.dart';
import 'package:docmind/core/utlis/widgets/custom_app_button.dart';
import 'package:flutter/material.dart';



class RegisterViewBody extends StatefulWidget {
  const RegisterViewBody({
    super.key,
    this.logoWidget,
    this.emailIcon,
    this.lockIcon,
    this.visibilityIcon,
    this.googleIcon,
  });

  
  final Widget? logoWidget;
  final Widget? emailIcon;
  final Widget? lockIcon;
  final Widget? visibilityIcon;
  final Widget? googleIcon;

  @override
  State<RegisterViewBody> createState() => _RegisterViewBodyState();
}

class _RegisterViewBodyState extends State<RegisterViewBody> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  bool _isPasswordObscured = true;
  bool _isTermsAccepted = false;
  bool _showTermsError = false;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _onCreateAccountPressed() {
    final bool isFormValid = _formKey.currentState?.validate() ?? false;
    setState(() => _showTermsError = !_isTermsAccepted);

    if (!isFormValid || !_isTermsAccepted) return;

  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16,),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              const BackButtonRow(),
              const SizedBox(height: 12),
              CustomHeader(title: 'Create your account', subtitle: 'Free to start. Your files stay private.',),
              const SizedBox(height: 28),
              RegisterFormFields(
                nameController: _nameController,
                emailController: _emailController,
                passwordController: _passwordController,
                isPasswordObscured: _isPasswordObscured,
                onTogglePassword: () {
                  setState(() => _isPasswordObscured = !_isPasswordObscured);
                },
              ),
              const SizedBox(height: 12),
              TermsCheckbox(
                value: _isTermsAccepted,
                showError: _showTermsError,
                onChanged: (value) {
                  setState(() {
                    _isTermsAccepted = value ?? false;
                    if (_isTermsAccepted) _showTermsError = false;
                  });
                },
                onTermsTap: () {},
                onPrivacyTap: () {},
              ),
              const SizedBox(height: 20),
              CustomButton(
                buttonText: 'Create Account',
                buttonColor: AppColors.primary, onPressed: () {
                  _onCreateAccountPressed();
                },
              ),
              const SizedBox(height: 20),
              SocialAuthSection(
                onGoogleTap: () {},
              ),
              const SizedBox(height: 24),
              CustomFooter(onPressed: () {
                Navigator.pushNamed(context, RoutesName.loginScreen);
              }, title1: 'Already have an account?', title2: 'Sign in',),
              SizedBox(height: 15),
            ],
          ),
        ),
      ),
    );
  }
}

