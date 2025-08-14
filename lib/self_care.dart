import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:confetti/confetti.dart';
import 'dart:math';

void main() => runApp(const SelfCareApp());

class SelfCareApp extends StatelessWidget {
  const SelfCareApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SelfCare(),
    );
  }
}

class SelfCare extends StatefulWidget {
  const SelfCare({super.key});

  @override
  State<SelfCare> createState() => _SelfCareState();
}

class _SelfCareState extends State<SelfCare> {

  int completedTaskCount = 0; // Tracks how many tasks are completed in the current cycle
  int taskGoal = 20; 
  int growthStage = 0;  
  int totalCompletedTasks = 0; // Constant goal


  final List<String> tasks = [
    "Take 5 deep breaths",
      "Do a quick 2-minute meditation",
      "Stretch for 3 minutes",
      "Light a scented candle or use essential oils",
      "Sit in silence for a few minutes",
      "Listen to calming music",
      "Drink a glass of water",
      "Eat a piece of fruit",
      "Take a 5-minute walk",
      "Do 10 jumping jacks",
      "Take a power nap",
      "Give yourself a mini hand or face massage",
       "Write down 3 things you're grateful for",
      "Say something kind to yourself",
      "Journal for 2 minutes",
      "Doodle or color for 5 minutes",
      "Write a letter to \"future you\"",
      "Read a short poem or inspiring quote",
       "Put your phone on silent for 10 minutes",
      "Organize one small area (desk, bag, etc.)",
      "Unsubscribe from an email you don't need",
      "Delete 5 unnecessary photos from your phone",
      "Set a 5-minute timer to just breathe and reset",
        "Send a kind text to a friend",
      "Give someone a compliment",
      "Hug yourself for a few seconds",
      "Watch a short funny video",
      "Smile at yourself in the mirror"
  ];
  int currentTaskIndex = 0;
  late ConfettiController _confettiController;

  @override
  void initState() {
    super.initState();
    _confettiController =
        ConfettiController(duration: const Duration(seconds: 2));
  }

  @override
  void dispose() {
    _confettiController.dispose();
    super.dispose();
  }

   void markTaskComplete() {
    final today = DateTime.utc(2025, 5, 7); // Set to today's date
    statusMap[today] = 'completed';
    setState(() {
      if (currentTaskIndex < tasks.length - 1) {
        currentTaskIndex++;
      }
    });
  }

