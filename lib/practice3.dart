import 'package:flutter/material.dart';

class practice3Page extends StatefulWidget {
  const practice3Page({super.key});

  @override
  State<practice3Page> createState() => _practice3PageState();
}

class _practice3PageState extends State<practice3Page> {
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
   appBar: AppBar(
     backgroundColor: Colors.blue,
     title: Text(
         'Order Now!',
       style: TextStyle(color: Colors.red,fontWeight: FontWeight.bold),
     ),
     centerTitle: true,
     
   ),
      body: Center(
        child: Padding(
            padding: EdgeInsets.all(8.0),
          child: Column(
            children: [
              SizedBox(height: 10,),
              Text(
                  'Finger Licking Good!'
              ),
              SizedBox(height: 10,),
              Expanded(child:
                  ListTile(
                    leading: Image.asset(''),
                  )
              )
            ],
          ),
        ),
      ),
    );
  }
}
