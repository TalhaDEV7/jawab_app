import 'package:flutter/material.dart';

class AskScreen extends StatelessWidget {
  const AskScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: Text(
          "Ask Screen",
          style: TextStyle(fontSize: 24),
        ),
      ),
    );
  }
}
