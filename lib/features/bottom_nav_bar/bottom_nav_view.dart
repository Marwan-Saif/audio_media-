import 'package:flutter/material.dart';
import 'package:google_nav_bar/google_nav_bar.dart';

class BottomNavView extends StatefulWidget {
  BottomNavView({super.key, this.onTabChange});

  @override
  State<BottomNavView> createState() => _BottomNavViewState();
  void Function(int)? onTabChange;
}

class _BottomNavViewState extends State<BottomNavView> {
  int _selectedIndex = 0;
  static const TextStyle optionStyle = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w600,
  );
  // static const List<Widget> _widgetOptions = <Widget>[
  //   Text('Home', style: optionStyle),
  //   Text('Likes', style: optionStyle),
  //   Text('Search', style: optionStyle),
  //   Text('Profile', style: optionStyle),
  // ];
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(blurRadius: 20, color: Colors.black.withAlpha(15)),
        ],
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15.0, vertical: 8),
          child: GNav(
            rippleColor: Colors.grey[300]!,
            hoverColor: Colors.grey[100]!,
            gap: 8,
            activeColor: Colors.black,
            iconSize: 24,
            padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            duration: Duration(milliseconds: 400),
            tabBackgroundColor: Colors.grey[100]!,
            color: Colors.black,
            tabs: [
              GButton(icon: Icons.radio, text: 'radios', textStyle: optionStyle),
              GButton(
                icon: Icons.library_music,
                text: 'reciters',
                textStyle: optionStyle,
              ),
              GButton(
                icon: Icons.video_library,
                text: 'tadabor',
                textStyle: optionStyle,
              ),
              GButton(
                icon: Icons.menu_book,
                text: 'tafsir',
                textStyle: optionStyle,
              ),
            ],
            selectedIndex: _selectedIndex,
            onTabChange: (index) {
              widget.onTabChange!(index);
              setState(() {
                _selectedIndex = index;
              });
            },
          ),
        ),
      ),
    );
  }
}
