import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:just_audio/just_audio.dart';
import 'package:meta/meta.dart';
import 'package:quran_media_player/features/audios/domain/audio_repo.dart';

part 'audio_player_state.dart';

class AudioPlayerCubit extends Cubit<AudioState> {
  final AudioRepo _audioRepo;
  // StreamSubscription? _playerSub;

  AudioPlayerCubit(this._audioRepo) : super(AudioInitial()) {
     _audioRepo.playerState.listen((state) {
      emit(AudioPlaying(
        isPlaying: state.playing,
        processingState: state.processingState,
      ));
    });
  }

  Future<void> play(String url) async => await _audioRepo.startAudio(url);
  void pause() => _audioRepo.pauseAudio();

  @override
  Future<void> close() {
    return super.close();
  }
}
