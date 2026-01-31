import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:just_audio/just_audio.dart';
import 'package:quran_media_player/core/errors/failure.dart';
import 'package:quran_media_player/core/utils/api_services.dart';
import 'package:quran_media_player/core/utils/end_points.dart';
import 'package:quran_media_player/core/utils/sound_services.dart';
import 'package:quran_media_player/features/audios/domain/audio_repo.dart';
import 'package:quran_media_player/features/audios/domain/models/radios_model.dart';
import 'package:quran_media_player/features/audios/domain/models/reciters_readers_model.dart';
import 'package:quran_media_player/features/audios/domain/models/tadabor_model.dart';
import 'package:quran_media_player/features/audios/domain/models/tafsir_model.dart';

class AudioRepoImpl extends AudioRepo {
  final SoundServices? _soundServices;
  AudioRepoImpl({SoundServices? soundServices})
    : _soundServices = soundServices ?? SoundServices();

  @override
  Stream<PlayerState> get playerState => _soundServices!.playerStateStream;

  @override
  Future<void> startAudio(String url) async =>
      await _soundServices!.loadAndPlay(url);
  @override
  Future<void> pauseAudio() async => await _soundServices!.pause();
  @override
  Future<void> stopAudio() async => await _soundServices!.stop();

  ///********** */
  @override
  Future<Either<ServerFailure, RadiosModel>> getRadioAudioUrls() async {
    try {
      Response? response = await ApiService.getData(endpoint: EndPoints.radios);
      return right(RadiosModel.fromJson(response!.data));
    } on Exception catch (e) {
      if (e is DioException) return left(ServerFailure.fromDioError(e));
      return left(ServerFailure(errMessage: e.toString()));
    }
  }

  ///*********** */
  @override
  Future<Either<ServerFailure, RecitersReadersModel>>
  getRecitersReader() async {
    try {
      Response? response = await ApiService.getData(
        endpoint: EndPoints.reciters,
      );
      return right(RecitersReadersModel.fromJson(response!.data));
    } on Exception catch (e) {
      if (e is DioException) return left(ServerFailure.fromDioError(e));
      return left(ServerFailure(errMessage: e.toString()));
    }
  }

  ///***************** */
  @override
  Future<Either<ServerFailure, TadaborModel>> getTadabor() async {
    try {
      Response? response = await ApiService.getData(
        endpoint: EndPoints.tadaborDetails,
      );
      // log('API Response: ${response!.data["tadabor"]["3"]}');
      return right(TadaborModel.fromJson(response!.data));
    } on Exception catch (e) {
      if (e is DioException) return left(ServerFailure.fromDioError(e));
      return left(ServerFailure(errMessage: e.toString()));
    }
  }

  ///*********** */
  @override
  Future<Either<ServerFailure, TafsirModel>> getTafsirUrls() async {
    try {
      Response? response = await ApiService.getData(
        endpoint: EndPoints.tafsirDetails,
      );
      // log('API Response: ${response!.data}');
      return right(TafsirModel.fromJson(response!.data));
    } on Exception catch (e) {
      if (e is DioException) return left(ServerFailure.fromDioError(e));
      return left(ServerFailure(errMessage: e.toString()));
    }
  }
}
