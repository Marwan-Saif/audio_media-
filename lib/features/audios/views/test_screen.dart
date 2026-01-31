import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:just_audio/just_audio.dart';
import 'package:quran_media_player/features/audios/data/audio_repo_impl.dart';
import 'package:quran_media_player/features/audios/views/manager/audioplayer/audio_player_cubit.dart';

class TestAudioScreen extends StatelessWidget {
  const TestAudioScreen({super.key});

  final String testUrl = 'https://server17.mp3quran.net/tafseer/tabri/001.mp3';

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AudioPlayerCubit(AudioRepoImpl()),
      child: Scaffold(
        appBar: AppBar(title: const Text('اختبار مشغل الصوت')),
        body: Center(
          child: BlocConsumer<AudioPlayerCubit, AudioState>(
            listener: (context, state) {
              if (state is AudioError) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(state.message),
                    backgroundColor: Colors.red,
                  ),
                );
              }
            },
            builder: (context, state) {
              // منطق تحديد شكل الزرار والحالة
              return Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.music_note, size: 100, color: Colors.blue),
                  const SizedBox(height: 30),

                  _buildPlayerControls(context, state),

                  const SizedBox(height: 20),
                  _buildStatusText(state),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildPlayerControls(BuildContext context, AudioState state) {
    // 1. حالة التحميل
    if (state is AudioLoading) {
      return const CircularProgressIndicator();
    }

    // 2. حالة التشغيل أو التوقف المؤقت
    bool isPlaying = false;
    if (state is AudioPlaying) {
      isPlaying = state.isPlaying;
    }

    return IconButton(
      iconSize: 80,
      icon: Icon(
        isPlaying ? Icons.pause_circle_filled : Icons.play_circle_filled,
        color: Colors.blue,
      ),
      onPressed: () {
        if (isPlaying) {
          context.read<AudioPlayerCubit>().pause();
        } else {
          // بنبعت لينك الاختبار للكيوبيت
          context.read<AudioPlayerCubit>().play(testUrl);
        }
      },
    );
  }

  Widget _buildStatusText(AudioState state) {
    String text = "جاهز للتشغيل";
    if (state is AudioPlaying) {
      if (state.processingState == ProcessingState.buffering)
        text = "جاري التخزين المؤقت...";
      else if (state.isPlaying)
        text = "شغال الآن...";
      else
        text = "متوقف مؤقتاً";
    }
    return Text(
      text,
      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
    );
  }
}
