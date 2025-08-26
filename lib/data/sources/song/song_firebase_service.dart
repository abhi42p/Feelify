import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dartz/dartz.dart';
import 'package:feelify/data/models/song/song.dart';
import 'package:feelify/domain/entities/song/song.dart';
import 'package:feelify/domain/usecases/song/is_fav_song.dart';
import 'package:feelify/service_locator.dart';
import 'package:firebase_auth/firebase_auth.dart';

abstract class SongFirebaseService {
  Future<Either> getNewSong();

  Future<Either> getPlayList();

  Future<Either> addOrRemoveFav(String songId);

  Future<bool> isFavSong(String songId);

  Future<Either> getUserFavSong();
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
        bool isFav = await sl<IsFavSongUseCase>().call(
          params: element.reference.id,
        );
        songModel.isFav = isFav;
        songModel.songId = element.reference.id;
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
        bool isFav = await sl<IsFavSongUseCase>().call(
          params: element.reference.id,
        );
        songModel.isFav = isFav;
        songModel.songId = element.reference.id;
        song.add(songModel.toEntity());
      }
      return Right(song);
    } catch (e) {
      return const Left("An error occurred!, Please try again later");
    }
  }

  @override
  Future<Either> addOrRemoveFav(String songId) async {
    try {
      final FirebaseAuth firebaseAuth = FirebaseAuth.instance;
      final FirebaseFirestore firebaseFirestore = FirebaseFirestore.instance;

      late bool isFav;

      var user = await firebaseAuth.currentUser;
      String uId = user!.uid;

      QuerySnapshot fav = await firebaseFirestore
          .collection("Users")
          .doc(uId)
          .collection("Favourites")
          .where('songId', isEqualTo: songId)
          .get();

      if (fav.docs.isNotEmpty) {
        await fav.docs.first.reference.delete();
        isFav = false;
      } else {
        await firebaseFirestore
            .collection('Users')
            .doc(uId)
            .collection('Favourites')
            .add({'songId': songId, 'createdAt': DateTime.now()});
        isFav = true;
      }
      return Right(isFav);
    } catch (e) {
      return Left("An error occurred!, Please try again later");
    }
  }

  @override
  Future<bool> isFavSong(String songId) async {
    try {
      final FirebaseAuth firebaseAuth = FirebaseAuth.instance;
      final FirebaseFirestore firebaseFirestore = FirebaseFirestore.instance;

      var user = await firebaseAuth.currentUser;
      String uId = user!.uid;

      QuerySnapshot fav = await firebaseFirestore
          .collection("Users")
          .doc(uId)
          .collection("Favourites")
          .where('songId', isEqualTo: songId)
          .get();

      if (fav.docs.isNotEmpty) {
        return true;
      } else {
        return false;
      }
    } catch (e) {
      return false;
    }
  }

  @override
  Future<Either> getUserFavSong() async {
    try {
      final FirebaseAuth firebaseAuth = FirebaseAuth.instance;
      final FirebaseFirestore firebaseFirestore = FirebaseFirestore.instance;

      var user = await firebaseAuth.currentUser;
      List<SongEntity> favSong = [];
      String uId = user!.uid;

      QuerySnapshot favSnapshot = await firebaseFirestore
          .collection('Users')
          .doc(uId)
          .collection('Favourites')
          .get();
      for (var element in favSnapshot.docs) {
        String songId = element['songId'];
        var song = await firebaseFirestore
            .collection('Songs')
            .doc(songId)
            .get();
        SongModel songModel = SongModel.fromJson(song.data()!);
        songModel.isFav = true;
        songModel.songId = songId;
        favSong.add(songModel.toEntity());
      }
      return Right(favSong);
    } catch (e) {
      return const Left("An error occurred!, Please try again later");
    }
  }
}
