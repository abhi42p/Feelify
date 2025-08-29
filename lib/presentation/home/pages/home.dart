import 'package:feelify/common/widgets/appbar/app_bar.dart';
import 'package:feelify/core/configs/assets/app_images.dart';
import 'package:feelify/core/configs/assets/app_vectors.dart';
import 'package:feelify/presentation/home/pages/liked_songs.dart';
import 'package:feelify/presentation/home/widgets/new_song.dart';
import 'package:feelify/presentation/home/widgets/play_list.dart';
import 'package:feelify/presentation/profile/pages/profile.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  HomePageState createState() => HomePageState();
}

class HomePageState extends State<HomePage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: BasicAppBar(
        hideBackButton: true,
        title: SvgPicture.asset(AppVectors.logo, height: 50, width: 50),
      ),
      bottomSheet: _BottomBar(),
      body: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _homeTopCard(),
            SizedBox(height: 20),
            _tabs(),
            SizedBox(height: 20),
            SizedBox(
              height: 600,
              child: TabBarView(
                controller: _tabController,
                children: [NewSong(), Container(), Container()],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _homeTopCard() {
    return Center(
      child: SizedBox(
        height: 140,
        child: Stack(
          children: [
            Align(
              alignment: Alignment.bottomCenter,
              child: SvgPicture.asset(AppVectors.homeTopCard),
            ),
            Align(
              alignment: Alignment.bottomRight,
              child: Padding(
                padding: const EdgeInsets.only(right: 100),
                child: Image.asset(AppImages.homeArtist),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _tabs() {
    return TabBar(
      controller: _tabController,
      tabs: const [
        Text(
          "New",
          style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
        ),
        Text(
          "Trending",
          style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
        ),
        Text(
          "Podcasts",
          style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
        ),
      ],
    );
  }

  Widget _BottomBar() {
    return BottomAppBar(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          IconButton(
            onPressed: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => HomePage()),
              );
            },
            icon: Icon(Icons.home_rounded, size: 30),
          ),
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.search_rounded, size: 30),
          ),
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => LikedSongs()),
              );
            },
            icon: Icon(Icons.favorite_rounded, size: 30),
          ),
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => ProfilePage()),
              );
            },
            icon: Icon(Icons.person_2_rounded, size: 30),
          ),
        ],
      ),
    );
  }
}
