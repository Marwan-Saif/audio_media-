import 'package:flutter/material.dart';
import 'package:quran_media_player/features/audios/views/manager/featchdata/media_cubit.dart';

class RadioView extends StatefulWidget {
  const RadioView({super.key});

  @override
  State<RadioView> createState() => _RadioViewState();
}

class _RadioViewState extends State<RadioView> {
  // var cubit =MediaCubit.get(context);
  @override
  void initState() {
    super.initState();
    MediaCubit.get(context).fetchRadioAudioUrls();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Radio View')),
      body: SizedBox(
        width: double.infinity,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [Text('Radio View'),
          ],
        ),
      ),
    );
  }
}
