import 'package:flutter/material.dart';
import 'create_password_screen.dart';

class SelectAddressScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Select an Address')),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ChoiceChip(label: Text('Home'), selected: false, onSelected: (_) {}),
                SizedBox(width: 10),
                ChoiceChip(label: Text('Office'), selected: false, onSelected: (_) {}),
                SizedBox(width: 10),
                ChoiceChip(label: Text('Shop'), selected: false, onSelected: (_) {}),
              ],
            ),
            SizedBox(height: 10),
            TextField(decoration: InputDecoration(labelText: 'Door No')),
            SizedBox(height: 10),
            TextField(decoration: InputDecoration(labelText: 'Street')),
            SizedBox(height: 10),
            TextField(decoration: InputDecoration(labelText: 'Village')),
            SizedBox(height: 10),
            TextField(decoration: InputDecoration(labelText: 'Post Code')),
            SizedBox(height: 10),
            TextField(decoration: InputDecoration(labelText: 'City')),
            SizedBox(height: 10),
            TextField(decoration: InputDecoration(labelText: 'Country')),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (_) => CreatePasswordScreen()));
              },
              style: ElevatedButton.styleFrom(backgroundColor: Colors.blue), // Bleu explicite
              child: Text('Registration'),
            ),
          ],
        ),
      ),
    );
  }
}