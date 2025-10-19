import 'package:flutter/material.dart';
import 'package:spotify_app/models/category_model.dart';
import 'package:spotify_app/models/music_model.dart';
import 'package:spotify_app/services/category_operation.dart';
import 'package:spotify_app/services/music_operation.dart';

class HomeScreen extends StatefulWidget {
  final Function player;
  const HomeScreen({super.key, required this.player});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  Widget createAppBar() {
    return AppBar(
      backgroundColor: Colors.transparent,
      title: Text(
        'Good Morning',
        style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
      ),
      actions: [
        Padding(
          padding: const EdgeInsets.only(right: 10),
          child: Icon(Icons.settings, color: Colors.white),
        ),
      ],
    );
  }

  Widget createCategory(CategoryModel category) {
    return Container(
      color: Colors.blueGrey.shade400,
      child: Row(
        children: [
          Image.network(category.imgeUrl, fit: BoxFit.cover),
          SizedBox(width: 8),
          Text(category.name, style: TextStyle(color: Colors.white)),
        ],
      ),
    );
  }

  List<Widget> createListCategories() {
    List<CategoryModel> categoryList = CategoryOperation.categoryOperation();
    List<Widget> categories = categoryList
        .map((CategoryModel category) => createCategory(category))
        .toList();
    return categories;
  }

  Widget createGridView() {
    return Container(
      height: 200,
      padding: EdgeInsets.all(10),
      child: GridView.count(
        crossAxisCount: 2,
        childAspectRatio: 5 / 2,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
        children: createListCategories(),
      ),
    );
  }

  Widget createMusicWidget(MusicModel music) {
    return Container(
      color: Colors.black,
      padding: const EdgeInsets.all(5),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          InkWell(
            onTap: (){
              widget.player(music);
            },
            child: Image.network(
              music.image,
              fit: BoxFit.cover,
              width: 200,
              height: 200,
            ),
          ),
          SizedBox(height: 4),
          Text(
            music.name,
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 4),
          Text(music.desc, style: TextStyle(color: Colors.grey)),
        ],
      ),
    );
  }

  List<Widget> createListMusic() {
    List<MusicModel> musicList = MusicOperation.getMusics();
    List<Widget> music = musicList
        .map((MusicModel music) => createMusicWidget(music))
        .toList();
    return music;
  }

  Widget createMusic(String label) {
    return Padding(
      padding: const EdgeInsets.only(left: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 20,
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(
            height: 300,
            child: ListView.builder(
              itemCount: createListMusic().length,
              scrollDirection: Axis.horizontal,
              itemBuilder: (context, index) {
                return createListMusic()[index];
              },
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.blueGrey.shade300, Colors.black],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              stops: [0.1, 0.3],
            ),
          ),
          child: Column(
            children: [
              createAppBar(),
              SizedBox(height: 5),
              createGridView(),
              createMusic('Made for you'),
              createMusic('Popular Playlist'),
            ],
          ),
        ),
      ),
    );
  }
}
