import 'package:flutter/material.dart';
import 'package:quran_media_player/features/audios/views/radio_view.dart';
import 'package:just_audio/just_audio.dart';

class MainAudioView extends StatelessWidget {
  const MainAudioView({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text('Main Audio View'),
          // Navigate to telawa Details view
          ElevatedButton(
            onPressed: ()  {
              
              // AudioRepoImpl().getTafsirUrls().then((value) {
              //   value.fold(
              //     (failure) {
              //       // Handle failure
              //       print('Error: ${failure.errMessage}');
              //     },
              //     (tafsirUrls) {
              //       // Handle success
              //       print('Tafsir URLs: ${tafsirUrls.soar!.first.name} ');
              //     },
              //   );
              // });
              //** Radio Data */
              // AudioRepoImpl().getRadioAudioUrls().then((value) {
              //   value.fold(
              //     (failure) {
              //       // Handle failure
              //       print('Error: ${failure.errMessage}');
              //     },
              //     (radioAudioUrls) {
              //       // Handle success
              //       print('Radio Audio URLs: ${radioAudioUrls.radios!.first.name} ');
              //     },
              //   );
              // });

              //**tadaborrrr Data */
              // AudioRepoImpl().getTadabor().then((value) {
              //   value.fold(
              //     (failure) {
              //       // Handle failure
              //       print('Error: ${failure.errMessage}');
              //     },
              //     (tadaborModel) {
              //       // Handle success
              //       print('Tadabor Data: ${tadaborModel.tadaborItems.first.videoUrl} ');
              //     },
              //   );
              // });
              // Navigator.push(
              //   context,
              //   MaterialPageRoute(builder: (context) => TelawaView()),
              // );
            },
            child: Text('Go to telawa Details'),
          ),
          SizedBox(height: 20), // Navigate to radio Details view
          ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => RadioView()),
              );
            },
            child: Text('Go to radio Details'),
          ),
        ],
      ),
    );
  }
}
