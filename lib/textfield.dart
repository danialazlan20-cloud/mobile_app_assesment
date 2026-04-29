import 'package:flutter/material.dart';

class TextFieldPage extends StatefulWidget {
  const TextFieldPage({super.key});

  @override
  State<TextFieldPage> createState() => _TextFieldPageState();
}

class _TextFieldPageState extends State<TextFieldPage> {
  var nameController = TextEditingController();
  String _name = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: const Text('Text Field Exercise'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            const SizedBox(height: 20),
            const Text('Please insert your details'),
            const SizedBox(height: 20),

            TextField(
              controller: nameController,
              decoration: const InputDecoration(
                prefixIcon: Icon(Icons.person),
                border: OutlineInputBorder(),
                labelText: 'Name',
                hintText: 'Enter Your Name',
              ),
            ),

            const SizedBox(height: 20),

            const TextField(
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                labelText: 'Birthday',
                hintText: 'Enter Your Birthday',
              ),
            ),

            const SizedBox(height: 20),

            const TextField(
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                labelText: 'Class',
                hintText: 'Enter Your Class',
              ),
            ),

            const SizedBox(height: 30),

            ElevatedButton(
              onPressed: () {
                setState(() {
                  _name = nameController.text;
                });

                final snackBar = SnackBar(
                  content: const Text('Data submitted successfully'),
                );

                ScaffoldMessenger.of(context)
                    .showSnackBar(snackBar);
              },
              child: const Text('Submit'),
            ),

            const SizedBox(height: 50),

            Text('My name is $_name'),
          ],
        ),
      ),
    );
  }
}
