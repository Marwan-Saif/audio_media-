import 'package:dartz/dartz.dart';
import 'package:just_audio/just_audio.dart';
import 'package:quran_media_player/core/errors/failure.dart';
import 'package:quran_media_player/features/audios/domain/models/radios_model.dart';
import 'package:quran_media_player/features/audios/domain/models/reciters_readers_model.dart';
import 'package:quran_media_player/features/audios/domain/models/tadabor_model.dart';
import 'package:quran_media_player/features/audios/domain/models/tafsir_model.dart';

abstract class AudioRepo {
  Future<Either<ServerFailure,RadiosModel>> getRadioAudioUrls();
  Future<Either<ServerFailure,TadaborModel>> getTadabor();
  Future<Either<ServerFailure,TafsirModel>> getTafsirUrls();
  Future<Either<ServerFailure,RecitersReadersModel>> getRecitersReader();

  //*** play soynds */
  Stream<PlayerState> get playerState ;
  
  Future<void> startAudio(String url) ;
  Future<void> pauseAudio() ;
  Future<void> stopAudio();
}