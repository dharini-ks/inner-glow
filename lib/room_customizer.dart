import 'package:flutter/material.dart';
import 'dart:developer' as developer;

void main() => runApp(const RoomCustomizerApp());

class RoomCustomizerApp extends StatelessWidget {
  const RoomCustomizerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: RoomCustomizer(),
    );
  }
}

class RoomCustomizer extends StatefulWidget {
  const RoomCustomizer({super.key});

  @override
  State<RoomCustomizer> createState() => _RoomCustomizerState();
}

class _RoomCustomizerState extends State<RoomCustomizer> {
  List<Map<String, dynamic>> droppedItemsData = [];
  final List<Map<String, String>> furnitureItems = [
    {"name": "TV", "image": "assets/tv.png"},
    {"name": "Table", "image": "assets/table.png"},
    {"name": "Bed", "image": "assets/bed.png"},
  ];

  final int gridSize = 80;

  void _showResetConfirmation() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFFFDEFFF),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text(
          "Reset Room",
          style: TextStyle(color: Color(0xFF91227F), fontWeight: FontWeight.bold),
        ),
        content: const Text(
          "Are you sure you want to clear all items from your room?",
          style: TextStyle(color: Colors.black87),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF91227F),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
            ),
            onPressed: () {
              setState(() {
                droppedItemsData.clear();
              });
              Navigator.pop(context);
            },
            child: const Text("Reset"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFDEFFF),
      appBar: AppBar(
        backgroundColor: const Color(0xFFFDEFFF),
        elevation: 0,
        leading: IconButton(
          onPressed: () {},
          icon: const Icon(Icons.arrow_back, color: Colors.black),
        ),
        title: const Text(
          'Your Safe Haven',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            onPressed: () {
              developer.log("Saved layout:");
              for (var item in droppedItemsData) {
                developer.log(
                    "${item['item']['name']} at (${item['x']}, ${item['y']})");
              }
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Room layout saved!")),
              );
            },
            icon: const Icon(Icons.save, color: Colors.black),
          ),
          IconButton(
            onPressed: _showResetConfirmation,
            icon: const Icon(Icons.refresh, color: Colors.black),
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: DragTarget<int>(
              onAcceptWithDetails: (details) {
                final int index = details.data;
                final localOffset = details.offset;
                final RenderBox renderBox =
                    context.findRenderObject() as RenderBox;
                final dropPos = renderBox.globalToLocal(localOffset);

                setState(() {
                  droppedItemsData[index]['x'] =
                      (dropPos.dx ~/ gridSize) * gridSize.toDouble();
                  droppedItemsData[index]['y'] =
                      (dropPos.dy ~/ gridSize) * gridSize.toDouble();
                });
              },
              builder: (context, candidateData, rejectedData) => Container(
                margin: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Stack(
                  children: [
                    if (droppedItemsData.isEmpty)
                      const Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.arrow_downward,
                                color: Color.fromARGB(255, 136, 19, 77)),
                            SizedBox(height: 8),
                            Text(
                              "Drag items here to customize your room",
                              style: TextStyle(
                                  color: Color.fromARGB(255, 136, 19, 77),
                                  fontSize: 16),
                            ),
                          ],
                        ),
                      ),
                    ...droppedItemsData.asMap().entries.map((entry) {
                      final index = entry.key;
                      final data = entry.value;

                      return Positioned(
                        left: data['x'],
                        top: data['y'],
                        child: Draggable<int>(
                          data: index,
                          feedback: Transform.rotate(
                            angle: data['rotation'],
                            child: Image.asset(
                              data['item']['image'],
                              width: data['scale'] * 60,
                              height: data['scale'] * 60,
                            ),
                          ),
                          childWhenDragging: Opacity(
                            opacity: 0.5,
                            child: Image.asset(
                              data['item']['image'],
                              width: data['scale'] * 60,
                              height: data['scale'] * 60,
                            ),
                          ),
                          child: GestureDetector(
                            onScaleUpdate: (details) {
                              setState(() {
                                data['scale'] *= details.scale;
                                data['rotation'] += details.rotation;
                              });
                            },
                            onLongPress: () {
                              setState(() {
                                droppedItemsData.removeAt(index);
                              });
                            },
                            child: Transform.rotate(
                              angle: data['rotation'],
                              child: Image.asset(
                                data['item']['image'],
                                width: data['scale'] * 60,
                                height: data['scale'] * 60,
                              ),
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () async {
          final item = await showDialog<Map<String, String>>(
            context: context,
            builder: (context) {
              return SimpleDialog(
                title: const Text('Add Furniture'),
                children: furnitureItems.map((item) {
                  return SimpleDialogOption(
                    onPressed: () => Navigator.pop(context, item),
                    child: Row(
                      children: [
                        Image.asset(item['image']!, width: 40, height: 40),
                        const SizedBox(width: 10),
                        Text(item['name']!),
                      ],
                    ),
                  );
                }).toList(),
              );
            },
          );

          if (item != null) {
            setState(() {
              droppedItemsData.add({
                'item': item,
                'x': 0.0,
                'y': 0.0,
                'scale': 1.0,
                'rotation': 0.0,
              });
            });
          }
        },
        label: const Text("Add Furniture"),
        icon: const Icon(Icons.add),
        backgroundColor: const Color.fromARGB(255, 179, 78, 133),
      ),
    );
  }
}
