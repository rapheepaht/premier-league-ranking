import 'package:flutter/material.dart';

class CustomDragHandleExample extends StatefulWidget {
  const CustomDragHandleExample({super.key});

  @override
  State<CustomDragHandleExample> createState() => _CustomDragHandleExampleState();
}

class _CustomDragHandleExampleState extends State<CustomDragHandleExample> {
  final List<Map<String, dynamic>> _items = [
    {
      'id': '1',
      'title': 'Chelsea',
      'color': Colors.blue,
      'image': 'lib/img/download.png',
    },
    {
      'id': '2',
      'title': 'Wolverhampton ',
      'color': Colors.green,
      'image': 'lib/img/1.png',
    },
    {
      'id': '3',
      'title': 'Man City',
      'color': Colors.orange,
      'image': 'lib/img/3.png',
    },
    {
      'id': '4',
      'title': 'Man U',
      'color': Colors.purple,
      'image': 'lib/img/gag.png',
    },
     {
      'id': '5',
      'title': 'Liverpool',
      'color': const Color.fromARGB(255, 0, 0, 0),
      'image': 'lib/img/lnw.png',
    },
     {
      'id': '6',
      'title': 'ที่2',
      'color': const Color.fromARGB(255, 255, 0, 0),
      'image': 'lib/img/Arsenal_FC.png',
    },
  ];

  void _onReorder(int oldIndex, int newIndex) {
    setState(() {
      if (newIndex > oldIndex) newIndex -= 1;
      final item = _items.removeAt(oldIndex);
      _items.insert(newIndex, item);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Premier league ranking')),
      body: ReorderableListView.builder(
        padding: const EdgeInsets.all(16),
        
        // ปิด default drag handles
        buildDefaultDragHandles: false,
        
        itemCount: _items.length,
        onReorder: _onReorder,
        
        itemBuilder: (context, index) {
          final item = _items[index];
          return Dismissible(
            key: ValueKey(item['id']),
            direction: DismissDirection.endToStart,
            background: Container(
              alignment: Alignment.centerRight,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              decoration: BoxDecoration(
                color: Colors.red.shade400,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(Icons.delete, color: Colors.white),
            ),
            onDismissed: (direction) {
              final removedItem = item;
              final removedIndex = index;
              setState(() {
                _items.removeAt(removedIndex);
              });

              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('ลบ "${removedItem['title']}" แล้ว'),
                  action: SnackBarAction(
                    label: 'Undo',
                    onPressed: () {
                      setState(() {
                        _items.insert(removedIndex, removedItem);
                      });
                    },
                  ),
                ),
              );
            },
            child: Card(
              margin: const EdgeInsets.only(bottom: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: (item['color'] as Color).withOpacity(0.3),
                    width: 2,
                  ),
                ),
                child: Row(
                  children: [
                    // Custom Drag Handle ด้านซ้าย
                    ReorderableDragStartListener(
                      index: index,
                      child: Container(
                        width: 48,
                        height: 64,
                        decoration: BoxDecoration(
                          color: (item['color'] as Color).withOpacity(0.1),
                          borderRadius: const BorderRadius.only(
                            topLeft: Radius.circular(10),
                            bottomLeft: Radius.circular(10),
                          ),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              '${index + 1}',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                                color: item['color'],
                              ),
                            ),
                            const SizedBox(height: 6),
                            Icon(
                              Icons.drag_indicator,
                              color: (item['color'] as Color).withOpacity(0.9),
                              size: 18,
                            ),
                          ],
                        ),
                      ),
                    ),

                    // Content
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              item['title'],
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                            Text(
                              'ลากที่แถบด้านซ้ายเพื่อจัดลำดับ',
                              style: TextStyle(
                                color: Colors.grey.shade600,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    Padding(
                      padding: const EdgeInsets.only(right: 8.0),
                      child: _buildAvatar(item, index),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildAvatar(Map<String, dynamic> item, int index) {
    final image = item['image'] as String?;
    if (image != null && image.isNotEmpty) {
      // Use AssetImage for local assets (paths listed in pubspec.yaml)
      final provider = image.startsWith('http')
          ? NetworkImage(image)
          : AssetImage(image) as ImageProvider;

      return CircleAvatar(
        backgroundImage: provider,
        radius: 22,
        backgroundColor: Colors.transparent,
      );
    }

    return CircleAvatar(
      child: Text('${index + 1}'),
    );
  }
}