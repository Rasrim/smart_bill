import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("SmartBill Dashboard"),
        backgroundColor: const Color(0xFF075C50),
        foregroundColor: Colors.white,
      ),
      body: const SizedBox.expand(),
    );
  }
}