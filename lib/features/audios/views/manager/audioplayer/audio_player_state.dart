part of 'audio_player_cubit.dart';

@immutable

abstract class AudioState {}
class AudioInitial extends AudioState {}
class AudioLoading extends AudioState {}
class AudioPlaying extends AudioState {
  final bool isPlaying;
  final ProcessingState processingState;
  AudioPlaying({ required this.isPlaying, required this.processingState});
}
class AudioError extends AudioState { final String message; AudioError(this.message); }