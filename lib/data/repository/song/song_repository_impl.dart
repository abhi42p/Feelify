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
}
