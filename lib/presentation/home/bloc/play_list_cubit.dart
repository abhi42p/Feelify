import 'package:feelify/domain/usecases/song/get_play_list.dart';
import 'package:feelify/presentation/home/bloc/play_list_state.dart';
import 'package:feelify/service_locator.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class PlayListCubit extends Cubit<PlayListState> {
  PlayListCubit() : super(PlayListLoading());

  Future<void> getPlayList() async {
    var returnedSong = await sl<GetPlayListUseCase>().call();
    returnedSong.fold(
      (l) {
        emit(PlayListError());
      },
      (data) {
        emit(PlayListLoaded(song: data));
      },
    );
  }
}
