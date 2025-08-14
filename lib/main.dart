import 'package:flutter/material.dart';
import 'package:flutter_application_2/tiny_triumphs.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'room_customizer.dart'; 
import 'self_care.dart';
import 'mood_screen.dart';
import 'on_boarding.dart';


void main() {
  runApp(MaterialApp(debugShowCheckedModeBanner: false,
  home: MoodScreen()));
}

class MoodScreen extends StatefulWidget {
  const MoodScreen({super.key});

  @override
  State<MoodScreen> createState() => _MoodScreenState();
}

class _MoodScreenState extends State<MoodScreen> {
  String selectedMood = "Lonely";

  final List<Map<String, String>> moods = [
    {'label': 'Excited', 'image': 'assets/excited.png'},
    {'label': 'Lonely', 'image': 'assets/lonely.png'},
    {'label': 'Relaxed', 'image': 'assets/relaxed.png'},
    {'label': 'Stressed', 'image': 'assets/stressed.png'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFFCEFFD),
      appBar: AppBar(
        backgroundColor: Color(0xFFFCEFFD),
        elevation: 0,
        title: Row(
          children: [
            Image.asset('assets/logo.png', height: 30),
            SizedBox(width: 10),
            Text('InnerGlow', style: TextStyle(color: Colors.black87)),
          ],
        ),
        actions: const [
          Icon(Icons.notifications_none, color: Colors.black54),
          SizedBox(width: 15),
          Icon(Icons.settings, color: Colors.black54),
          SizedBox(width: 10),
          CircleAvatar(
            backgroundColor: Color(0xFFDCDCDC),
            child: Icon(Icons.person, color: Colors.black54),
          ),
          SizedBox(width: 15),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 20, top: 10),
              child: RichText(
                text: TextSpan(
                  text: "Good Morning,\n",
                  style: TextStyle(fontSize: 22, color: Color(0xFF863668)),
                  children: [
                    TextSpan(
                      text: "Dharini",
                      style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 20),
            Center(
              child: Container(
                width: 360,
                padding: EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Color.fromARGB(255, 238, 225, 233),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  children: [
                    Text(
                      "What's one word to describe how you're feeling?",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontFamily: 'Sansation',
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: Colors.black87,
                      ),
                    ),
                    SizedBox(height: 20),
                    GridView.count(
                      crossAxisCount: 2,
                      shrinkWrap: true,
                      crossAxisSpacing: 10,
                      mainAxisSpacing: 10,
                      physics: NeverScrollableScrollPhysics(),
                      children: moods.map((mood) {
                        final isSelected = mood['label'] == selectedMood;
                        return GestureDetector(
                          onTap: () {
                            setState(() {
                              selectedMood = mood['label']!;
                            });
                          },
                          child: Container(
                            decoration: BoxDecoration(
                              color: Colors.white,
                              border: isSelected
                                  ? Border.all(
                                      color: Colors.purple,
                                      width: 2,
                                    )
                                  : null,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            padding: EdgeInsets.all(8),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Image.asset(
                                  mood['image']!,
                                  height: 60,
                                ),
                                SizedBox(height: 10),
                                Text(
                                  mood['label']!,
                                  style: TextStyle(
                                    fontWeight: FontWeight.w500,
                                    fontSize: 16,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 20),
            Center(
              child: Text(
                "You're feeling $selectedMood today. Let's work on that!",
                style: TextStyle(
                  color: Color(0xFF863668),
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),
            SizedBox(height: 10),
            Center(
              child: Text(
                "Ready to begin! Explore",
                style: TextStyle(
                  color: Colors.black87,
                  fontWeight: FontWeight.bold,
                  fontSize: 17,
                ),
              ),
            ),
            SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.black54),
                    borderRadius: BorderRadius.circular(20),
                    color: Colors.white,
                  ),
                  child: Text(
                    "Recommended",
                    style: TextStyle(fontWeight: FontWeight.w500),
                  ),
                ),
              ),
            ),
            SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  _buildCard("Inner Echo", "assets/echo.png", "Your emotions, your voice—\nreflected back to you."),
                  SizedBox(height: 12),
                  _buildCard("DeepRest", "assets/rest.png", "Your emotions, your voice—\nreflected back to you." , onTap: () {
                   Navigator.push(context, MaterialPageRoute(builder:(context) => Sleep())
                   ); 
                  }),
                  SizedBox(height: 12),
                  _buildCard("self-Care Tasks", "assets/selfcare.png", "Your emotions, your voice—\nreflected back to you." , onTap: () {
                   Navigator.push(context, MaterialPageRoute(builder:(context) => SelfCare())
                   ); 
                  }),
                  SizedBox(height: 12),
                  _buildCard("Bloom Buddy", "assets/bloom.png", "Complete your self-care tasks\nand nurture your plant as it flourishes."),
                  SizedBox(height: 12),
                  _buildCard("Safe Heaven", "assets/safe.png", "Your emotions, your voice—\nreflected back to you.", onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => RoomCustomizer()), // Navigation to RoomCustomizer screen
                    );
                  }),
                  SizedBox(height: 12),
                  _buildCard("Tiny Triumphs", "assets/triumphs.png", "Your emotions, your voice—\nreflected back to you.", onTap: () async {
  final prefs = await SharedPreferences.getInstance();
  final hasSeenOnboarding = prefs.getBool('hasSeenOnboarding') ?? false;

  if (!hasSeenOnboarding) {
    await prefs.setBool('hasSeenOnboarding', true);
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => OnBoarding(
          onFinish: () {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => TinyTriumphs()),
            );
          },
        ),
      ),
    );
  } else {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => TinyTriumphs()),
    );
  }
}),

                  SizedBox(height: 12),
                  _buildCard("InnerTrack", "assets/track.png", "Your emotions, your voice—\nreflected back to you."),
                ],
              ),
            ),
            SizedBox(height: 20),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: Color(0xFF863668),
        unselectedItemColor: Colors.grey,
        currentIndex: 0,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.chat_bubble_outline), label: "Chat"),
          BottomNavigationBarItem(icon: Icon(Icons.mediation), label: "Wellness"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
    );
  }

  Widget _buildCard(String title, String imagePath, String subtitle, {VoidCallback? onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: Color(0xFF863668),
          borderRadius: BorderRadius.circular(16),
        ),
        child: ListTile(
          contentPadding: EdgeInsets.all(16),
          title: Text(
            title,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.white,
              fontSize: 18,
            ),
          ),
          subtitle: Text(
            subtitle,
            style: TextStyle(
              color: Colors.white70,
              fontSize: 13.5,
            ),
          ),
          trailing: Image.asset(
            imagePath,
            height: 60,
          ),
        ),
      ),
    );
  }
}
