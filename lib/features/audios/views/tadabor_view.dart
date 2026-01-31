import 'package:flutter/material.dart';
import 'package:quran_media_player/features/audios/views/manager/featchdata/media_cubit.dart';

class TelawaView extends StatefulWidget {
  const TelawaView({super.key});

  @override
  State<TelawaView> createState() => _TelawaViewState();
}

class _TelawaViewState extends State<TelawaView> {
  initState() {
    super.initState();
    MediaCubit.get(context).fetchTadabor();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Telawa View'),
      ),
      body: SizedBox(
        width: double.infinity,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text('Telawa View'),
          ],
        ),
      ),    
    );
  }
}