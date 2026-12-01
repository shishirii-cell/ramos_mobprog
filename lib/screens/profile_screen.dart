
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:quiatchon_mobprog/constants.dart';
import 'package:quiatchon_mobprog/widgets/post_card.dart';
import 'package:quiatchon_mobprog/widgets/custom_button.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Column(
        children: [
          // COVER PHOTO
          SizedBox(
            width: double.infinity,
            height: 150.h,
            child: Image.asset(
              'assets/images/cover.jpg',
              fit: BoxFit.cover,
            ),
          ),

          // PROFILE INFORMATION
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 12.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Transform.translate(
                  offset: Offset(0, -35.h),
                  child: CircleAvatar(
                    radius: 38.r,
                    backgroundColor: Colors.white,
                    child: CircleAvatar(
                      radius: 35.r,
                      backgroundImage: const AssetImage(
                        'assets/images/profile.jpg',
                      ),
                    ),
                  ),
                ),

                Transform.translate(
                  offset: Offset(0, -28.h),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Sheeree Anne N. Ramos',
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 5),

                      const Text(
                        '105.2M Followers  •  158 Following',
                        style: TextStyle(
                          fontSize: 11,
                          color: Colors.grey,
                        ),
                      ),

                      const SizedBox(height: 10),

                      Row(
                        children: [
                          Expanded(
                            child: CustomButton(
                              buttonName: 'Follow',
                              buttonType: 'outlined',
                              fontColor: fbDarkPrimary,
                              outlineColor: Colors.grey,
                              onPressed: () {},
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: CustomButton(
                              buttonName: 'Message',
                              buttonType: 'outlined',
                              fontColor: fbDarkPrimary,
                              outlineColor: Colors.grey,
                              onPressed: () {},
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // PROFILE TABS
          const TabBar(
            labelColor: Colors.black,
            unselectedLabelColor: Colors.grey,
            indicatorColor: Colors.black,
            tabs: [
              Tab(text: 'Posts'),
              Tab(text: 'About'),
              Tab(text: 'Photos'),
            ],
          ),

          // TAB CONTENT
          Expanded(
            child: TabBarView(
              children: [
                // POSTS TAB
                ListView(
                  children: const [
                    PostCard(
                      userName: 'Sheeree Anne N. Ramos',
                      postContent:
                          'A little glimpse of my recent moments!',
                      date: '1h',
                      numOfLikes: 25,
                      hasImage: false,
                      profileImage: 'assets/images/profile.jpg',
                    ),
                  ],
                ),

                // ABOUT TAB
                ListView(
                  padding: const EdgeInsets.all(16),
                  children: const [
                    Text(
                      'About Me',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 12),
                    ListTile(
                      leading: Icon(Icons.school),
                      title: Text('Education'),
                      subtitle: Text(
                        'BS Information Technology - Mobile and Web Applications',
                      ),
                    ),
                    ListTile(
                      leading: Icon(Icons.computer),
                      title: Text('Interests'),
                      subtitle: Text(
                        'Technology, Web Development, and Cybersecurity',
                      ),
                    ),
                    ListTile(
                      leading: Icon(Icons.theater_comedy),
                      title: Text('Hobbies'),
                      subtitle: Text(
                        'Music, Theater, Travel, and Exploring New Places',
                      ),
                    ),
                  ],
                ),

                // PHOTOS TAB
                GridView.count(
                  crossAxisCount: 3,
                  crossAxisSpacing: 3,
                  mainAxisSpacing: 3,
                  children: [
                    _buildPhoto('assets/images/photo1.jpg'),
                    _buildPhoto('assets/images/photo2.jpg'),
                    _buildPhoto('assets/images/photo3.jpg'),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPhoto(String imagePath) {
    return Image.asset(
      imagePath,
      fit: BoxFit.cover,
      errorBuilder: (context, error, stackTrace) {
        return Container(
          color: Colors.grey[200],
          child: const Icon(
            Icons.broken_image,
            color: Colors.grey,
          ),
        );
      },
    );
  }
}
