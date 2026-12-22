import 'package:docmind/Auth/presentation/widgets/social_auth_section.dart';
import 'package:docmind/Auth/presentation/widgets/terms_check_box.dart';
import 'package:docmind/Auth/presentation/widgets/Login_form_fields.dart';
import 'package:docmind/Auth/presentation/widgets/login_header.dart';
import 'package:docmind/Auth/presentation/widgets/login_footer.dart';
import 'package:docmind/core/utlis/app_colors.dart';
import 'package:docmind/core/utlis/widgets/custom_app_button.dart';
import 'package:flutter/material.dart';



class LoginViewBody extends StatefulWidget {
  const LoginViewBody({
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
  State<LoginViewBody> createState() => _LoginViewBodyState();
}

class _LoginViewBodyState extends State<LoginViewBody> {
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
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const _BackButtonRow(),
              const SizedBox(height: 12),
              LoginHeader(logoWidget: widget.logoWidget),
              const SizedBox(height: 28),
              LoginFormFields(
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
                buttonColor: AppColors.primary, onGetStarted: () {
                  _onCreateAccountPressed();
                },
              ),
              const SizedBox(height: 20),
              SocialAuthSection(
                googleIcon: widget.googleIcon,
                onGoogleTap: () {},
              ),
              const SizedBox(height: 24),
              LoginFooter(onSignInTap: () {}),
            ],
          ),
        ),
      ),
    );
  }
}

class _BackButtonRow extends StatelessWidget {
  const _BackButtonRow();

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: AlignmentDirectional.centerStart,
      child: IconButton(
        onPressed: () {},
        icon: const Icon(Icons.arrow_back, color: AppColors.ink),
        padding: EdgeInsets.zero,
        constraints: const BoxConstraints(),
      ),
    );
  }
}
