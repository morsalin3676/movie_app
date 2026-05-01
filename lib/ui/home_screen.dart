import 'package:flutter/material.dart';
import 'package:movic_app/ui/movic/movie_home.dart';
import 'package:movic_app/ui/tv/tv_home.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  int _SelectedIndex = 0;

  Widget getView(){
    if(_SelectedIndex == 0){
      return MovieHome();
    }else{
      return TvHome();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Movie app"),
      ),
      backgroundColor: Colors.black,
      body: getView(),
      bottomNavigationBar: BottomNavigationBar(
        onTap: (index){
          setState(() {
            _SelectedIndex = index;
          });
        },
          currentIndex: _SelectedIndex,
          items: [
        BottomNavigationBarItem(icon: Icon(Icons.movie),label: "Movie"),
        BottomNavigationBarItem(icon: Icon(Icons.tv),label: "Tv"),
      ]),
    );
  }
}
