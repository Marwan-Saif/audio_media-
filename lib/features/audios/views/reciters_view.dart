
import 'package:flutter/material.dart';
import 'package:quran_media_player/features/audios/views/manager/featchdata/media_cubit.dart';

class RecitersView extends StatefulWidget {
  const RecitersView({super.key});

  @override
  State<RecitersView> createState() => _RecitersViewState();
}

class _RecitersViewState extends State<RecitersView> {
  initState() {
    super.initState();
    MediaCubit.get(context).fetchRecitersReaders();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Reciters View'),
      ),
      body: SizedBox(
        width: double.infinity,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text('Reciters View'),
          ],
        ),
      ),    
    );
  }
}