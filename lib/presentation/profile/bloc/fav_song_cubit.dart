import 'package:feelify/domain/entities/song/song.dart';
import 'package:feelify/domain/usecases/song/get_fav_song.dart';
import 'package:feelify/presentation/profile/bloc/fav_song_state.dart';
import 'package:feelify/service_locator.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class FavSongCubit extends Cubit<FavSongState> {
  FavSongCubit() : super(FavSongLoading());

  List<SongEntity> favSong = [];

  Future<void> getFavSong() async {
    var result = await sl<GetFavSongUseCase>().call();

    result.fold(
      (l) {
        emit(FavSongError());
      },
      (r) {
        favSong = r;
        emit(FavSongLoaded(favSong: favSong));
      },
    );
  }

  void removeSong(int index) {
    favSong.removeAt(index);
    emit(FavSongLoaded(favSong: favSong));
  }
}
