import 'package:feelify/common/helpers/is_dark_mode.dart';
import 'package:feelify/core/configs/constants/app_urls.dart';
import 'package:feelify/core/configs/theme/app_colors.dart';
import 'package:feelify/domain/entities/song/song.dart';
import 'package:feelify/presentation/home/bloc/new_song_cubit.dart';
import 'package:feelify/presentation/home/bloc/new_song_state.dart';
import 'package:feelify/presentation/home/widgets/play_list.dart';
import 'package:feelify/presentation/song_player/pages/song_player.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class NewSong extends StatelessWidget {
  const NewSong({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          BlocProvider(
            create: (_) => NewSongCubit()..getNewSong(),
            child: SizedBox(
              height: 200,
              child: BlocBuilder<NewSongCubit, NewSongState>(
                builder: (context, state) {
                  if (state is NewSongLoading) {
                    return Container();
                  }
                  if (state is NewSongLoaded) {
                    return _song(state.song);
                  }
                  return Container();
                },
              ),
            ),
          ),
          PlayList(),
        ],
      ),
    );
  }

  Widget _song(List<SongEntity> song) {
    return ListView.separated(
      shrinkWrap: true,
      scrollDirection: Axis.horizontal,
      itemBuilder: (context, index) {
        return GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => SongPlayerPage(songEntity: song[index]),
              ),
            );
          },
          child: SizedBox(
            width: 100,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(30),
                      image: DecorationImage(
                        fit: BoxFit.cover,
                        image: NetworkImage(
                          // '${AppURLs.cover}${song[index].artist} - ${song[index].title}.jpg?${AppURLs.mediaAlt}',
                          '${AppURLs.cover}${song[index].cid}.jpg',
                        ),
                      ),
                    ),
                    child: Align(
                      alignment: Alignment.bottomRight,
                      child: Container(
                        height: 40,
                        width: 40,
                        transform: Matrix4.translationValues(10, 10, 0),
                        decoration: BoxDecoration(
                          color: context.isDarkMode
                              ? AppColors.darkGrey
                              : AppColors.grey,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Icons.play_arrow_rounded,
                          color: context.isDarkMode
                              ? Color(0xff959595)
                              : Color(0xff555555),
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 10),
                Text(
                  song[index].title,
                  style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
                ),
                SizedBox(height: 5),
                Text(
                  song[index].artist,
                  style: TextStyle(fontWeight: FontWeight.w400, fontSize: 12),
                ),
              ],
            ),
          ),
        );
      },
      separatorBuilder: (context, index) => SizedBox(width: 14),
      itemCount: song.length,
    );
  }
}
