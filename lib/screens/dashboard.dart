import 'package:flutter/material.dart';
import 'package:spotify_app/models/music_model.dart';
import 'package:spotify_app/screens/home_screen.dart';
import 'package:spotify_app/screens/library_screen.dart';
import 'package:spotify_app/screens/search_screen.dart';

class Dashboard extends StatefulWidget {
  const Dashboard({super.key});

  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {
  List<Widget> tabs = [];
  int currentTabIndex = 0;
  MusicModel? music;

  Widget miniPlayer(MusicModel? music) {
    this.music = music;
    setState(() {});
    final deviceSize = MediaQuery.of(context).size;
    if (music == null) {
      return SizedBox();
    }

    return AnimatedContainer(
      duration: Duration(milliseconds: 500),
      color: Colors.blueGrey,
      width: deviceSize.width,
      height: 50,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Image.network(music.image, fit: BoxFit.cover),
          Text(music.name, style: TextStyle(color: Colors.white, fontSize: 20)),
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.play_arrow, color: Colors.white),
          ),
        ],
      ),
    );
  }

  @override
  void initState() {
    super.initState();
    tabs = [HomeScreen(player: miniPlayer), SearchScreen(), LibraryScreen()];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: tabs[currentTabIndex],
      // extendBody: true,
      // resizeToAvoidBottomInset: true,
      bottomNavigationBar: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          miniPlayer(music),
          BottomNavigationBar(
            backgroundColor: Colors.black45,
            unselectedItemColor: Colors.grey,
            unselectedLabelStyle: TextStyle(color: Colors.grey),
            selectedItemColor: Colors.white,
            selectedLabelStyle: TextStyle(color: Colors.white),
            currentIndex: currentTabIndex,
            onTap: (value) {
              currentTabIndex = value;
              setState(() {});
            },
            items: [
              BottomNavigationBarItem(
                icon: Icon(Icons.home, color: Colors.white),
                label: 'Home',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.search, color: Colors.white),
                label: 'Search',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.library_add_outlined, color: Colors.white),
                label: 'Your Libary',
              ),
            ],
          ),
        ],
      ),
    );
  }
}
