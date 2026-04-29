import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';

class iotControlpage extends StatefulWidget {
  const iotControlpage({super.key});

  @override
  State<iotControlpage> createState() => _iotControlpageState();
}

class _iotControlpageState extends State<iotControlpage> {


  final DatabaseReference _myRTDB = FirebaseDatabase.instanceFor(
      app: Firebase.app(),
      databaseURL: 'https://jm2026-4a-default-rtdb.asia-southeast1.firebasedatabase.app'
  ).ref();
  
  bool ledSwitch = false;
  bool relaySwitch = false;
  
  void readSwitchStatus(){
    _myRTDB.child('Actuator/ledStatus').onValue.listen(
        (event){
          setState(() {
            ledSwitch = event.snapshot.value as bool? ?? false;
          });
        }
    );


    _myRTDB.child('Actuator/relayStatus').onValue.listen(
            (event){
          setState(() {
            relaySwitch = event.snapshot.value as bool? ?? false;
          });
        }
    );

  }


  void updateLedSwitch(bool value){
    _myRTDB.child('Actuator/ledStatus').set(value);
    setState(() {
      ledSwitch = value;
    });
  }

  //Relay
  void updateRelaySwitch(bool value){
    _myRTDB.child('Actuator/relayStatus').set(value);
    setState(() {
      relaySwitch = value;
    });
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          title: const Text('Iot Control'),
          centerTitle: true,
        ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // LED 1
            Card(
              color: Colors.cyanAccent,
              elevation: 3,
              child: ListTile(
                title: Text('LED SWITCH'),
                trailing: Switch(value: ledSwitch,
                    onChanged:(bool value){
                  updateLedSwitch(value);
                    },
                ),
              ),
            ),
            SizedBox(
              height: 5,
            ),
            Card(
              color: Colors.cyanAccent,
              elevation: 3,
              child: ListTile(
                title: Text('RELAY SWITCH'),
                trailing: Switch(value: relaySwitch,
                  onChanged:(bool value){
                    updateRelaySwitch(value);
                  },
                ),
              ),
            )

          ],
        ),
      ),
      
      );
  }
}
