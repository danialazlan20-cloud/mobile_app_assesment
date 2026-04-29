import 'package:flutter/material.dart';

class practice2 extends StatefulWidget {
  const practice2({super.key});

  @override
  State<practice2> createState() => _practice2State();
}


  class _practice2State extends State<practice2> {
  var nameController = TextEditingController();
  String _name = '';


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.deepOrange,
        title: Text('Personal Information'),
        centerTitle: true,
      ),
      body: Padding(
          padding: EdgeInsets.all(8.0),
        child: Column(
          children: [
            SizedBox(height: 20,),
            Text('Please Insert Your Personal Details'),
            SizedBox(height: 20,),
            TextField(
              controller: nameController,
              decoration: InputDecoration(
                prefixIcon: Icon(Icons.person),
                border: OutlineInputBorder(),
                labelText: 'Name',
                  hintText: 'Enter Your Name'
              ),
            ),
            SizedBox(height: 20,),

            TextField(
              decoration: InputDecoration(
                prefixIcon: Icon(Icons.cake),
                border: OutlineInputBorder(),
                labelText: 'Birthday',
                hintText: 'Enter Your Birthday'
              ),
            ),
            SizedBox(height: 20,),

            TextField(
              decoration: InputDecoration(
                prefixIcon: Icon(Icons.mail),
                border: OutlineInputBorder(),
                labelText: 'Email',
                hintText: 'Enter Your Email'
              ),
            ),
            SizedBox(height: 20,),

            ElevatedButton(
                onPressed: (){
                  setState(() {
                    _name = nameController.text;
                  });

                  final snackBar = SnackBar(
                      content : Text('Data Sumbitted Succesfully!'));
                  ScaffoldMessenger.of(context)
                  .showSnackBar(snackBar);

                },
                child: Text('Sumbit')
            ),
            SizedBox(height: 50,),

            Text('Your Name is $_name')
          ],
        ),
      ),
    );
  }
}
