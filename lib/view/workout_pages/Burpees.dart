import 'dart:async';
import 'package:flutter/material.dart';

class BurpeesScreen extends StatefulWidget {
  const BurpeesScreen({super.key});

  @override
  State<BurpeesScreen> createState() => _BurpeesScreenState();
}

class _BurpeesScreenState extends State<BurpeesScreen> {
  int _counter = 0;
  bool _isRunning = false;
  Timer? _timer;

  void _startTimer() {
    if (!_isRunning) {
      setState(() => _isRunning = true);
      _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
        if (mounted) {
          setState(() => _counter++);
        } else {
          _stopTimer();
        }
      });
    }
  }

  void _stopTimer() {
    _timer?.cancel();
    setState(() => _isRunning = false);
  }

  void _restartCounter() {
    _stopTimer();
    setState(() => _counter = 0);
  }

  void _addBurpee() {
    setState(() => _counter++);
  }

  @override
  void dispose() {
    _stopTimer();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.red,
        title: const Text("Burpees Counter"),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Image Section
            Container(
              width: double.infinity,
              height: 250,
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage("assets/images/burpees.jpg"),
                  fit: BoxFit.cover,
                ),
              ),
            ),

            // Content Section
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    "Burpees Count: $_counter",
                    style: const TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.red,
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Buttons Row
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        ElevatedButton.icon(
                          onPressed: _isRunning ? null : _startTimer,
                          style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
                          icon: const Icon(Icons.play_arrow),
                          label: const Text("Start"),
                        ),
                        const SizedBox(width: 10),
                        ElevatedButton.icon(
                          onPressed: _isRunning ? _stopTimer : null,
                          style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                          icon: const Icon(Icons.pause),
                          label: const Text("Stop"),
                        ),
                        const SizedBox(width: 10),
                        ElevatedButton.icon(
                          onPressed: _restartCounter,
                          style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
                          icon: const Icon(Icons.refresh),
                          label: const Text("Restart"),
                        ),
                        const SizedBox(width: 10),
                        ElevatedButton.icon(
                          onPressed: _addBurpee,
                          style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
                          icon: const Icon(Icons.add),
                          label: const Text("+1 Burpee"),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 16),

                  // Benefits Section
                  const Text(
                    "Benefits of Burpees",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.red,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16.0),
                    child: Text(
                      "Burpees are a full-body exercise that improves strength, endurance, and cardiovascular fitness. "
                          "They engage multiple muscle groups, enhance agility, and boost overall metabolism. "
                          "Regular burpees can contribute to better athletic performance and weight management.",
                      style: TextStyle(fontSize: 16, height: 1.5),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
