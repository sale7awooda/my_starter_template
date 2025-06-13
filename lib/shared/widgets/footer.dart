import 'package:flutter/material.dart';

class AmoonFooter extends StatelessWidget {
  const AmoonFooter({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16),
      color: Colors.grey.shade200,
      alignment: Alignment.bottomCenter,
      child: const Text('© 2025 Amoon Clinics & Training Center'),
    );
  }
}
