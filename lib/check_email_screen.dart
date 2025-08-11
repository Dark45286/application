import 'package:flutter/material.dart';
import 'enter_otp_screen.dart';

class CheckYourEmailScreen extends StatelessWidget {
  final String email;

  CheckYourEmailScreen({required this.email});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Check Your Email')),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('We have sent a 6 digit OTP to your email'),
            SizedBox(height: 10),
            Text(email, style: TextStyle(fontWeight: FontWeight.bold)),
            SizedBox(height: 10),
            Text('Did not receive the email? Check your spam filter.'),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (_) => EnterOTPScreen(email: email)));
              },
              child: Text('Open Email'),
            ),
          ],
        ),
      ),
    );
  }
}