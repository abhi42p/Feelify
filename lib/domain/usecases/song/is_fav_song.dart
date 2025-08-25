import 'package:feelify/core/usecase/usecase.dart';
import 'package:feelify/domain/repository/song/song.dart';
import 'package:feelify/service_locator.dart';

class IsFavSongUseCase implements UseCase<bool, String> {
  @override
  Future<bool> call({String? params}) async {
    return await sl<SongRepository>().isFavSong(params!);
  }
}
