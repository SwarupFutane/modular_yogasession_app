import 'package:flutter/material.dart';

class SessionControls extends StatelessWidget {
  final bool isPlaying;
  final bool isPaused;
  final VoidCallback onStart;
  final VoidCallback onPause;
  final VoidCallback onResume;
  final VoidCallback onStop;

  const SessionControls({
    super.key,
    required this.isPlaying,
    required this.isPaused,
    required this.onStart,
    required this.onPause,
    required this.onResume,
    required this.onStop,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(32.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (!isPlaying && !isPaused) _buildStartButton(),
          if (isPlaying) _buildPauseButton(),
          if (isPaused) ..._buildPausedControls(),
        ],
      ),
    );
  }

  Widget _buildStartButton() {
    return FloatingActionButton.extended(
      onPressed: onStart,
      backgroundColor: Colors.white,
      foregroundColor: const Color(0xFF6A4C93),
      icon: const Icon(Icons.play_arrow),
      label: const Text('START'),
    );
  }

  Widget _buildPauseButton() {
    return FloatingActionButton(
      onPressed: onPause,
      backgroundColor: Colors.white,
      foregroundColor: const Color(0xFF6A4C93),
      child: const Icon(Icons.pause),
    );
  }

  List<Widget> _buildPausedControls() {
    return [
      FloatingActionButton(
        onPressed: onResume,
        backgroundColor: Colors.white,
        foregroundColor: const Color(0xFF6A4C93),
        child: const Icon(Icons.play_arrow),
      ),
      const SizedBox(width: 16),
      FloatingActionButton(
        onPressed: onStop,
        backgroundColor: Colors.red,
        foregroundColor: Colors.white,
        child: const Icon(Icons.stop),
      ),
    ];
  }
}
