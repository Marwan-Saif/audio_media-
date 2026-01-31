import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';

class AudioPlayerScreen extends StatefulWidget {
  @override
  _AudioPlayerScreenState createState() => _AudioPlayerScreenState();
}

class _AudioPlayerScreenState extends State<AudioPlayerScreen> {
  final AudioPlayer _player = AudioPlayer();
  final String _defaultUrl = 'https://server17.mp3quran.net/tafseer/tabri/001.mp3'; // Default URL
  bool _isLoading = false;
  String? _errorMessage;
  PlayerState? _playerState;

  @override
  void initState() {
    super.initState();
    // Listen to player state changes
    _player.playerStateStream.listen((state) {
      setState(() {
        _playerState = state;
        _isLoading = state.processingState == ProcessingState.loading ||
                     state.processingState == ProcessingState.buffering;
      });
    });
  }

  Future<void> _playAudio() async {
    setState(() {
      _errorMessage = null;
      _isLoading = true;
    });

    try {
      await _player.setUrl(_defaultUrl);
      _player.play();
    } catch (e) {
      setState(() => _errorMessage = 'Error loading audio: $e');
    }
  }

  void _pauseAudio() {
    _player.pause();
  }

  void _stopAudio() {
    _player.stop();
  }

  @override
  void dispose() {
    _player.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Audio Player')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Display the default URL for reference
            Text(
              'Playing from: $_defaultUrl',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 20),

            // Control Buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: _isLoading ? null : _playAudio,
                  child: Text('Play'),
                ),
                SizedBox(width: 10),
                ElevatedButton(
                  onPressed: _playerState?.playing == true ? _pauseAudio : null,
                  child: Text('Pause'),
                ),
                SizedBox(width: 10),
                ElevatedButton(
                  onPressed: _stopAudio,
                  child: Text('Stop'),
                ),
              ],
            ),
            SizedBox(height: 20),

            // Loading Indicator
            if (_isLoading) CircularProgressIndicator(),

            // Error Message
            if (_errorMessage != null)
              Text(
                _errorMessage!,
                style: TextStyle(color: Colors.red),
              ),

            // Player State Info
            if (_playerState != null)
              Text('State: ${_playerState!.processingState}'),
          ],
        ),
      ),
    );
  }
}