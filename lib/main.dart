import 'package:flutter/material.dart';
import 'package:quran_media_player/core/utils/api_services.dart';
import 'package:quran_media_player/core/utils/get_it.dart';
import 'package:quran_media_player/master_view.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  setUpServiceLocator();
  ApiService.init();
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  MyApp({super.key});
  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    // log(currentIndex.toString());
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
      home: MasterView(),
    );
  }
}
