import 'package:feelify/domain/entities/song/song.dart';

abstract class NewSongState {}

class NewSongLoading extends NewSongState {}

class NewSongLoaded extends NewSongState {
  final List<SongEntity> song;

  NewSongLoaded({required this.song});
}

class NewSongError extends NewSongState {}
