import 'package:flutter/material.dart';
import 'package:flutter_navigation_routing/pages/course.dart';
import 'package:flutter_navigation_routing/pages/course_detail.dart';
import 'package:flutter_navigation_routing/pages/resgister.dart';
import 'package:flutter_navigation_routing/pages/wishlist.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  var current = 0;
  var listPage = [HomePage(), Course(), Wishlist(), Resgister()];
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      routes: {'/course_detail': (context) => const CourseDetail()},
      home: Scaffold(
        body: SafeArea(child: listPage[current]),

        bottomNavigationBar: BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          backgroundColor: Colors.white,
          selectedItemColor: Colors.deepPurpleAccent,
          unselectedItemColor: Colors.grey,
          iconSize: 35,
          onTap: (value) => setState(() {
            current = value;
          }),
          items: [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
            BottomNavigationBarItem(
              icon: Icon(Icons.note_alt_rounded),
              label: 'Courses',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.heart_broken),
              label: 'Wishlist',
            ),
            BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Account'),
          ],
          currentIndex: current,
        ),
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          flex: 2,
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(20),
                bottomRight: Radius.circular(20),
              ),
              color: Colors.deepPurpleAccent,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.all(10),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Icon(Icons.add_to_photos, size: 35, color: Colors.white),
                      Icon(Icons.notifications, size: 30, color: Colors.white),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(10),
                  child: Text(
                    'Hi Programmer',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 25,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                Container(
                  margin: EdgeInsets.symmetric(horizontal: 30),
                  padding: EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: Colors.white,
                  ),
                  width: 350,
                  height: 55,
                  child: Row(
                    children: [
                      Icon(Icons.search),
                      SizedBox(width: 15),
                      Text('Search here...'),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        Expanded(
          flex: 7,
          child: CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: Column(
                  children: [
                    Container(
                      padding: EdgeInsets.all(10),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              buildCard(
                                Colors.yellow,
                                Icons.category,
                                "Category",
                              ),
                              buildCard(
                                Colors.greenAccent,
                                Icons.class_,
                                "Classes",
                              ),
                              buildCard(
                                Colors.lightBlue,
                                Icons.note_alt_rounded,
                                "Free Course",
                              ),
                            ],
                          ),
                          SizedBox(height: 20),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              buildCard(
                                Colors.redAccent,
                                Icons.store,
                                "BookStore",
                              ),
                              buildCard(
                                Colors.deepPurpleAccent,
                                Icons.live_tv,
                                "Live Course",
                              ),
                              buildCard(
                                Colors.lightGreenAccent,
                                Icons.leaderboard,
                                "LeaderBoard",
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    Container(
                      child: Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'Courses',
                                  style: TextStyle(
                                    fontSize: 23,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Text(
                                  'See All',
                                  style: TextStyle(
                                    color: Colors.deepPurple,
                                    fontSize: 17,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Column(
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceEvenly,
                                children: [
                                  buildCardCourse(
                                    context,
                                    'Flutter',
                                    'https://img.icons8.com/?size=512&id=7I3BjCqe9rjG&format=png',
                                    55,
                                  ),
                                  buildCardCourse(
                                    context,
                                    'React Native',
                                    'https://upload.wikimedia.org/wikipedia/commons/thumb/a/a7/React-icon.svg/640px-React-icon.svg.png',
                                    93,
                                  ),
                                ],
                              ),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceEvenly,
                                children: [
                                  buildCardCourse(
                                    context,
                                    'Python',
                                    'https://img.icons8.com/color/512/python.png',
                                    44,
                                  ),
                                  buildCardCourse(
                                    context,
                                    'C++',
                                    'https://upload.wikimedia.org/wikipedia/commons/thumb/1/18/ISO_C%2B%2B_Logo.svg/1822px-ISO_C%2B%2B_Logo.svg.png',
                                    122,
                                  ),
                                ],
                              ),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceEvenly,
                                children: [
                                  buildCardCourse(
                                    context,
                                    'HTML/CSS',
                                    'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQI9svNsQoWhMa_MQcQsaV9l6iaBljKqtk4sg&s',
                                    55,
                                  ),
                                  buildCardCourse(
                                    context,
                                    'Javascript',
                                    'https://img.icons8.com/fluent/512/javascript.png',
                                    55,
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

Widget buildCardCourse(
  BuildContext context,
  String name,
  String imgUrl,
  int soLuong,
) {
  return SizedBox(
    width: 200,
    height: 230,
    child: InkWell(
      onTap: () => Navigator.pushNamed(
        context,
        "/course_detail",
        arguments: {"name": name, "imgurl": imgUrl},
      ),
      child: Card(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Image.network(imgUrl, height: 120, width: 120),
            Text(
              name,
              style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
            ),
            Text('${soLuong} Videos'),
          ],
        ),
      ),
    ),
  );
}

Widget buildCard(Color bgColor, IconData ico, String name) {
  return Column(
    children: [
      Container(
        width: 60,
        height: 60,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(30),
          color: bgColor,
        ),
        child: Icon(ico, size: 30, color: Colors.white),
      ),
      SizedBox(height: 8),
      Text(name, style: TextStyle(fontSize: 16)),
    ],
  );
}