  Map<DateTime, String> statusMap = {
    DateTime.utc(2025, 5, 4): 'missed',
    DateTime.utc(2025, 5, 5): 'missed',
    DateTime.utc(2025, 5, 6): 'completed',
    DateTime.utc(2025, 5, 7): 'today',
  };

double _calculateProgress() {
  return completedTaskCount / taskGoal;
}


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          onPressed: () {},
          icon: const Icon(Icons.arrow_back, color: Color(0xFF863668)),
        ),
        title: Text(
          'Self-Care Journey #$growthStage',
          style: TextStyle(
              color: Color(0xFF863668),
              fontWeight: FontWeight.bold,
              fontSize: 20),
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16),
            child: Icon(Icons.local_florist, color: Color(0xFF863668)),
          ),
        ],
      ),
      body: ListView(
  padding: const EdgeInsets.all(16),
  children: [
    // Welcome Card
    Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 3,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const CircleAvatar(
              backgroundColor: Color(0xFF863668),
              child: Icon(Icons.favorite, color: Colors.white),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children:[
                  Text(
                    "Welcome to Journey #$growthStage",
                    style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF863668)),
                  ),
                  SizedBox(height: 8),
                  Text(
                    "Complete one self-care task each day to advance on your journey. Each small step contributes to your overall wellbeing and helps your BloomBuddy grow!",
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    ),
    const SizedBox(height: 16),

    // BloomBuddy Card
    Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 3,
      child: ListTile(
        leading: Image.asset(
          'assets/plant_pot.png',
          width: 40,
          height: 40,
        ),
        title: const Text(
          "Your BloomBuddy",
          style:
              TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF863668)),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children:[
            SizedBox(height: 4),
            Text("Growth Stage: $growthStage", style: TextStyle(color: Colors.green)),
            Text("Total Tasks: $totalCompletedTasks"),
            Text("Next growth ${taskGoal - completedTaskCount} in tasks",
                style: TextStyle(fontStyle: FontStyle.italic)),
          ],
        ),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      ),
    ),
    const SizedBox(height: 16),

    // Calendar
    CalendarCard(statusMap: statusMap),
    const SizedBox(height: 12),

    // Legend Row
    Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: const [
        _Legend(color: Colors.green, label: "Completed"),
        _Legend(color: Colors.red, label: "Missed"),
        _Legend(color: Color(0xFF863668), label: "Today"),
      ],
    ),
    const SizedBox(height: 16),

    // Progress Card
    Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 3,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Your Progress",
                style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF863668),
                    fontSize: 16)),
            const SizedBox(height: 12),
            LinearProgressIndicator(
              value: _calculateProgress(),
              backgroundColor: Colors.grey[300],
              color: const Color(0xFF863668),
              minHeight: 8,
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
      "${((_calculateProgress()) * 100).toInt()}% Completed",
      style: const TextStyle(fontWeight: FontWeight.bold),
    ),
    Text(
      "${taskGoal - completedTaskCount} more to go", 
      style: const TextStyle(color: Color(0xFF863668)),
    ),
               
             ],
            )
          ],
        ),
      ),
    ),
    const SizedBox(height: 16),

    // Today's Task with Confetti
    Stack(
      alignment: Alignment.center,
      children: [
        Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          color: const Color(0xFF863668),
          elevation: 4,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text("Today's Task",
                    style: TextStyle(color: Colors.white, fontSize: 16)),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                      color: Colors.white24,
                      borderRadius: BorderRadius.circular(12)),
                  child: const Text("Mental Health",
                      style: TextStyle(color: Colors.white)),
                ),
                const SizedBox(height: 12),
                Text(
                  tasks[currentTaskIndex],
                  style: const TextStyle(
                      fontSize: 18,
                      color: Colors.white,
                      fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                const Text(
                  "Complete this task to advance on your self-care journey.",
                  style: TextStyle(color: Colors.white),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    ElevatedButton.icon(
                      onPressed: (){
                        markTaskComplete();
                        
                         setState(() {
                              totalCompletedTasks++; 
                              completedTaskCount++;
                              currentTaskIndex = (currentTaskIndex + 1) % tasks.length;
                              _confettiController.play();

                                if (completedTaskCount >= taskGoal) {
          showDialog(
            context: context,
            builder: (context) => AlertDialog(
              title: const Text("🎉 Congratulations!"),
              content: const Text("You’ve completed 20 tasks! Progress has been reset."),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                    setState(() {
                      growthStage++;   
                      completedTaskCount = 0;
                      statusMap.clear();
                      currentTaskIndex = 0; // Reset all task statuses
                    });
                  },
                  child: const Text("OK"),
                ),
              ],
            ),
          );
        }



                              });

                      },
                      icon: const Icon(Icons.check),
                      label: const Text("Mark as Complete"),
                      style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: const Color(0xFF863668),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30))),
                    ),
                    const SizedBox(width: 12),
                    OutlinedButton.icon(
                      onPressed: () {
                        markTaskComplete();
                        setState(() {
                          currentTaskIndex = (currentTaskIndex + 1) % tasks.length;
                        });
                      },
                      icon: const Icon(Icons.skip_next),
                      label: const Text("Skip"),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.white,
                        side: const BorderSide(color: Colors.white),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30)),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        // Confetti Widget here
      Positioned(
      top: 56,
      left: 0,
      right: 0,
      child: Align(
        alignment: Alignment.topCenter,
        child: ConfettiWidget(
          confettiController: _confettiController,
          blastDirection: pi / 2, // shoot downward from top
          emissionFrequency: 0.05,
          numberOfParticles: 20,
          maxBlastForce: 10,
          minBlastForce: 5,
          gravity: 0.2,
          shouldLoop: false,
        ),
      ),
    ),
      ],
    ),
  ],
),
    );
  }
}

