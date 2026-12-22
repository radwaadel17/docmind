import 'package:flutter/material.dart';

class SignInViewBody extends StatelessWidget {
  const SignInViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return const SingleChildScrollView(
      child: Column(
        children: [
          SizedBox(height: 50),
          Text('Sign Up'),
          SizedBox(height: 20),
          Text('Create an account to get started'),
          SizedBox(height: 20),
          // Add your sign-up form fields here
        ],
      ),
    );
  }
}