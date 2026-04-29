import 'package:flutter/material.dart';

class phyton_menu extends StatefulWidget {
  const phyton_menu({super.key});

  @override
  State<phyton_menu> createState() => _phyton_menuState();
}

class _phyton_menuState extends State<phyton_menu> {

final List<Map<String, String>> Platform = [
  {
    'name':'Pyhton',
    'Description':'Python is an easy-to-learn programming language used to build applications, analyze data, and create automation.',
    'image':'assets/pyhton.png'
  },
  {
    'name':'HTML',
    'Description':'HTML is a language used to create and structure web pages.',
    'image':'assets/html.png'
  },
  {
    'name':'C++',
    'Description':'C++ is a fast programming language used to build system software and games.',
    'image':'assets/cpp.png'
  },
  {
    'name':'PHP',
    'Description':'PHP is a language used to create dynamic websites and connect to databases.',
    'image':'assets/php.png'
  },
  {
    'name':'JAVA',
    'Description':'Java is a programming language used to build applications for desktop, web, and mobile devices.',
    'image':'assets/java.png'
  }
];




  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.yellow,
        title: Text(
            'Learn Coding Now!',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
           SizedBox(height: 30,),
           Text('One World, Many Languages, Infinite Possibilities.'),
              SizedBox(height: 30,),
              Expanded(child: ListView.builder(
                itemCount: Platform.length,
                  itemBuilder: (context, index){
                  final Platforms = Platform[index];

                  return Card(
                     child: ListTile(
                       leading: Image.asset(
                           Platforms['image']!,
                         fit: BoxFit.cover,
                       ),
                       title: Text('${Platforms['name']} Platforms'),
                       subtitle:Column(
                         children: [
                           Text(Platforms['Description']!),
                           SizedBox(height: 5,)
                         ],
                       ) ,
                     ) ,
                  );
                  }

              )
              )
            ],
          ),
        ),
      ),
    );
  }
}

