
// ignore_for_file: deprecated_member_use

import 'dart:math';
import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';

void main() => runApp(const SleepCrisisApp());

class SleepCrisisApp extends StatelessWidget {
  const SleepCrisisApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Sleep(),
    );
  }
}

class Track {
  final String title;
  final String url; // Change assetPath to url

  Track({required this.title, required this.url});
}

class Mood {
  final String label;
  final IconData icon;
  final Color color;
  final String description;
  final List<Track> tracks;

  Mood(this.label, this.icon, this.color, this.description, this.tracks);
}

class Sleep extends StatefulWidget {
  const Sleep({super.key});

  @override
  State<Sleep> createState() => _SleepState();
}

class _SleepState extends State<Sleep> with TickerProviderStateMixin {
  int _currentTrackIndex = 0;
  Duration _position = Duration.zero;
  Duration _duration = Duration.zero;
  bool _isPlaying = false;
  double _volume = 1.0;

  final List<Mood> moods = [
    Mood("Calm", Icons.bedtime, const Color.fromARGB(139, 54, 53, 138),
        "Soothing silence under a peaceful night sky.",
        [
          Track(title: "Slow motion", url: "https://www.bensound.com/bensound-music/bensound-slowmotion.mp3"),
          Track(title: "Relaxing", url: "https://www.bensound.com/bensound-music/bensound-relaxing.mp3"),
          Track(title: "Tenderness", url: "https://www.bensound.com/bensound-music/bensound-relaxing.mp3"),
        ]),
    Mood("Anxious", Icons.auto_fix_high, const Color.fromARGB(204, 45, 24, 107),
        "Breathe slowly. You're safe and loved.",
        [
          Track(title: "Tranquil Mind", url: "https://www.bensound.com/bensound-music/bensound-relaxing.mp3"),
          Track(title: "Gentle Rain", url:  "https://www.soundhelix.com/examples/mp3/SoundHelix-Song-3.mp3"),
          Track(title: "Comforting Strings", url: "https://www.soundhelix.com/examples/mp3/SoundHelix-Song-16.mp3"),
        ]),
    Mood("Sad", Icons.auto_fix_high,  const Color.fromARGB(204, 21, 92, 86),
        "Comforting melodies with gentle rainfall.",
        [
          Track(title: "Soft Rain", url: "https://www.bensound.com/bensound-music/bensound-slowmotion.mp3"),
          Track(title: "Deep Focus", url: "https://www.bensound.com/bensound-music/bensound-creativeminds.mp3"),
          Track(title: "Distant Thunder", url: "https://www.soundhelix.com/examples/mp3/SoundHelix-Song-10.mp3"),
        ]),
    Mood("Restless", Icons.auto_fix_high, const Color.fromARGB(204, 43, 100, 23),
        "Soft waves to calm your racing thoughts.",
        [
          Track(title: "White Noise", url: "https://www.soundhelix.com/examples/mp3/SoundHelix-Song-4.mp3"),
          Track(title: "Forest Night", url: "https://www.soundhelix.com/examples/mp3/SoundHelix-Song-11.mp3"),
          Track(title: "Steady Beats", url: "https://www.soundhelix.com/examples/mp3/SoundHelix-Song-14.mp3"),
        ]),
    Mood("Lonely", Icons.auto_fix_high,const Color.fromARGB(204, 80, 19, 19),
        "Breathe slowly. You're safe and loved.",
        [
          Track(title: "Going Higher", url: "https://www.bensound.com/bensound-music/bensound-goinghigher.mp3"),
          Track(title: "Slow Motion", url: "https://www.bensound.com/bensound-music/bensound-slowmotion.mp3"),
          Track(title: "Relaxing", url: "https://www.bensound.com/bensound-music/bensound-relaxing.mp3"),
        ]),
  ];

  

  Mood? selectedMood;
  late AudioPlayer _audioPlayer;
  late AnimationController _glowController;
  late Animation<double> _glowAnimation;

  late AnimationController _iconPulseController;
  late Animation<double> _iconPulseAnimation;

  @override
  void initState() {
    super.initState();

    _audioPlayer = AudioPlayer();

    _glowController = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    )..repeat(reverse: true);

    _glowAnimation = Tween<double>(begin: 0.95, end: 1.15).animate(
      CurvedAnimation(parent: _glowController, curve: Curves.easeInOut),
    );

