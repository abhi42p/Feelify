import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dartz/dartz.dart';
import 'package:feelify/data/models/song/song.dart';
import 'package:feelify/domain/entities/song/song.dart';

abstract class SongFirebaseService {
  Future<Either> getNewSong();

  Future<Either> getPlayList();
}

class SongFirebaseImpl extends SongFirebaseService {
  @override
  Future<Either> getNewSong() async {
    try {
      List<SongEntity> song = [];
      var data = await FirebaseFirestore.instance
          .collection("Songs")
          .orderBy("releaseDate", descending: true)
          .limit(3)
          .get();

      for (var element in data.docs) {
        var songModel = SongModel.fromJson(element.data());
        song.add(songModel.toEntity());
      }
      return Right(song);
    } catch (e) {
      return const Left("An error occurred!, Please try again later");
    }
  }

  @override
  Future<Either> getPlayList() async {
    try {
      List<SongEntity> song = [];
      var data = await FirebaseFirestore.instance
          .collection("Songs")
          .orderBy("releaseDate", descending: true)
          .get();

      for (var element in data.docs) {
        var songModel = SongModel.fromJson(element.data());
        song.add(songModel.toEntity());
      }
      return Right(song);
    } catch (e) {
      return const Left("An error occurred!, Please try again later");
    }
  }
}
