
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:quiatchon_mobprog/screens/home_screen.dart';
import 'package:quiatchon_mobprog/screens/newsfeed_screen.dart';
import 'package:quiatchon_mobprog/screens/detail_screen.dart';

const String doomImage = 'assets/images/doommm.jpg';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(412, 715),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (_, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: "Facebook Replication",
          initialRoute: "/home",
          routes: {
            "/newsfeed": (context) => const NewsfeedScreen(),
            "/home": (context) => const HomeScreen(),
            "/before-detail": (context) => const DetailScreen(
                  userName: 'Victor Von Doom',
                  postContent: '',
                  date: 'October 10, 2023',
                  numOfLikes: 0,
                  imageUrl: doomImage,
                  profileImageUrl: doomImage,
                ),
          },
        );
      },
    );
  }
}
