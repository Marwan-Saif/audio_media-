part of 'media_cubit.dart';

@immutable
sealed class MediaState {}

final class MediaInitial extends MediaState {}

///** tafsir */
final class TafsirInitial extends MediaState {}

final class TafsirLoading extends MediaState {}

final class TafsirError extends MediaState {
  final String errMessage;
  TafsirError(this.errMessage);
}

final class TafsirSuccess extends MediaState {
    final TafsirModel tafsirModel;
    TafsirSuccess(this.tafsirModel);
}

///** Radio */
final class RadioInitial extends MediaState {}

final class RadioLoading extends MediaState {}

final class RadioError extends MediaState {
  final String errMessage;
  RadioError(this.errMessage);
}

final class RadioSuccess extends MediaState {
  final RadiosModel radiosModel;
  RadioSuccess(this.radiosModel);
}

///** Tadabor */
final class TadaborInitial extends MediaState {}

final class TadaborLoading extends MediaState {}

final class TadaborError extends MediaState {
  final String errMessage;
  TadaborError(this.errMessage);
}

final class TadaborSuccess extends MediaState {
  final TadaborModel tadaborModel;
  TadaborSuccess(this.tadaborModel);
}

///** Reciters Readers */
final class RecitersReadersInitial extends MediaState {}

final class RecitersReadersLoading extends MediaState {}

final class RecitersReadersError extends MediaState {
  final String errMessage;
  RecitersReadersError(this.errMessage);
}

final class RecitersReadersSuccess extends MediaState {
  final RecitersReadersModel recitersReadersModel;
  RecitersReadersSuccess(this.recitersReadersModel);
  
}
