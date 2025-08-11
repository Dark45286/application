import 'package:flutter/material.dart';
import 'registration_screen.dart';
import 'reset_password_screen.dart';

class LoginScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('This is the first version of our app. Please sign in or create an account below.'),
            SizedBox(height: 20),
            TextField(decoration: InputDecoration(labelText: 'Email or Mobile')),
            SizedBox(height: 10),
            TextField(decoration: InputDecoration(labelText: 'Password'), obscureText: true),
            SizedBox(height: 10),
            TextButton(
              onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (_) => ResetPasswordScreen()));
              },
              child: Text('Forgot Password'),
            ),
            ElevatedButton(
              onPressed: () {},
              child: Text('Log In'),
            ),
            TextButton(
              onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (_) => RegistrationScreen()));
              },
              child: Text('Create an account'),
            ),
          ],
        ),
      ),
    );
  }
}