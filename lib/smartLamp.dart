import 'dart:async';
import 'package:another_flushbar/flushbar.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'package:jm26_4a/smartLamp-Control.dart';

class SmartlampPage extends StatefulWidget {
  const SmartlampPage({super.key});

  @override
  State<SmartlampPage> createState() => _SmartlampPage();
}

class _SmartlampPage extends State<SmartlampPage>
    with SingleTickerProviderStateMixin {
  final DatabaseReference _myRTDB = FirebaseDatabase.instanceFor(
    app: Firebase.app(),
    databaseURL:
    'https://smart-lamp-danial-default-rtdb.asia-southeast1.firebasedatabase.app',
  ).ref();

  bool relaySwitch = false;
  String mode = "AUTO";
  bool buzzerSwitch = false;

  int countdown = 0;
  Timer? timer;
  bool lastPirState = false;

  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();
    readSwitchStatus();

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

  void showTopNotification(String title, String message) {
    Flushbar(
      title: title,
      message: message,
      duration: const Duration(seconds: 3),
      flushbarPosition: FlushbarPosition.TOP,
      margin: const EdgeInsets.all(12),
      borderRadius: BorderRadius.circular(16),
      backgroundColor: Colors.redAccent,
      icon: const Icon(
        Icons.notifications_active,
        color: Colors.white,
      ),
    ).show(context);
  }

  void readSwitchStatus() {
    _myRTDB.child('Sensor/relayStatus').onValue.listen((event) {
      setState(() {
        relaySwitch = event.snapshot.value == true || event.snapshot.value == 1;
      });
    });

    _myRTDB.child('Mode/controlMode').onValue.listen((event) {
      setState(() {
        mode = event.snapshot.value?.toString() ?? "AUTO";
      });
    });

    _myRTDB.child('Buzzer/mode').onValue.listen((event) {
      setState(() {
        buzzerSwitch = event.snapshot.value == "ON";
      });
    });

    _myRTDB.child('Sensor/pirStatus').onValue.listen((event) {
      final data = event.snapshot.value;
      bool pirNow = data == 1;

      if (pirNow && !lastPirState) {
        showTopNotification(
          "Motion Detected",
          "Someone detected near smart lamp",
        );
      }

      lastPirState = pirNow;
    });
  }

  void updateRelaySwitch(bool value) {
    if (mode == "MANUAL") {
      _myRTDB.child('Actuator/relayControl').set(value);
    }
  }

  void updateBuzzer(bool value) {
    _myRTDB.child('Buzzer/mode').set(value ? "ON" : "OFF");
  }

  void updateMode(String value) {
    _myRTDB.child('Mode/controlMode').set(value);
  }

  void setLampTimer(int seconds) {
    _myRTDB.child('Timer/lampTimer').set(seconds);

    setState(() {
      countdown = seconds;
    });

    startCountdown();
  }

  void startCountdown() {
    timer?.cancel();

    timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (countdown > 0) {
        setState(() {
          countdown--;
        });
      } else {
        t.cancel();
      }
    });
  }

  Widget buildGlassCard({required Widget child}) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.14),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.white.withOpacity(0.18)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.12),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: child,
    );
  }

  Widget buildSwitchCard({
    required String title,
    required String subtitle,
    required IconData icon,
    required bool value,
    required ValueChanged<bool> onChanged,
    bool enabled = true,
    Color iconColor = Colors.white,
  }) {
    return buildGlassCard(
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
        leading: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: value
                ? Colors.greenAccent.withOpacity(0.18)
                : Colors.white.withOpacity(0.10),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Icon(
            icon,
            color: value ? Colors.greenAccent : iconColor,
            size: 28,
          ),
        ),
        title: Text(
          title,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Text(
          subtitle,
          style: TextStyle(
            color: Colors.white.withOpacity(0.75),
            fontSize: 14,
          ),
        ),
        trailing: Switch(
          value: value,
          activeColor: Colors.greenAccent,
          onChanged: enabled ? onChanged : null,
        ),
      ),
    );
  }

  Widget buildTimerButton(String label, int seconds) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4),
        child: ElevatedButton(
          onPressed: () => setLampTimer(seconds),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.white.withOpacity(0.14),
            foregroundColor: Colors.white,
            elevation: 0,
            padding: const EdgeInsets.symmetric(vertical: 14),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
              side: BorderSide(color: Colors.white.withOpacity(0.2)),
            ),
          ),
          child: Text(
            label,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bool manualMode = mode == "MANUAL";

    return Scaffold(
      body: Container(
        width: double.infinity,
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
                padding: const EdgeInsets.all(18),
                child: Column(
                  children: [

                    const SizedBox(height: 8),

                    TweenAnimationBuilder<double>(
                      tween: Tween(begin: 0.92, end: 1),
                      duration: const Duration(milliseconds: 1000),
                      curve: Curves.elasticOut,
                      builder: (context, value, child) {
                        return Transform.scale(
                          scale: value,
                          child: child,
                        );
                      },
                      child: buildGlassCard(
                        child: Padding(
                          padding: const EdgeInsets.all(20),
                          child: Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(14),
                                decoration: BoxDecoration(
                                  color: Colors.white.withOpacity(0.14),
                                  borderRadius: BorderRadius.circular(18),
                                ),
                                child: const Icon(
                                  Icons.home_rounded,
                                  color: Colors.white,
                                  size: 34,
                                ),
                              ),
                              const SizedBox(width: 14),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text(
                                      "Danial Smart Home",
                                      style: TextStyle(
                                        fontSize: 22,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.white,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      "Control your smart lamp system in real-time",
                                      style: TextStyle(
                                        fontSize: 13.5,
                                        color: Colors.white.withOpacity(0.75),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 20),

                    buildGlassCard(
                      child: ListTile(
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 18,
                          vertical: 8,
                        ),
                        leading: Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Colors.blueAccent.withOpacity(0.18),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: const Icon(
                            Icons.settings,
                            color: Colors.lightBlueAccent,
                            size: 28,
                          ),
                        ),
                        title: const Text(
                          "Control Mode",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        subtitle: Text(
                          manualMode
                              ? "Manual control enabled"
                              : "Automatic control enabled",
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.75),
                          ),
                        ),
                        trailing: DropdownButton<String>(
                          value: mode,
                          dropdownColor: const Color(0xFF203A43),
                          style: const TextStyle(color: Colors.white),
                          underline: const SizedBox(),
                          items: const [
                            DropdownMenuItem(
                              value: "AUTO",
                              child: Text("AUTO"),
                            ),
                            DropdownMenuItem(
                              value: "MANUAL",
                              child: Text("MANUAL"),
                            ),
                          ],
                          onChanged: (value) {
                            if (value != null) {
                              updateMode(value);
                            }
                          },
                        ),
                      ),
                    ),

                    const SizedBox(height: 18),

                    buildSwitchCard(
                      title: "Relay Lamp Control",
                      subtitle: manualMode
                          ? (relaySwitch ? "Lamp is currently ON" : "Lamp is currently OFF")
                          : "Switch disabled in AUTO mode",
                      icon: Icons.lightbulb_rounded,
                      value: relaySwitch,
                      enabled: manualMode,
                      onChanged: updateRelaySwitch,
                    ),

                    const SizedBox(height: 18),

                    buildSwitchCard(
                      title: "Buzzer Control",
                      subtitle: buzzerSwitch
                          ? "Security buzzer is active"
                          : "Security buzzer is inactive",
                      icon: Icons.notifications_active_rounded,
                      value: buzzerSwitch,
                      onChanged: updateBuzzer,
                    ),

                    const SizedBox(height: 18),

                    buildGlassCard(
                      child: Padding(
                        padding: const EdgeInsets.all(20),
                        child: Column(
                          children: [
                            Row(
                              children: [
                                Container(
                                  padding: const EdgeInsets.all(12),
                                  decoration: BoxDecoration(
                                    color: Colors.orangeAccent.withOpacity(0.18),
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                  child: const Icon(
                                    Icons.timer_outlined,
                                    color: Colors.orangeAccent,
                                    size: 28,
                                  ),
                                ),
                                const SizedBox(width: 12),
                                const Expanded(
                                  child: Text(
                                    "Lamp Timer",
                                    style: TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                              ],
                            ),

                            const SizedBox(height: 18),

                            AnimatedContainer(
                              duration: const Duration(milliseconds: 400),
                              width: double.infinity,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 18,
                                vertical: 16,
                              ),
                              decoration: BoxDecoration(
                                color: countdown > 0
                                    ? Colors.greenAccent.withOpacity(0.15)
                                    : Colors.white.withOpacity(0.08),
                                borderRadius: BorderRadius.circular(18),
                              ),
                              child: Text(
                                countdown > 0
                                    ? "⏳ $countdown sec remaining"
                                    : "No Timer Active",
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: countdown > 0
                                      ? Colors.greenAccent
                                      : Colors.white,
                                ),
                              ),
                            ),

                            const SizedBox(height: 18),

                            Row(
                              children: [
                                buildTimerButton("30 SEC", 30),
                                buildTimerButton("60 SEC", 60),
                                buildTimerButton("120 SEC", 120),
                              ],
                            ),

                            const SizedBox(height: 22),

                            SizedBox(
                              width: double.infinity,
                              child: ElevatedButton.icon(
                                onPressed: () {
                                  Navigator.push(
                                    context,
                                    PageRouteBuilder(
                                      transitionDuration:
                                      const Duration(milliseconds: 500),
                                      pageBuilder: (
                                          context,
                                          animation,
                                          secondaryAnimation,
                                          ) {
                                        return const SmartlampControlPage();
                                      },
                                      transitionsBuilder: (
                                          context,
                                          animation,
                                          secondaryAnimation,
                                          child,
                                          ) {
                                        final offsetAnimation = Tween<Offset>(
                                          begin: const Offset(1, 0),
                                          end: Offset.zero,
                                        ).animate(
                                          CurvedAnimation(
                                            parent: animation,
                                            curve: Curves.easeInOut,
                                          ),
                                        );

                                        return SlideTransition(
                                          position: offsetAnimation,
                                          child: child,
                                        );
                                      },
                                    ),
                                  );
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.blueAccent,
                                  foregroundColor: Colors.white,
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 16,
                                  ),
                                  elevation: 8,
                                  shadowColor:
                                  Colors.blueAccent.withOpacity(0.45),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(18),
                                  ),
                                ),
                                icon: const Icon(Icons.monitor_heart_outlined),
                                label: const Text(
                                  "Go to Monitor Page",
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

                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}