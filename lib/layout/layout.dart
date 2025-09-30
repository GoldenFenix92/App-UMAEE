import 'package:app_umaee/screens/class_page.dart';
import 'package:app_umaee/screens/news.dart';
import 'package:flutter/material.dart';

class LayoutHome extends StatefulWidget {
  const LayoutHome({Key? key}) : super(key: key);

  @override
  State<LayoutHome> createState() => _LayoutHomeState();
}

class _LayoutHomeState extends State<LayoutHome> {
  int selectIndex = 0;

  final List<Widget> screen = [const ClassPage(), const NewsPage()];

  @override
  Widget build(BuildContext context) {
    void onItemTapped(int index) {
      setState(() {
        selectIndex = index;
      });
    }

    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 80.0,
        centerTitle: true,
        title: const Image(
            image: AssetImage('assets/logo_umaee.png'),
            width: 160,
            alignment: Alignment.topRight),
        backgroundColor: const Color.fromRGBO(26, 30, 57, 1),
      ),
      body: screen.elementAt(selectIndex),
      bottomNavigationBar: BottomNavigationBar(
        items: const [
          BottomNavigationBarItem(
              icon: Icon(Icons.photo_album), label: 'Material'),
          BottomNavigationBarItem(
              icon: Icon(Icons.newspaper), label: 'Noticias'),
        ],
        currentIndex: selectIndex,
        onTap: onItemTapped,
      ),
    );
  }
}
