import 'package:feelify/domain/usecases/song/get_new_song.dart';
import 'package:feelify/presentation/home/bloc/new_song_state.dart';
import 'package:feelify/service_locator.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class NewSongCubit extends Cubit<NewSongState> {
  NewSongCubit(): super(NewSongLoading());

  Future<void> getNewSong() async {
    var returnedSong = await sl<GetNewSongUseCase>().call();
    returnedSong.fold(
      (l) {
        emit(NewSongError());
      },
      (data) {
        emit(NewSongLoaded(song: data));
      },
    );
  }
}
