import 'package:flutter/material.dart';

class CourseDetail extends StatelessWidget {
  const CourseDetail({super.key});

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)?.settings.arguments;

    final map = (args is Map)
        ? Map<String, dynamic>.from(args)
        : <String, dynamic>{};
    final name = map['name'] as String? ?? 'Unknown';
    final imgUrl = map['imgurl'] as String? ?? '';

    return Scaffold(
      appBar: AppBar(
        title: Text(name, style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.notifications, color: Colors.deepPurple, size: 30),
          ),
        ],
      ),
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Column(
              children: [
                SizedBox(
                  height: 230,
                  width: 400,
                  child: Card(
                    child: Center(
                      child: Stack(
                        children: [
                          Image.network(imgUrl),
                          Positioned(
                            left: 80,
                            top: 80,
                            child: Container(
                              width: 60,
                              height: 60,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(30),
                                color: Colors.white,
                              ),
                              child: Icon(
                                Icons.play_arrow,
                                color: Colors.deepPurple,
                                size: 50,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
