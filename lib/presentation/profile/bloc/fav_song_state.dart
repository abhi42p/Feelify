import 'package:feelify/domain/entities/song/song.dart';

abstract class FavSongState {}

class FavSongLoading extends FavSongState {}

class FavSongLoaded extends FavSongState {
  final List<SongEntity> favSong;

  FavSongLoaded({required this.favSong});
}

class FavSongError extends FavSongState {}
