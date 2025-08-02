import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:modularyogasessionapp/%20widgets/pose_display.dart';
import 'package:modularyogasessionapp/%20widgets/session_controls.dart';
import 'dart:async';
import '../models/yoga_session.dart';
import '../services/yoga_session_service.dart';



class YogaSessionScreen extends StatefulWidget {
  final YogaSession session;

  const YogaSessionScreen({super.key, required this.session});

  @override
  State<YogaSessionScreen> createState() => _YogaSessionScreenState();
}

class _YogaSessionScreenState extends State<YogaSessionScreen>
    with TickerProviderStateMixin {
  late AudioPlayer _audioPlayer;
  late AudioPlayer _backgroundPlayer;
  late List<SequenceSegment> _expandedSequence;

  int _currentSegmentIndex = 0;
  int _currentScriptIndex = 0;
  int _segmentElapsedTime = 0;
  bool _isPlaying = false;
  bool _isPaused = false;

  Timer? _timer;
  String _currentImageRef = '';
  String _currentText = '';

  @override
  void initState() {
    super.initState();
    _audioPlayer = AudioPlayer();
    _backgroundPlayer = AudioPlayer();
    _expandedSequence = YogaSessionService.expandLoops(
      widget.session.sequence,
      widget.session.metadata.defaultLoopCount,
    );
    _initializeSession();
  }

  void _initializeSession() async {
    if (_expandedSequence.isNotEmpty) {
      final firstSegment = _expandedSequence[0];
      if (firstSegment.script.isNotEmpty) {
        setState(() {
          _currentImageRef = firstSegment.script[0].imageRef;
          _currentText = firstSegment.script[0].text;
        });
      }
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    _audioPlayer.dispose();
    _backgroundPlayer.dispose();
    super.dispose();
  }

  double get _totalProgress {
    if (_expandedSequence.isEmpty) return 0.0;

    int totalDuration = _expandedSequence.fold(0, (sum, segment) => sum + segment.durationSec);
    int elapsedDuration = 0;

    for (int i = 0; i < _currentSegmentIndex; i++) {
      elapsedDuration += _expandedSequence[i].durationSec;
    }
    elapsedDuration += _segmentElapsedTime;

    return totalDuration > 0 ? elapsedDuration / totalDuration : 0.0;
  }

  String _getImagePath() {
    final imagePath = widget.session.assets.images[_currentImageRef];
    return imagePath != null ? 'assets/images/$imagePath' : 'assets/images/Base.png';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF2D3436), Color(0xFF636E72)],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              _buildHeader(),
              _buildProgressBar(),
              const SizedBox(height: 40),
              Expanded(
                child: PoseDisplay(
                  imagePath: _getImagePath(),
                  instructionText: _currentText,
                ),
              ),
              SessionControls(
                isPlaying: _isPlaying,
                isPaused: _isPaused,
                onStart: _startSession,
                onPause: _pauseSession,
                onResume: _resumeSession,
                onStop: _stopSession,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Row(
        children: [
          IconButton(
            onPressed: _stopSession,
            icon: const Icon(Icons.close, color: Colors.white),
          ),
          Expanded(
            child: Text(
              widget.session.metadata.title,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          const SizedBox(width: 48),
        ],
      ),
    );
  }

  Widget _buildProgressBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: LinearProgressIndicator(
        value: _totalProgress,
        backgroundColor: Colors.white24,
        valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
      ),
    );
  }

  void _startSession() async {
    if (_expandedSequence.isEmpty) return;

    setState(() {
      _isPlaying = true;
      _isPaused = false;
    });

    await _playCurrentSegment();
    _startTimer();
  }

  void _pauseSession() {
    setState(() {
      _isPaused = true;
      _isPlaying = false;
    });
    _timer?.cancel();
    _audioPlayer.pause();
  }

  void _resumeSession() {
    setState(() {
      _isPaused = false;
      _isPlaying = true;
    });
    _audioPlayer.resume();
    _startTimer();
  }

  void _stopSession() {
    setState(() {
      _isPlaying = false;
      _isPaused = false;
    });
    _timer?.cancel();
    _audioPlayer.stop();
    Navigator.pop(context);
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        _segmentElapsedTime++;
      });

      _updateCurrentScript();

      if (_segmentElapsedTime >= _expandedSequence[_currentSegmentIndex].durationSec) {
        _moveToNextSegment();
      }
    });
  }

  void _updateCurrentScript() {
    final currentSegment = _expandedSequence[_currentSegmentIndex];

    for (int i = 0; i < currentSegment.script.length; i++) {
      final script = currentSegment.script[i];
      if (_segmentElapsedTime >= script.startSec && _segmentElapsedTime < script.endSec) {
        if (_currentScriptIndex != i) {
          setState(() {
            _currentScriptIndex = i;
            _currentImageRef = script.imageRef;
            _currentText = script.text;
          });
        }
        break;
      }
    }
  }

  void _moveToNextSegment() {
    if (_currentSegmentIndex < _expandedSequence.length - 1) {
      setState(() {
        _currentSegmentIndex++;
        _currentScriptIndex = 0;
        _segmentElapsedTime = 0;
      });
      _playCurrentSegment();
    } else {
      _completeSession();
    }
  }

  void _completeSession() {
    _timer?.cancel();
    setState(() {
      _isPlaying = false;
    });

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text('Session Complete'),
        content: const Text('Great job! You\'ve completed your yoga session.'),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pop(context);
            },
            child: const Text('FINISH'),
          ),
        ],
      ),
    );
  }

  Future<void> _playCurrentSegment() async {
    final segment = _expandedSequence[_currentSegmentIndex];
    final audioPath = widget.session.assets.audio[segment.audioRef];

    if (audioPath != null) {
      try {
        await _audioPlayer.play(AssetSource('audio/$audioPath'));
      } catch (e) {
        print('Audio playback error: $e');
      }
    }
  }
}
