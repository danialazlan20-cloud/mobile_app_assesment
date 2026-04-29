import 'dart:async';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'package:jm26_4a/ProjectInfo.dart';
import 'package:jm26_4a/loginpageSmartLamp.dart';
import 'package:jm26_4a/ProjectInfo.dart';

class SmartlampControlPage extends StatefulWidget {
  const SmartlampControlPage({super.key});

  @override
  State<SmartlampControlPage> createState() => _SmartlampControlPage();
}

class _SmartlampControlPage extends State<SmartlampControlPage>
    with SingleTickerProviderStateMixin {
  final DatabaseReference _myRTDB = FirebaseDatabase.instanceFor(
    app: Firebase.app(),
    databaseURL:
    'https://smart-lamp-danial-default-rtdb.asia-southeast1.firebasedatabase.app',
  ).ref();

  String rssiValue = '0';
  String ldrStatus = 'Unknown';
  bool relaySwitch = false;
  String pirStatus = 'No Motion';

  late StreamSubscription<DatabaseEvent> _rssiSub;
  late StreamSubscription<DatabaseEvent> _ldrSub;
  late StreamSubscription<DatabaseEvent> _relaySub;
  late StreamSubscription<DatabaseEvent> _pirSub;

  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  void readSensors() {
    _rssiSub = _myRTDB.child('Sensor/rssi').onValue.listen((event) {
      final data = event.snapshot.value;

      setState(() {
        rssiValue = data?.toString() ?? 'No Data';
      });
    });

    _ldrSub = _myRTDB.child('Sensor/ldrStatus').onValue.listen((event) {
      final data = event.snapshot.value;

      setState(() {
        if (data == 1) {
          ldrStatus = "Gelap";
        } else if (data == 0) {
          ldrStatus = "Terang";
        } else {
          ldrStatus = "Unknown";
        }
      });
    });

    _relaySub = _myRTDB.child('Sensor/relayStatus').onValue.listen((event) {
      final data = event.snapshot.value;

      setState(() {
        relaySwitch = data == true || data == 1;
      });
    });

    _pirSub = _myRTDB.child('Sensor/pirStatus').onValue.listen((event) {
      final data = event.snapshot.value;

      setState(() {
        if (data == 1) {
          pirStatus = "Motion";
        } else {
          pirStatus = "No Motion";
        }
      });
    });
  }

  Future<void> signOutUser() async {
    await FirebaseAuth.instance.signOut();

    if (!mounted) return;

    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(
        builder: (context) => const LoginPage(),
      ),
          (route) => false,
    );
  }

  Widget buildGlassCard({
    required IconData icon,
    required String title,
    required String value,
    required Color iconColor,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.12),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: Colors.white.withOpacity(0.18),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.12),
            blurRadius: 18,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
        leading: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: iconColor.withOpacity(0.18),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Icon(
            icon,
            size: 28,
            color: iconColor,
          ),
        ),
        title: Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 18,
            color: Colors.white,
          ),
        ),
        subtitle: Text(
          value,
          style: TextStyle(
            fontSize: 15,
            color: Colors.white.withOpacity(0.8),
          ),
        ),
      ),
    );
  }

  @override
  void initState() {
    super.initState();
    readSensors();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );

    _fadeAnimation = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeIn),
    );

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.08),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic),
    );

    _controller.forward();
  }

  @override
  void dispose() {
    _rssiSub.cancel();
    _ldrSub.cancel();
    _relaySub.cancel();
    _pirSub.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F2027),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFF0F2027),
              Color(0xFF203A43),
              Color(0xFF2C5364),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: FadeTransition(
            opacity: _fadeAnimation,
            child: SlideTransition(
              position: _slideAnimation,
              child: SingleChildScrollView(
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    minHeight: MediaQuery.of(context).size.height -
                        MediaQuery.of(context).padding.top,
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(18),
                    child: Column(
                      children: [
                        const SizedBox(height: 8),

                        Container(
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.12),
                            borderRadius: BorderRadius.circular(28),
                            border: Border.all(
                              color: Colors.white.withOpacity(0.18),
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.12),
                                blurRadius: 20,
                                offset: const Offset(0, 10),
                              ),
                            ],
                          ),
                          child: Row(
                            children: [
                              TweenAnimationBuilder<double>(
                                tween: Tween(begin: 0.9, end: 1),
                                duration: const Duration(milliseconds: 1000),
                                curve: Curves.elasticOut,
                                builder: (context, value, child) {
                                  return Transform.scale(
                                    scale: value,
                                    child: child,
                                  );
                                },
                                child: Container(
                                  padding: const EdgeInsets.all(14),
                                  decoration: BoxDecoration(
                                    color: Colors.white.withOpacity(0.14),
                                    borderRadius: BorderRadius.circular(18),
                                  ),
                                  child: const Icon(
                                    Icons.monitor_heart_rounded,
                                    color: Colors.white,
                                    size: 34,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 14),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text(
                                      "Danial IoT Monitor",
                                      style: TextStyle(
                                        fontSize: 23,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.white,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      "Real-time monitoring for your smart lamp system",
                                      style: TextStyle(
                                        fontSize: 13.5,
                                        color: Colors.white.withOpacity(0.78),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              IconButton(
                                onPressed: signOutUser,
                                icon: const Icon(
                                  Icons.logout,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 22),

                        buildGlassCard(
                          icon: Icons.wifi,
                          title: "WiFi Signal (RSSI)",
                          value: "$rssiValue dBm",
                          iconColor: Colors.lightBlueAccent,
                        ),

                        buildGlassCard(
                          icon: Icons.light_mode,
                          title: "Light Sensor (LDR)",
                          value: ldrStatus,
                          iconColor: Colors.amberAccent,
                        ),

                        buildGlassCard(
                          icon: Icons.directions_run,
                          title: "Motion Sensor (PIR)",
                          value: pirStatus,
                          iconColor: pirStatus == "Motion"
                              ? Colors.redAccent
                              : Colors.greenAccent,
                        ),

                        buildGlassCard(
                          icon: Icons.lightbulb,
                          title: "Lamp Status",
                          value: relaySwitch ? "ON" : "OFF",
                          iconColor:
                          relaySwitch ? Colors.greenAccent : Colors.grey,
                        ),

                        const SizedBox(height: 20),

                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton.icon(
                            onPressed: () {
                              Navigator.pop(context);
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.blueAccent,
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(vertical: 16),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(18),
                              ),
                            ),
                            icon: const Icon(Icons.arrow_back),
                            label: const Text(
                              "Back to Control Page",
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(height: 14),

                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton.icon(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => const ProjectInfoPage(),
                                ),
                              );
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.green,
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(vertical: 16),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(18),
                              ),
                            ),
                            icon: const Icon(Icons.info),
                            label: const Text(
                              "Project Information",
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}