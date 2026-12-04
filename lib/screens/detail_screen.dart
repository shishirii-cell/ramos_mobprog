
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:quiatchon_mobprog/constants.dart';
import 'package:quiatchon_mobprog/widgets/custom_text.dart';

class DetailScreen extends StatefulWidget {
  const DetailScreen({
    super.key,
    required this.userName,
    required this.postContent,
    required this.date,
    required this.numOfLikes,
    required this.imageUrl,
    required this.profileImageUrl,
    this.initialIsLiked = false,
    this.onLikeChanged,
  });

  final String userName;
  final String postContent;
  final String date;
  final int numOfLikes;
  final String imageUrl;
  final String profileImageUrl;

  final bool initialIsLiked;
  final void Function(int, bool)? onLikeChanged;

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  late int likeCount;
  late bool isLiked;

  @override
  void initState() {
    super.initState();
    likeCount = widget.numOfLikes;
    isLiked = widget.initialIsLiked;
  }

  void _toggleLike() {
    setState(() {
      if (isLiked) {
        likeCount--;
        isLiked = false;
      } else {
        likeCount++;
        isLiked = true;
      }
    });

    widget.onLikeChanged?.call(likeCount, isLiked);
  }

  // POST IMAGE
  Widget _buildImage(String path) {
    if (path.isEmpty) {
      return const SizedBox.shrink();
    }

    if (path.startsWith('http')) {
      return Image.network(
        path,
        width: double.infinity,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return const SizedBox(
            height: 200,
            child: Center(
              child: Icon(Icons.broken_image),
            ),
          );
        },
      );
    }

    return Image.asset(
      path,
      width: double.infinity,
      fit: BoxFit.cover,
      errorBuilder: (context, error, stackTrace) {
        return const SizedBox(
          height: 200,
          child: Center(
            child: Icon(Icons.broken_image),
          ),
        );
      },
    );
  }

  // PROFILE IMAGE
  Widget _buildProfileImage() {
    if (widget.profileImageUrl.isEmpty) {
      return CircleAvatar(
        radius: ScreenUtil().setSp(20),
        backgroundColor: Colors.red,
        child: Icon(
          Icons.person,
          color: Colors.white,
          size: ScreenUtil().setSp(25),
        ),
      );
    }

    if (widget.profileImageUrl.startsWith('http')) {
      return CircleAvatar(
        radius: ScreenUtil().setSp(20),
        backgroundColor: Colors.red,
        backgroundImage: NetworkImage(widget.profileImageUrl),
      );
    }

    return CircleAvatar(
      radius: ScreenUtil().setSp(20),
      backgroundColor: Colors.red,
      backgroundImage: AssetImage(widget.profileImageUrl),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(widget.userName),
      ),

      body: Container(
        color: Colors.white,
        height: ScreenUtil().screenHeight,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // POST IMAGE
              _buildImage(widget.imageUrl),

              SizedBox(height: ScreenUtil().setHeight(20)),

              // PROFILE INFORMATION
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: ScreenUtil().setWidth(20),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildProfileImage(),

                    SizedBox(width: ScreenUtil().setWidth(10)),

                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // USER NAME
                          CustomText(
                            text: widget.userName,
                            fontSize: ScreenUtil().setSp(15),
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                          ),

                          // DATE
                          Row(
                            children: [
                              CustomText(
                                text: widget.date,
                                fontSize: ScreenUtil().setSp(15),
                                color: Colors.grey,
                              ),

                              SizedBox(
                                width: ScreenUtil().setWidth(3),
                              ),

                              Icon(
                                Icons.public,
                                color: Colors.grey,
                                size: ScreenUtil().setSp(18),
                              ),
                            ],
                          ),

                          SizedBox(
                            height: ScreenUtil().setHeight(8),
                          ),

                          // POST CAPTION
                          if (widget.postContent.isNotEmpty)
                            Text(
                              widget.postContent,
                              style: TextStyle(
                                fontSize: ScreenUtil().setSp(13),
                                color: Colors.black,
                              ),
                            ),
                        ],
                      ),
                    ),


                  ],
                ),
              ),

              SizedBox(height: ScreenUtil().setHeight(15)),

              const Divider(),

              // LIKE, COMMENT, SHARE
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: ScreenUtil().setWidth(20),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    TextButton.icon(
                      onPressed: _toggleLike,
                      icon: Icon(
                        isLiked
                            ? Icons.thumb_up
                            : Icons.thumb_up_alt_outlined,
                        color: isLiked ? Colors.blue : fbDarkPrimary,
                        size: ScreenUtil().setSp(20),
                      ),
                      label: CustomText(
                        text: likeCount == 0
                            ? 'Like'
                            : likeCount.toString(),
                        fontSize: ScreenUtil().setSp(12),
                        color: isLiked ? Colors.blue : fbDarkPrimary,
                      ),
                    ),

                    TextButton.icon(
                      onPressed: () {},
                      icon: Icon(
                        Icons.comment,
                        color: fbDarkPrimary,
                        size: ScreenUtil().setSp(12),
                      ),
                      label: CustomText(
                        text: 'Comment',
                        fontSize: ScreenUtil().setSp(12),
                        color: fbDarkPrimary,
                      ),
                    ),

                    TextButton.icon(
                      onPressed: () {},
                      icon: Icon(
                        Icons.share,
                        color: fbDarkPrimary,
                        size: ScreenUtil().setSp(12),
                      ),
                      label: CustomText(
                        text: 'Share',
                        fontSize: ScreenUtil().setSp(12),
                        color: fbDarkPrimary,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
