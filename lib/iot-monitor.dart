import 'dart:async';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';

class iotMonitorPage extends StatefulWidget {
  const iotMonitorPage({super.key});

  @override
  State<iotMonitorPage> createState() => _iotMonitorPageState();
}

class _iotMonitorPageState extends State<iotMonitorPage> {

  final DatabaseReference _myRTDB = FirebaseDatabase.instanceFor(
      app: Firebase.app(),
      databaseURL: 'https://jm2026-4a-default-rtdb.asia-southeast1.firebasedatabase.app'
  ).ref();

  String rssiValue = '0';
  late StreamSubscription<DatabaseEvent> _rssiSubscription;

  void _readSensor() {
    _rssiSubscription = _myRTDB.child('Sensor/rssi').onValue.listen(
          (event) {
        final Object? rssiData = event.snapshot.value;
        setState(() {
          rssiValue = rssiData?.toString() ?? 'No Data';
        });
      },
    );
  }

  @override
  void initState() {
    super.initState();
    _readSensor();
  }

  @override
  void dispose() {
    _rssiSubscription.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('RSSI'),
        centerTitle: true,
      ),
      body: Center(
        child: Card(
          elevation: 6,
          margin: const EdgeInsets.all(20),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 25, horizontal: 25),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.wifi),
                const SizedBox(height: 10),
                const Text(
                  'RSSI SENSOR',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                ),
                const SizedBox(height: 5),
                Text(
                  '$rssiValue dBm',
                  style: const TextStyle(fontSize: 20),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

