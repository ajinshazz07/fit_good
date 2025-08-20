import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:provider/provider.dart';
import '../main.dart';
import '../view/homescreen.dart';

class StopwatchScreen extends StatefulWidget {
  @override
  _StopwatchScreenState createState() => _StopwatchScreenState();
}

class _StopwatchScreenState extends State<StopwatchScreen> {
  late Stopwatch _stopwatch;
  late Timer _timer;
  bool isRunning = false;
  List<String> lapTimes = [];
  List<String> history = [];
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _stopwatch = Stopwatch();
    _loadHistory();
  }

  void _startStopwatch() {
    if (_stopwatch.isRunning) {
      _stopwatch.stop();
    } else {
      _stopwatch.start();
      _timer = Timer.periodic(Duration(milliseconds: 100), (timer) {
        setState(() {});
      });
    }
    setState(() {
      isRunning = _stopwatch.isRunning;
    });
  }

  void _resetStopwatch() {
    if (_stopwatch.elapsedMilliseconds > 0) {
      _saveToHistory();
    }
    _stopwatch.reset();
    lapTimes.clear();
    setState(() {});
  }

  void _recordLap() {
    if (_stopwatch.isRunning) {
      setState(() {
        lapTimes.add(_formattedTime());
      });

      Future.delayed(Duration(milliseconds: 200), () {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: Duration(milliseconds: 500),
          curve: Curves.easeOut,
        );
      });
    }
  }

  String _formattedTime() {
    final milliseconds = _stopwatch.elapsedMilliseconds;
    final minutes = (milliseconds ~/ 60000).toString().padLeft(2, '0');
    final seconds = ((milliseconds % 60000) ~/ 1000).toString().padLeft(2, '0');
    final centiseconds = ((milliseconds % 1000) ~/ 10).toString().padLeft(2, '0');
    return "$minutes:$seconds:$centiseconds";
  }

  Future<void> _saveToHistory() async {
    final prefs = await SharedPreferences.getInstance();
    final timeRecord = "${DateTime.now().toLocal()} - ${_formattedTime()}";
    history.add(timeRecord);
    await prefs.setStringList('stopwatch_history', history);
  }

  Future<void> _loadHistory() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      history = prefs.getStringList('stopwatch_history') ?? [];
    });
  }

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    return Scaffold(
      backgroundColor: themeProvider.isDarkTheme ? Colors.black : Colors.white,
      appBar: AppBar(
        leading: IconButton(onPressed: (){
          Navigator.pushReplacement(context, MaterialPageRoute(builder: (BuildContext context) {
            return HomeScreen();
          }));
        }, icon: Icon(Icons.arrow_back_outlined)),
        backgroundColor: themeProvider.isDarkTheme ? Colors.red.shade900 : Colors.blue,
        title: Text("Stopwatch", style: GoogleFonts.oswald(fontSize: 24)),
        centerTitle: true,
        actions: [
          IconButton(
            icon: Icon(themeProvider.isDarkTheme ? Icons.dark_mode : Icons.light_mode),
            onPressed: themeProvider.toggleTheme,
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            flex: 3,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("Time", style: GoogleFonts.oswald(fontSize: 24, color: themeProvider.isDarkTheme ? Colors.white70 : Colors.black87)),
                SizedBox(height: 10),
                Text(
                  _formattedTime(),
                  style: GoogleFonts.lato(fontSize: 60, color: themeProvider.isDarkTheme ? Colors.white : Colors.black, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 30),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _buildControlButton(Icons.play_arrow, "Start", _startStopwatch, Colors.green),
                    SizedBox(width: 20),
                    _buildControlButton(Icons.stop, "Stop", _startStopwatch, Colors.red),
                    SizedBox(width: 20),
                    _buildControlButton(Icons.refresh, "Reset", _resetStopwatch, Colors.orange),
                    SizedBox(width: 20),
                    _buildControlButton(Icons.flag, "Lap", _recordLap, Colors.blue),
                  ],
                ),
              ],
            ),
          ),
          Expanded(
            flex: 2,
            child: Container(
              padding: EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: themeProvider.isDarkTheme ? Colors.white.withOpacity(0.1) : Colors.black.withOpacity(0.1),
                borderRadius: BorderRadius.only(topLeft: Radius.circular(20), topRight: Radius.circular(20)),
              ),
              child: Column(
                children: [
                  Text("Lap Times", style: GoogleFonts.lato(fontSize: 20, color: themeProvider.isDarkTheme ? Colors.white70 : Colors.black87)),
                  Divider(),
                  Expanded(
                    child: lapTimes.isEmpty
                        ? Center(child: Text("No laps recorded", style: GoogleFonts.lato(fontSize: 16)))
                        : ListView.builder(
                      controller: _scrollController,
                      itemCount: lapTimes.length,
                      itemBuilder: (context, index) {
                        return ListTile(
                          leading: CircleAvatar(
                            backgroundColor: Colors.red.shade900,
                            child: Text("#${index + 1}", style: GoogleFonts.lato(color: Colors.white)),
                          ),
                          title: Text(lapTimes[index], style: GoogleFonts.lato(fontSize: 18)),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildControlButton(IconData icon, String label, VoidCallback onPressed, Color color) {
    return Column(
      children: [
        FloatingActionButton(
          backgroundColor: color,
          onPressed: onPressed,
          child: Icon(icon, size: 30, color: Colors.white),
        ),
        SizedBox(height: 8),
        Text(label, style: GoogleFonts.lato(fontSize: 16)),
      ],
    );
  }
}
