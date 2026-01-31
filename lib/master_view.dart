import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quran_media_player/features/audios/data/audio_repo_impl.dart';
import 'package:quran_media_player/features/audios/views/audio_samble.dart';
import 'package:quran_media_player/features/audios/views/main_audio_view.dart';
import 'package:quran_media_player/features/audios/views/manager/featchdata/media_cubit.dart';
import 'package:quran_media_player/features/audios/views/radio_view.dart';
import 'package:quran_media_player/features/audios/views/reciters_view.dart';
import 'package:quran_media_player/features/audios/views/tafsir_view.dart';
import 'package:quran_media_player/features/audios/views/tadabor_view.dart';
import 'package:quran_media_player/features/audios/views/test_screen.dart';
import 'package:quran_media_player/features/bottom_nav_bar/bottom_nav_view.dart';

class MasterView extends StatefulWidget {
  const MasterView({super.key});

  @override
  State<MasterView> createState() => _BottomNavViewState();
}

class _BottomNavViewState extends State<MasterView> {
  int currentIndex = 0;
  List<Widget> pages = [
    RadioView(),
    RecitersView(),
    TestAudioScreen(),
    // TafsirView(),
    // TelawaView(),
    //  MainAudioView(),
    AudioPlayerScreen(),
  ];
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => MediaCubit(AudioRepoImpl()),
      child: Scaffold(
        body: IndexedStack(index: currentIndex, children: pages),
        bottomNavigationBar: BottomNavView(
          onTabChange: (index) {
            setState(() {
              currentIndex = index;
              log('Current Index: $currentIndex');
            });
          },
        ),
      ),
    );
  }
}
