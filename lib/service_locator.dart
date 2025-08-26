import 'package:feelify/data/repository/auth/auth_repository_impl.dart';
import 'package:feelify/data/repository/song/song_repository_impl.dart';
import 'package:feelify/data/sources/auth/auth_firebase_service.dart';
import 'package:feelify/data/sources/song/song_firebase_service.dart';
import 'package:feelify/domain/repository/auth/auth.dart';
import 'package:feelify/domain/repository/song/song.dart';
import 'package:feelify/domain/usecases/auth/get_user.dart';
import 'package:feelify/domain/usecases/auth/signin.dart';
import 'package:feelify/domain/usecases/auth/signup.dart';
import 'package:feelify/domain/usecases/song/add_or_remove_fav_song.dart';
import 'package:feelify/domain/usecases/song/get_fav_song.dart';
import 'package:feelify/domain/usecases/song/get_new_song.dart';
import 'package:feelify/domain/usecases/song/get_play_list.dart';
import 'package:feelify/domain/usecases/song/is_fav_song.dart';
import 'package:get_it/get_it.dart';

final sl = GetIt.instance;

Future<void> initializeDependencies() async {
  sl.registerSingleton<AuthFirebaseService>(AuthFirebaseImpl());
  sl.registerSingleton<SongFirebaseService>(SongFirebaseImpl());
  sl.registerSingleton<AuthRepository>(AuthRepositoryImpl());
  sl.registerSingleton<SongRepository>(SongRepositoryImpl());
  sl.registerSingleton<SignupUseCase>(SignupUseCase());
  sl.registerSingleton<SigninUseCase>(SigninUseCase());
  sl.registerSingleton<GetNewSongUseCase>(GetNewSongUseCase());
  sl.registerSingleton<GetPlayListUseCase>(GetPlayListUseCase());
  sl.registerSingleton<AddOrRemoveFavSongUseCase>(AddOrRemoveFavSongUseCase());
  sl.registerSingleton<IsFavSongUseCase>(IsFavSongUseCase());
  sl.registerSingleton<GetUserUseCase>(GetUserUseCase());
  sl.registerSingleton<GetFavSongUseCase>(GetFavSongUseCase());
}
