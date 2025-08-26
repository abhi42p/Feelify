import 'package:feelify/common/bloc/favourite_button/fav_button_cubit.dart';
import 'package:feelify/common/bloc/favourite_button/fav_button_state.dart';
import 'package:feelify/domain/entities/song/song.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class FavButton extends StatelessWidget {
  final SongEntity songEntity;
  final Function? function;

  const FavButton({super.key, required this.songEntity,this.function});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => FavButtonCubit(),
      child: BlocBuilder<FavButtonCubit, FavButtonState>(
        builder: (context, state) {
          if (state is FavButtonIntial) {
            return IconButton(
              onPressed: () {
                context.read<FavButtonCubit>().favButtonUpdated(
                  songEntity.songId!,
                );
                if (function != null) {
                  function!();
                }
              },
              icon: songEntity.isFav
                  ? Icon(Icons.favorite_rounded)
                  : Icon(Icons.favorite_outline_rounded),
            );
          }
          if (state is FavButtonUpdated) {
            return IconButton(
              onPressed: () {
                context.read<FavButtonCubit>().favButtonUpdated(
                  songEntity.songId!,
                );
              },
              icon: state.isFav
                  ? Icon(Icons.favorite_rounded)
                  : Icon(Icons.favorite_outline_rounded),
            );
          }
          return Container();
        },
      ),
    );
  }
}
