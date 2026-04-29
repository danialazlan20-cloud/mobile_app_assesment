import 'package:flutter/material.dart';
import 'package:jm26_4a/practice2.dart';
import 'package:jm26_4a/textfield.dart';

class practicePage extends StatefulWidget {
  const practicePage({super.key});

  @override
  State<practicePage> createState() => _practicePageState();
}

class _practicePageState extends State<practicePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.yellow,
        title: Text('Home Screen'),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Image.asset(
              'assets/kucing2.png',
              width: 150,
              height: 250,
              fit: BoxFit.contain,
            ),
            SizedBox(height: 5,),
            Text(
              'Welcome To My App',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 40,
                color: Colors.red,
                fontWeight: FontWeight.bold
              ),
            ),

            SizedBox(height: 30,),

            ElevatedButton(
                onPressed: (){
                  Navigator.push(
                      context
                      , MaterialPageRoute(
                      builder: (context) => practice2()
                  )
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  padding: EdgeInsets.symmetric(horizontal: 40,vertical: 12)
                ),
                child: Text('Enter'))
          ],
        ),
      ),
    );
  }
}
