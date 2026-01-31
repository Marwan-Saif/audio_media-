
import 'package:flutter/material.dart';
import 'package:quran_media_player/features/audios/views/manager/featchdata/media_cubit.dart';

class TafsirView extends StatefulWidget {
  const TafsirView({super.key});

  @override
  State<TafsirView> createState() => _TafsirViewState();
}

class _TafsirViewState extends State<TafsirView> {
  initState() {
    super.initState();
    MediaCubit.get(context).fetchTafsirUrls();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Tafsir View'),
      ),
      body: SizedBox(
        width: double.infinity,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text('Tafsir View'),
          ],
        ),
      ),    
    );
  }
}