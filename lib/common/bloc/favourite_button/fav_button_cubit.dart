import 'package:feelify/common/bloc/favourite_button/fav_button_state.dart';
import 'package:feelify/domain/usecases/song/add_or_remove_fav_song.dart';
import 'package:feelify/service_locator.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class FavButtonCubit extends Cubit<FavButtonState> {
  FavButtonCubit() : super(FavButtonIntial());

  void favButtonUpdated(String songId) async {
    var result = await sl<AddOrRemoveFavSongUseCase>().call(params: songId);
    result.fold((l) {}, (isFav) {
      emit(FavButtonUpdated(isFav: isFav));
    });
  }
}
