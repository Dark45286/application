import 'package:flutter/material.dart';
import 'create_password_screen.dart';

class EnterOTPScreen extends StatelessWidget {
  final String email;

  EnterOTPScreen({required this.email});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Enter OTP')),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('A 6 digit code has been sent to'),
            SizedBox(height: 5),
            Text(email, style: TextStyle(fontWeight: FontWeight.bold)),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(6, (index) => Container(
                width: 40,
                height: 40,
                margin: EdgeInsets.all(5),
                decoration: BoxDecoration(border: Border.all()),
                child: TextField(
                  textAlign: TextAlign.center,
                  keyboardType: TextInputType.number,
                ),
              )),
            ),
            SizedBox(height: 10),
            TextButton(
              onPressed: () {},
              child: Text('Did not get a code? Resend (20s)'),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (_) => CreatePasswordScreen()));
              },
              child: Text('Verify'),
            ),
          ],
        ),
      ),
    );
  }
}