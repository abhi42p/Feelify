import 'package:feelify/core/configs/constants/app_urls.dart';
import 'package:feelify/domain/entities/song/song.dart';
import 'package:feelify/presentation/home/bloc/new_song_cubit.dart';
import 'package:feelify/presentation/home/bloc/new_song_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class NewSong extends StatelessWidget {
  const NewSong({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => NewSongCubit()..getNewSong(),
      child: SizedBox(
        height: 200,
        child: BlocBuilder<NewSongCubit, NewSongState>(
          builder: (context, state) {
            if (state is NewSongLoading) {
              return Container(
                alignment: Alignment.center,
                child: CircularProgressIndicator(),
              );
            }
            if (state is NewSongLoaded) {
              return _song(state.song);
            }
            return Container();
          },
        ),
      ),
    );
  }

  Widget _song(List<SongEntity> song) {
    return ListView.separated(
      scrollDirection: Axis.horizontal,
      itemBuilder: (context, index) {
        return SizedBox(
          height: 160,
          child: Column(
            children: [
              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: NetworkImage(
                        AppURLs.coverFirestorage +
                            song[index].artist +
                            '-' +
                            song[index].title +
                            '.jpg' +
                            AppURLs.mediaAlt,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
      separatorBuilder: (context, index) => SizedBox(width: 14),
      itemCount: song.length,
    );
  }
}
