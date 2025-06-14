import 'package:flutter/material.dart'; 

class FailureScreen extends StatelessWidget {

  const FailureScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.red[50],
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.error_outline, size: 100, color: Colors.red),
            SizedBox(height: 20),
            Text(
              'Application indisponible',
              style: TextStyle(fontSize: 24, color: Colors.red),
            ),
            SizedBox(height: 10),
            Text(
              'Veuillez réessayer plus tard.',
              style: TextStyle(fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}