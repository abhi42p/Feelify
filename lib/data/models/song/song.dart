import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:feelify/domain/entities/song/song.dart';

class SongModel {
  String? title;
  String? artist;
  num? duration;
  Timestamp? releaseDate;
  bool? isFav;
  String? songId;
  String? cid;
  String? sid;

  SongModel({
    required this.title,
    required this.artist,
    required this.duration,
    required this.releaseDate,
    required this.isFav,
    required this.songId,
    required this.cid,
    required this.sid,
  });

  SongModel.fromJson(Map<String, dynamic> data) {
    title = data['title'];
    artist = data['artist'];
    duration = data['duration'];
    releaseDate = data['releaseDate'];
    cid = data['cid'];
    sid = data['sid'];
  }
}

extension SongModelX on SongModel {
  SongEntity toEntity() {
    return SongEntity(
      title: title!,
      artist: artist!,
      duration: duration!,
      releaseDate: releaseDate!,
      isFav: isFav!,
      songId: songId!,
      cid: cid!,
      sid: sid!,
    );
  }
}
