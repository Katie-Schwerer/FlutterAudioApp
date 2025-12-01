import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';

void main() {
  runApp(AudioPlaybackApp());
}

class AudioPlaybackApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Audio Playback App',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: AudioPlaybackScreen(),
    );
  }
}

class AudioPlaybackScreen extends StatefulWidget {
  @override
  _AudioPlaybackScreenState createState() => _AudioPlaybackScreenState();
}

class _AudioPlaybackScreenState extends State<AudioPlaybackScreen> {
  final AudioPlayer _audioPlayer = AudioPlayer();
  bool _isPlaying = false;

  void _playAudio() async {
    //await _audioPlayer.play(AssetSource('myfiles/sample.mp3')); // Updated line
    final AudioCache player = AudioCache( prefix: 'myfiles/' );
    _audioPlayer.audioCache = player;
    _audioPlayer.play(AssetSource("sample.mp3"));

    setState(() {
      _isPlaying = true;
    });
  }

  void _stopAudio() async {
    await _audioPlayer.stop();
    setState(() {
      _isPlaying = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Audio Playback'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Text(
              'Press a button to control audio playback:',
              style: TextStyle(fontSize: 20),
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                ElevatedButton(
                  onPressed: _isPlaying ? null : _playAudio,
                  child: Text('Play'),
                ),
                SizedBox(width: 10),
                ElevatedButton(
                  onPressed: !_isPlaying ? null : _stopAudio,
                  child: Text('Stop'),
                )
              ]
            )
          ]
        )
      )
    );
  }
}