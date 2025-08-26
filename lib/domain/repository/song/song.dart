import 'package:dartz/dartz.dart';

abstract class SongRepository {
  Future<Either> getNewSong();

  Future<Either> getPlayList();

  Future<Either> addOrRemoveFav(String songId);

  Future<bool> isFavSong(String songId);

  Future<Either> getUserFavSong();
}
