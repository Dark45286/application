import 'package:flutter/material.dart';
import 'select_address_screen.dart';
import 'login_screen.dart';

class RegistrationScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('REGISTRATION')),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(decoration: InputDecoration(labelText: 'First Name')),
            SizedBox(height: 10),
            TextField(decoration: InputDecoration(labelText: 'Last Name')),
            SizedBox(height: 10),
            TextField(decoration: InputDecoration(labelText: 'Email')),
            SizedBox(height: 10),
            TextField(decoration: InputDecoration(labelText: 'Phone'), keyboardType: TextInputType.phone),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (_) => SelectAddressScreen()));
              },
              style: ElevatedButton.styleFrom(backgroundColor: Colors.blue), // Bleu explicite
              child: Text('Registration'),
            ),
            TextButton(
              onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (_) => LoginScreen()));
              },
              child: Text('Already have an account? Log In'),
            ),
          ],
        ),
      ),
    );
  }
}