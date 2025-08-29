import 'package:feelify/common/widgets/appbar/app_bar.dart';
import 'package:feelify/common/widgets/fav_button/fav_button.dart';
import 'package:feelify/core/configs/constants/app_urls.dart';
import 'package:feelify/presentation/profile/bloc/fav_song_cubit.dart';
import 'package:feelify/presentation/profile/bloc/fav_song_state.dart';
import 'package:feelify/presentation/song_player/pages/song_player.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LikedSongs extends StatelessWidget {
  const LikedSongs({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: BasicAppBar(
        title: Text("LIKED SONGS"),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
        child: Column(
          children: [
            _favSong(context),
          ],
        ),
      ),
    );
  }
  Widget _favSong(BuildContext context) {
    return BlocProvider(
      create: (context) => FavSongCubit()..getFavSong(),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("LIKED SONGS",style: TextStyle(fontSize: 15),),
            BlocBuilder<FavSongCubit, FavSongState>(
              builder: (context, state) {
                if (state is FavSongLoading) {
                  return Container(
                    alignment: Alignment.center,
                    child: const CircularProgressIndicator(),
                  );
                }
                if (state is FavSongLoaded) {
                  return ListView.separated(
                    shrinkWrap: true,
                    itemBuilder: (context, index) {
                      return GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => SongPlayerPage(
                                songEntity: state.favSong[index],
                              ),
                            ),
                          );
                        },
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                Container(
                                  height: 70,
                                  width: 70,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(20),
                                    image: DecorationImage(
                                      image: NetworkImage(
                                        '${AppURLs.cover}${state.favSong[index].artist} - ${state.favSong[index].title}.jpg?${AppURLs.mediaAlt}',
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 10),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      state.favSong[index].title,
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 14,
                                      ),
                                    ),
                                    SizedBox(height: 5),
                                    Text(
                                      state.favSong[index].artist,
                                      style: TextStyle(
                                        fontWeight: FontWeight.w400,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            Row(
                              children: [
                                Text(
                                  state.favSong[index].duration
                                      .toString()
                                      .replaceAll('.', ':'),
                                ),
                                const SizedBox(width: 10),
                                FavButton(
                                  songEntity: state.favSong[index],
                                  key: UniqueKey(),
                                  function: () {
                                    context.read<FavSongCubit>().removeSong(
                                      index,
                                    );
                                  },
                                ),
                              ],
                            ),
                          ],
                        ),
                      );
                    },
                    separatorBuilder: (context, index) => SizedBox(height: 20),
                    itemCount: state.favSong.length,
                  );
                }
                if (state is FavSongError) {
                  return Text("Please try again");
                }
                return Container();
              },
            ),
          ],
        ),
      ),
    );
  }
}
