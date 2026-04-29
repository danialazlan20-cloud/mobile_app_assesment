import 'package:flutter/material.dart';
import 'package:jm26_4a/bmi.dart';
import 'package:jm26_4a/textfield.dart';
import 'package:jm26_4a/widget.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          IconButton(onPressed: (){
            Navigator.push(context, MaterialPageRoute(builder:(context) => bmi(),));

          }, icon: Icon(Icons.keyboard)),
          IconButton(onPressed: (){
            Navigator.push(context, MaterialPageRoute(builder: (context) => WidgetPage(),));
          }, icon: Icon(Icons.widgets))
        ],
        iconTheme: const IconThemeData(color: Color(0xFF00F54E)),
        title: const Text(
          'Profile Page',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: const Color(0xFFFF0000),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 30),

            // Profile Image
            CircleAvatar(
              radius: 60,
              backgroundImage: AssetImage('assets/danial4.jpeg'),
            ),

            const SizedBox(height: 15),

            // Name
            const Text(
              'MUHAMMAD DANIAL',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 5),

            // Email
            const Text(
              'danialazlan20@email.com',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey,
              ),
            ),

            const SizedBox(height: 25),

            // Info Card
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Card(
                elevation: 4,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Column(
                  children: const [
                    ListTile(
                      leading: Icon(Icons.school, color: Colors.red),
                      title: Text('Course'),
                      subtitle: Text('Diploma in Engineering Electronic (ioT)'),
                    ),
                    Divider(),
                    ListTile(
                      leading: Icon(Icons.badge, color: Colors.red),
                      title: Text('Student ID'),
                      subtitle: Text('DFI2408060'),
                    ),
                    Divider(),
                    ListTile(
                      leading: Icon(Icons.location_on, color: Colors.red),
                      title: Text('Location'),
                      subtitle: Text('Malaysia'),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 30),

            // Logout Button
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFFF0000),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                padding:
                const EdgeInsets.symmetric(horizontal: 40, vertical: 12),
              ),
              onPressed: () {},
              child: const Text(
                'Logout',
                style: TextStyle(color: Colors.white),
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
