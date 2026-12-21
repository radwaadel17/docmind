import 'package:docmind/splash_feature/presentation/view/splash_view.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const DocMind());
}

class DocMind extends StatelessWidget {
  const DocMind({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: SpalshView(),
    );
  }
}