class CalendarCard extends StatefulWidget {
  final Map<DateTime, String> statusMap;
  const CalendarCard({super.key, required this.statusMap});

  @override
  State<CalendarCard> createState() => _CalendarCardState();
}

class _CalendarCardState extends State<CalendarCard> {
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;
  int _viewStep = 2;

  void _onVerticalSwipe(DragEndDetails details) {
    setState(() {
      if (details.primaryVelocity != null) {
        if (details.primaryVelocity! < 0 && _viewStep > 0) {
          _viewStep--;
        } else if (details.primaryVelocity! > 0 && _viewStep < 2) {
          _viewStep++;
        }
      }
    });
  }

  CalendarFormat _getCalendarFormat() {
    switch (_viewStep) {
      case 0:
        return CalendarFormat.week;
      case 1:
        return CalendarFormat.twoWeeks;
      case 2:
      default:
        return CalendarFormat.month;
    }
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case 'completed':
        return Colors.green;
      case 'today':
        return const Color(0xFF863668);
      case 'missed':
        return Colors.red;
      default:
        return Colors.transparent;
    }
  }

  Color _getStatusBgColor(String status) {
    switch (status) {
      case 'completed':
        // ignore: deprecated_member_use
        return Colors.green.withOpacity(0.2);
      case 'today':
        // ignore: deprecated_member_use
        return const Color(0xFF863668).withOpacity(0.2);
      case 'missed':
        // ignore: deprecated_member_use
        return Colors.red.withOpacity(0.2);
      default:
        return Colors.transparent;
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onVerticalDragEnd: _onVerticalSwipe,
      child: Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        color: Colors.white,
        elevation: 4,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text("Your Calendar",
                  style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF863668),
                      fontSize: 18)),
              const SizedBox(height: 12),
              TableCalendar(
                firstDay: DateTime.utc(2020, 1, 1),
                lastDay: DateTime.utc(2030, 12, 31),
                focusedDay: _focusedDay,
                calendarFormat: _getCalendarFormat(),
                selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
                onDaySelected: (selectedDay, focusedDay) {
                  setState(() {
                    _selectedDay = selectedDay;
                    _focusedDay = focusedDay;
                  });
                },
                calendarBuilders: CalendarBuilders(
                  defaultBuilder: (context, day, _) {
                    final key = DateTime.utc(day.year, day.month, day.day);
                    final status = widget.statusMap[key];
                    return Column(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: status != null
                                ? _getStatusBgColor(status)
                                : Colors.transparent,
                            shape: BoxShape.circle,
                          ),
                          child: Text(
                            '${day.day}',
                            style: TextStyle(
                              color: status != null
                                  ? _getStatusColor(status)
                                  : Colors.black,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        if (status != null)
                          Container(
                            margin: const EdgeInsets.only(top: 2),
                            width: 6,
                            height: 6,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: _getStatusColor(status),
                            ),
                          ),
                      ],
                    );
                  },
                ),
                headerStyle: const HeaderStyle(
                  formatButtonVisible: false,
                  titleCentered: true,
                  titleTextStyle:
                      TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                ),
                daysOfWeekStyle: const DaysOfWeekStyle(
                  weekendStyle: TextStyle(color: Colors.red),
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Swipe up/down to change calendar view (Week / 2 Weeks / Month).',
                style: TextStyle(fontSize: 12, color: Colors.grey),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Legend extends StatelessWidget {
  final Color color;
  final String label;

  const _Legend({required this.color, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CircleAvatar(radius: 6, backgroundColor: color),
        const SizedBox(width: 6),
        Text(label, style: const TextStyle(fontSize: 14)),
      ],
    );
  }
}
