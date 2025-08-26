import 'package:dartz/dartz.dart';
import 'package:feelify/data/sources/song/song_firebase_service.dart';
import 'package:feelify/domain/repository/song/song.dart';
import 'package:feelify/service_locator.dart';

class SongRepositoryImpl extends SongRepository {
  @override
  Future<Either> getNewSong() async {
    return await sl<SongFirebaseService>().getNewSong();
  }

  @override
  Future<Either> getPlayList() async {
    return await sl<SongFirebaseService>().getPlayList();
  }

  @override
  Future<Either> addOrRemoveFav(String songId) async {
    return await sl<SongFirebaseService>().addOrRemoveFav(songId);
  }

  @override
  Future<bool> isFavSong(String songId) async {
    return await sl<SongFirebaseService>().isFavSong(songId);
  }

  @override
  Future<Either> getUserFavSong() async {
    return await sl<SongFirebaseService>().getUserFavSong();
  }
}
