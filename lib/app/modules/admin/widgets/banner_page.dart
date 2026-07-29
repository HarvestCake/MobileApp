import 'package:flutter/material.dart';

class BannerPage extends StatelessWidget {
  const BannerPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text(
        "Banner",
        style: TextStyle(fontSize: 30),
      ),
    );
  }
}