import 'package:flutter/material.dart';
import 'dart:async';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';
import '../themes/app_theme.dart';
import '../providers/workout_provider.dart';

class WorkoutScreen extends StatefulWidget {
  const WorkoutScreen({super.key});

  @override
  State<WorkoutScreen> createState() => _WorkoutScreenState();
}

class _WorkoutScreenState extends State<WorkoutScreen> {
  String _selectedWorkout = 'Running';
  final List<Map<String, dynamic>> _workoutTypes = [
    {'name': 'Running', 'icon': FontAwesomeIcons.personRunning},
    {'name': 'Cycling', 'icon': FontAwesomeIcons.personBiking},
    {'name': 'Gym', 'icon': FontAwesomeIcons.dumbbell},
    {'name': 'Yoga', 'icon': FontAwesomeIcons.yinYang},
  ];

  bool _isRunning = false;
  int _seconds = 0;
  Timer? _timer;

  void _startTimer() {
    setState(() {
      _isRunning = true;
    });
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        _seconds++;
      });
    });
  }

  void _pauseTimer() {
    setState(() {
      _isRunning = false;
    });
    _timer?.cancel();
  }

  void _stopTimer() async {
    if (_seconds > 0) {
      final workoutProvider = Provider.of<WorkoutProvider?>(context, listen: false);
      if (workoutProvider != null) {
        await workoutProvider.saveWorkout(
          type: _selectedWorkout,
          durationSeconds: _seconds,
          caloriesBurned: _seconds * 0.15,
        );
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Workout saved successfully!')),
          );
        }
      }
    }

    setState(() {
      _isRunning = false;
      _seconds = 0;
    });
    _timer?.cancel();
  }

  String _formatTime(int seconds) {
    int minutes = seconds ~/ 60;
    int remainingSeconds = seconds % 60;
    return '${minutes.toString().padLeft(2, '0')}:${remainingSeconds.toString().padLeft(2, '0')}';
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Workout Timer'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            // Workout Type Selection
            SizedBox(
              height: 100,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: _workoutTypes.length,
                itemBuilder: (context, index) {
                  final type = _workoutTypes[index];
                  final isSelected = _selectedWorkout == type['name'];
                  return GestureDetector(
                    onTap: () {
                      if (!_isRunning && _seconds == 0) {
                        setState(() {
                          _selectedWorkout = type['name'];
                        });
                      }
                    },
                    child: Container(
                      width: 80,
                      margin: const EdgeInsets.only(right: 16),
                      decoration: BoxDecoration(
                        color: isSelected ? AppTheme.primaryColor : Theme.of(context).cardColor,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          FaIcon(
                            type['icon'],
                            color: isSelected ? AppTheme.darkBackgroundColor : Colors.grey,
                          ),
                          const SizedBox(height: 8),
                          Text(
                            type['name'],
                            style: TextStyle(
                              color: isSelected ? AppTheme.darkBackgroundColor : Colors.grey,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 32),
            
            // Timer Display
            Stack(
              alignment: Alignment.center,
              children: [
                SizedBox(
                  width: 300,
                  height: 300,
                  child: CircularProgressIndicator(
                    value: _seconds > 0 ? (_seconds % 60) / 60 : 0.0,
                    strokeWidth: 15,
                    backgroundColor: Theme.of(context).cardColor,
                    valueColor: AlwaysStoppedAnimation<Color>(AppTheme.accentBlue),
                  ),
                ),
                Column(
                  children: [
                    Text(
                      _selectedWorkout,
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(color: Colors.grey),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      _formatTime(_seconds),
                      style: Theme.of(context).textTheme.displayLarge?.copyWith(
                        fontSize: 64,
                        fontFeatures: const [FontFeature.tabularFigures()],
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '${(_seconds * 0.15).toStringAsFixed(1)} kcal',
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: AppTheme.primaryColor,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 32),
            
            // Controls
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                if (_seconds > 0)
                  FloatingActionButton.large(
                    heroTag: 'stop',
                    onPressed: _stopTimer,
                    backgroundColor: Colors.redAccent,
                    child: const FaIcon(FontAwesomeIcons.stop, color: Colors.white),
                  ),
                FloatingActionButton.large(
                  heroTag: 'play_pause',
                  onPressed: _isRunning ? _pauseTimer : _startTimer,
                  backgroundColor: AppTheme.primaryColor,
                  child: FaIcon(
                    _isRunning ? FontAwesomeIcons.pause : FontAwesomeIcons.play,
                    color: AppTheme.darkBackgroundColor,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}
