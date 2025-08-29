import 'package:feelify/common/helpers/is_dark_mode.dart';
import 'package:feelify/common/widgets/appbar/app_bar.dart';
import 'package:feelify/presentation/profile/bloc/profile_info_cubit.dart';
import 'package:feelify/presentation/profile/bloc/profile_info_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: BasicAppBar(
        title: Text("Profile"),
        action: IconButton(
          onPressed: () {},
          icon: Icon(Icons.more_vert_rounded),
        ),
      ),
      body: Center(child: _profileInfo(context)),
    );
  }

  Widget _profileInfo(BuildContext context) {
    return BlocProvider(
      create: (context) => ProfileInfoCubit()..getUser(),
      child: Column(
        children: [
          BlocBuilder<ProfileInfoCubit, ProfileInfoState>(
            builder: (context, state) {
              if (state is ProfileInfoLoading) {
                return Container(
                  alignment: Alignment.center,
                  child: CircularProgressIndicator(),
                );
              }
              if (state is ProfileInfoLoaded) {
                return Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 50),
                      child: Container(
                        height: 200,
                        width: 200,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          image: DecorationImage(
                            image: NetworkImage(state.userEntity.imageURL!),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    Text(state.userEntity.email!,style: TextStyle(fontSize: 20),),
                    const SizedBox(height: 30),
                    Text(
                      state.userEntity.fullName!,
                      style: TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                );
              }
              if (state is ProfileInfoError) {
                return Text("Please try again");
              }
              return Container();
            },
          ),
        ],
      ),
    );
  }
}
