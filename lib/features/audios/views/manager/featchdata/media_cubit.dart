import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:meta/meta.dart';
import 'package:quran_media_player/features/audios/domain/audio_repo.dart';
import 'package:quran_media_player/features/audios/domain/models/radios_model.dart';
import 'package:quran_media_player/features/audios/domain/models/reciters_readers_model.dart';
import 'package:quran_media_player/features/audios/domain/models/tadabor_model.dart';
import 'package:quran_media_player/features/audios/domain/models/tafsir_model.dart';

part 'media_state.dart';

class MediaCubit extends Cubit<MediaState> {
  MediaCubit(this._audioRepoImpl) : super(MediaInitial());
  static MediaCubit get(context) => BlocProvider.of(context);

  final AudioRepo _audioRepoImpl;
  //** tafsir  */
  Future<void> fetchTafsirUrls() async {
    emit(TafsirLoading());
    final result = await _audioRepoImpl.getTafsirUrls();
    result.fold(
      (failure) {
        emit(TafsirError(failure.errMessage));
        log('Error fetching Tafsir URLs: ${failure.errMessage}');
      },
      (tafsirUrls) {
        emit(TafsirSuccess(tafsirUrls));
        log('Fetched Tafsir URLs: ${tafsirUrls.soar!.length} items');
      },
    );
  }

  //** Radio  */
  Future<void> fetchRadioAudioUrls() async {
    log('Fetching Radio Audio URLs...');
    emit(RadioLoading());
    final result = await _audioRepoImpl.getRadioAudioUrls();
    result.fold(
      (failure) {
        log('Error fetching Radio Audio URLs: ${failure.errMessage}');
        emit(RadioError(failure.errMessage));
      },
      (radioAudioUrls) {
        emit(RadioSuccess(radioAudioUrls));
        log('Fetched Radio Audio URLs: ${radioAudioUrls.radios!.length} items');
      },
    );
  }

  //** Tadabor  */
  Future<void> fetchTadabor() async {
    emit(TadaborLoading());
    final result = await _audioRepoImpl.getTadabor();
    result.fold(
      (failure) {
        emit(TadaborError(failure.errMessage));
        log('Error fetching Tadabor Data: ${failure.errMessage}');
      },
      (tadaborModel) {
        emit(TadaborSuccess(tadaborModel));
        log('Fetched Tadabor Data: ${tadaborModel.tadaborItems.length} items');
      },
    );
  }

  //** Reciters Readers  */
  Future<void> fetchRecitersReaders() async {
    emit(RecitersReadersLoading());
    final result = await _audioRepoImpl.getRecitersReader();
    result.fold(
      (failure) {
        emit(RecitersReadersError(failure.errMessage));
        log('Error fetching Reciters Readers: ${failure.errMessage}');
      },
      (recitersReadersModel) {
        emit(RecitersReadersSuccess(recitersReadersModel));
        log(
          'Fetched Reciters Readers: ${recitersReadersModel.reciters!.length} items',
        );
      },
    );
  }
}
