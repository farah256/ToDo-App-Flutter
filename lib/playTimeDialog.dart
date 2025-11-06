import 'dart:async';

import 'package:flutter/material.dart';

class PlayTimeDialog extends StatefulWidget {
  final TimeOfDay duration;
  final VoidCallback? onTimerComplete;
  const PlayTimeDialog({
    super.key,
    required this.duration, this.onTimerComplete
      });

  @override
  State<PlayTimeDialog> createState() => _PlayTimeDialogState();
}

class _PlayTimeDialogState extends State<PlayTimeDialog> {
  late int _remainingSeconds;
  bool _isRunning = false;
  Timer? _timer;
  late int _reward = 0;

  @override
  void initState() {
    super.initState();
    _remainingSeconds = widget.duration.hour * 3600 + widget.duration.minute * 60;
  }

  void _startTimer() {
    setState(() {
      _isRunning = true;
    });

    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      setState(() {
        if (_remainingSeconds > 0) {
          _remainingSeconds--;
        } else {
          _timer?.cancel();
          _isRunning = false;
          _showCompletionDialog();
           widget.onTimerComplete?.call();
        }
      });
    });
  }

  void _pauseTimer() {
    setState(() {
      _isRunning = false;
    });
    _timer?.cancel();
  }

  void _resumeTimer() {
    _startTimer();
  }

  void _restartTimer() {
    setState(() {
      _remainingSeconds = widget.duration.hour * 3600 + widget.duration.minute * 60;
      _isRunning = false;
    });
    _timer?.cancel();
  }

  void _showCompletionDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Timer Complete!'),
        content: Text('Your task timer has finished.'),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop(); 
              Navigator.of(context).pop();

            },
            child: Text('OK'),
          ),
        ],
      ),
    );
  }
  

  String _formatTime(int totalSeconds) {
    final hours = totalSeconds ~/ 3600;
    final minutes = (totalSeconds % 3600) ~/ 60;
    final seconds = totalSeconds % 60;

    if (hours > 0) {
      return '${hours.toString().padLeft(2, '0')}:${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
    } else {
      return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text('Task Timer'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            _formatTime(_remainingSeconds),
            style: TextStyle(
              fontSize: 40,
              fontWeight: FontWeight.bold,
              color: _remainingSeconds <= 60 ? Colors.red : Colors.black,
            ),
          ),
          SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              if (!_isRunning && _remainingSeconds > 0)
                IconButton(
                  onPressed: _remainingSeconds > 0 ? _resumeTimer : null,
                  icon: Icon(Icons.play_arrow, size: 40),
                  color: Colors.green,
                ),
              if (_isRunning)
                IconButton(
                  onPressed: _pauseTimer,
                  icon: Icon(Icons.pause, size: 40),
                  color: Colors.orange,
                ),
              IconButton(
                onPressed: _restartTimer,
                icon: Icon(Icons.replay, size: 40),
                color: Colors.blue,
              ),
            ],
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () {
            _timer?.cancel();
            Navigator.of(context).pop();
          },
          child: Text('Close'),
        ),
      ],
    );
  }
}