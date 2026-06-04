import 'package:flutter/material.dart';

class PageWithParametersPage extends StatelessWidget {
  final Map<String, dynamic> parameter;
  const PageWithParametersPage({super.key, required this.parameter});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Page With Parameters")),
      body: Container(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              "Received parameter: ${parameter['parameter']}",
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
