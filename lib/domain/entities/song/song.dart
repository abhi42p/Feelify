import 'package:cloud_firestore/cloud_firestore.dart';

class SongEntity {
  final String title;
  final String artist;
  final num duration;
  final Timestamp releaseDate;
  final bool isFav;
  final String? songId;
  final String? cid;
  final String? sid;

  SongEntity({
    required this.title,
    required this.artist,
    required this.duration,
    required this.releaseDate,
    required this.isFav,
    required this.songId,
    required this.cid,
    required this.sid,
  });
}