    _iconPulseController = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    )..repeat(reverse: true);

    _iconPulseAnimation = Tween<double>(begin: 0.9, end: 1.2).animate(
      CurvedAnimation(parent: _iconPulseController, curve: Curves.easeInOut),
    );
  }

  void _playTrack(String url) async {
  try {
    await _audioPlayer.setUrl(url);
    await _audioPlayer.play();
    _isPlaying = true;

    _audioPlayer.durationStream.listen((d) {
      setState(() {
        _duration = d ?? Duration.zero;
      });
    });

    _audioPlayer.positionStream.listen((p) {
      setState(() {
        _position = p;
      });
    });

    _audioPlayer.playerStateStream.listen((state) {
      setState(() {
        _isPlaying = state.playing;
      });
    });
  } catch (e) {
    debugPrint("Error playing audio: $e");
  }
}

void _togglePlayPause() {
  if (_isPlaying) {
    _audioPlayer.pause();
  } else {
    _audioPlayer.play();
  }
}

void _nextTrack() {
  final tracks = selectedMood!.tracks;
  _currentTrackIndex = (_currentTrackIndex + 1) % tracks.length;
  _playTrack(tracks[_currentTrackIndex].url);
}

void _prevTrack() {
  final tracks = selectedMood!.tracks;
  _currentTrackIndex =
      (_currentTrackIndex - 1 + tracks.length) % tracks.length;
  _playTrack(tracks[_currentTrackIndex].url);
}

  @override
  void dispose() {
    _audioPlayer.dispose();
    _glowController.dispose();
    _iconPulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Background Gradient
          AnimatedContainer(
            duration: const Duration(milliseconds: 500),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: selectedMood != null
                    ? [selectedMood!.color.withOpacity(0.8), Colors.black]
                    : [const Color(0xFF1F1C2C), const Color(0xFF928DAB)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),

          // Stars Background
          if (selectedMood != null)
            const Positioned.fill(child: TwinklingStars()),

          SafeArea(
            child: Column(
              children: [
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                  child: Row(
                    children: [
                      Icon(Icons.arrow_back, color: Colors.white),
                      SizedBox(width: 10),
                      Text(
                        "Sleep Crisis Mode",
                        style: TextStyle(color: Colors.white70, fontSize: 18),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 30),
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 24),
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.6),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Column(
                    children: [
                      const Text(
                        "How are you feeling tonight?",
                        style: TextStyle(fontSize: 18, color: Colors.white),
                      ),
                      const SizedBox(height: 20),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          moodButton(moods[0]),
                          const SizedBox(width: 12),
                          moodButton(moods[1]),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          moodButton(moods[2]),
                          const SizedBox(width: 12),
                          moodButton(moods[3]),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Center(child: moodButton(moods[4])),
                    ],
                  ),
                ),
                if (selectedMood != null) moodDisplay(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget moodButton(Mood mood) {
  final isSelected = selectedMood == mood;

  return AnimatedBuilder(
    animation: _glowAnimation,
    builder: (context, child) {
      return Transform.scale(
        scale: isSelected ? _glowAnimation.value : 1.0,
        child: Container(
          decoration: BoxDecoration(
            border: isSelected
                ? Border.all(color: Colors.white, width: 2) 
                : null,
            borderRadius: BorderRadius.circular(12),
            color: isSelected ? Colors.transparent : mood.color, 
            boxShadow: isSelected
                ? [
                    BoxShadow(
                      color: mood.color.withOpacity(0.7),
                      blurRadius: 20,
                      spreadRadius: 5,
                    ),
                  ]
                : [],
          ),
          child: SizedBox(
            width: 130,
            height: 45,
            child: ElevatedButton.icon(
              onPressed: () {
                setState(() {
                  selectedMood = mood;
                  
                  _playTrack(mood.tracks[0].url);
                });
              },
              icon: Icon(mood.icon, size: 16, color: isSelected ? Colors.white : Colors.white),
              label: Text(
                mood.label,
                style: TextStyle(
                  color: isSelected ? Colors.white : Colors.white, 
                  fontSize: 14,
                ),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: isSelected ? Colors.transparent : mood.color, 
                foregroundColor: isSelected ? Colors.white : Colors.black, 
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                textStyle: const TextStyle(fontSize: 14),
              ),
            ),
          ),
        ),
      );
    },
  );
}


  Widget moodDisplay() {
    return Expanded(
      child: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 40),
            AnimatedBuilder(
              animation: _iconPulseAnimation,
              builder: (context, child) {
                return Transform.scale(
                  scale: _iconPulseAnimation.value,
                  child: Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: selectedMood!.color.withOpacity(0.3),
                      boxShadow: [
                        BoxShadow(
                          color: selectedMood!.color.withOpacity(0.7),
                          blurRadius: 30,
                          spreadRadius: 10,
                        ),
                      ],
                    ),
                    child: Icon(
                      selectedMood!.icon,
                      size: 50,
                      color: Colors.white,
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 20),
            Text(
              selectedMood!.label,
              style: const TextStyle(
                  fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white),
            ),
            const SizedBox(height: 10),
            Text(
              selectedMood!.description,
              textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.white70, fontSize: 14),
            ),
            const SizedBox(height: 30),
            mediaControlsUI(),
            const SizedBox(height: 20), 
          ],
        ),
      ),
    );
  }


Widget mediaControlsUI() {
  final currentTrack = selectedMood!.tracks[_currentTrackIndex];

  return Column(
    children: [
      // Track Title with next/prev
      Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        decoration: BoxDecoration(
          color: Colors.white12,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              icon: const Icon(Icons.fast_rewind, color: Colors.white),
              onPressed: _prevTrack,
            ),
            Text(currentTrack.title,
                style: const TextStyle(color: Colors.white, fontSize: 14)),
            IconButton(
              icon: const Icon(Icons.fast_forward, color: Colors.white),
              onPressed: _nextTrack,
            ),
          ],
        ),
      ),
      const SizedBox(height: 10),

      // Slider + Time
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 30),
        child: Column(
          children: [
            Slider(
              value: _position.inSeconds.toDouble(),
              min: 0,
              max: _duration.inSeconds.toDouble() + 1,
              onChanged: (value) {
                _audioPlayer.seek(Duration(seconds: value.toInt()));
              },
              activeColor: Colors.white,
              inactiveColor: Colors.white30,
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(_formatDuration(_position),
                      style: const TextStyle(color: Colors.white70)),
                  Text(_formatDuration(_duration),
                      style: const TextStyle(color: Colors.white70)),
                ],
              ),
            ),
          ],
        ),
      ),
      const SizedBox(height: 10),

      // Play/Pause & Volume Icons
      Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.volume_down, color: Colors.white),
          const SizedBox(width: 20),
          GestureDetector(
            onTap: _togglePlayPause,
            child: CircleAvatar(
              radius: 30,
              backgroundColor: selectedMood?.color ?? Colors.blueGrey,
              child: Icon(
                _isPlaying ? Icons.pause : Icons.play_arrow,
                size: 40,
                color: Colors.white,
              ),
            ),
          ),
          const SizedBox(width: 20),
          const Icon(Icons.volume_up, color: Colors.white),
        ],
      ),

      // Volume Slider
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 50),
        child: Slider(
          value: _volume,
          min: 0,
          max: 1,
          onChanged: (val) {
            setState(() {
              _volume = val;
              _audioPlayer.setVolume(val);
            });
          },
          activeColor: Colors.white,
          inactiveColor: Colors.white30,
        ),
      ),
    ],
  );

    
}



  String _formatDuration(Duration duration) {
  String twoDigits(int n) => n.toString().padLeft(2, '0');
  final minutes = twoDigits(duration.inMinutes.remainder(60));
  final seconds = twoDigits(duration.inSeconds.remainder(60));
  return "$minutes:$seconds";
} 
}

class TwinklingStars extends StatefulWidget {
  const TwinklingStars({super.key});

  @override
  State<TwinklingStars> createState() => _TwinklingStarsState();
}

class _TwinklingStarsState extends State<TwinklingStars>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late List<_Star> _stars;

  @override
  void initState() {
    super.initState();
    final random = Random();
    _stars = List.generate(100, (_) {
      return _Star(
        Offset(random.nextDouble() * 400, random.nextDouble() * 800),
        0.5 + random.nextDouble(),
        random.nextDouble() * 2 * pi,
      );
    });

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
   

    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        return CustomPaint(
          painter: _StarPainter(_stars, _controller.value),
        );
      },
    );
  }
}

class _Star {
  final Offset position;
  final double radius;
  final double phase;

  _Star(this.position, this.radius, this.phase);
}

class _StarPainter extends CustomPainter {
  final List<_Star> stars;
  final double animationValue;

  _StarPainter(this.stars, this.animationValue);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint();

    for (final star in stars) {
      final twinkle = 0.5 + 0.5 * sin(animationValue * 2 * pi + star.phase);
      paint.color = Colors.white.withOpacity(twinkle);
      canvas.drawCircle(star.position, star.radius * twinkle, paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
