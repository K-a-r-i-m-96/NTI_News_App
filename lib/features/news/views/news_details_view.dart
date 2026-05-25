import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:news_app/features/news/cubit/bookmark/bookmark_cubit.dart';
import 'package:news_app/features/news/cubit/bookmark/bookmark_states.dart';
import 'package:news_app/features/news/data/models/article_model.dart';
import 'package:url_launcher/url_launcher.dart';

class NewsDetailsView extends StatelessWidget {
  const NewsDetailsView({super.key, required this.article});

  final ArticleModel article;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: 350.h,
            child: article.urlToImage != null
                ? CachedNetworkImage(
                    imageUrl: article.urlToImage!,
                    fit: BoxFit.cover,
                  )
                : Container(color: Colors.grey),
          ),
          Positioned(
            top: 50.h,
            left: 20.w,
            right: 20.w,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildCircularButton(
                    Icons.arrow_back, () => Navigator.pop(context)),
                Row(
                  children: [
                    BlocBuilder<BookmarkCubit, BookmarkStates>(
                      builder: (context, state) {
                        return FutureBuilder<bool>(
                          future: BookmarkCubit.get(context)
                              .isBookmarked(article.url ?? ''),
                          builder: (context, snapshot) {
                            final isBookmarked = snapshot.data ?? false;
                            return _buildCircularButton(
                              isBookmarked
                                  ? Icons.bookmark
                                  : Icons.bookmark_border,
                              () => BookmarkCubit.get(context)
                                  .toggleBookmark(article),
                              color: isBookmarked ? Colors.blue : Colors.white,
                            );
                          },
                        );
                      },
                    ),
                    SizedBox(width: 12.w),
                    _buildCircularButton(Icons.share_outlined, () {}),
                  ],
                ),
              ],
            ),
          ),
          Positioned(
            top: 320.h,
            left: 0,
            right: 0,
            bottom: 0,
            child: Container(
              padding: EdgeInsets.all(24.r),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(32.r),
                  topRight: Radius.circular(32.r),
                ),
              ),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      article.title ?? '',
                      style: TextStyle(
                        fontSize: 22.sp,
                        fontWeight: FontWeight.bold,
                        height: 1.3,
                      ),
                    ),
                    SizedBox(height: 16.h),
                    Row(
                      children: [
                        CircleAvatar(
                            radius: 12.r, backgroundColor: Colors.grey[200]),
                        SizedBox(width: 8.w),
                        Text(
                          'Harry Harper . Apr 12, 2023',
                          style: TextStyle(color: Colors.grey, fontSize: 14.sp),
                        ),
                      ],
                    ),
                    SizedBox(height: 24.h),
                    Text(
                      article.content ?? article.description ?? '',
                      style: TextStyle(
                        fontSize: 16.sp,
                        color: Colors.grey[800],
                        height: 1.6,
                      ),
                    ),
                    SizedBox(height: 32.h),
                    Center(
                      child: ElevatedButton(
                        onPressed: () => _launchURL(article.url ?? ''),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF1B4E8D),
                          foregroundColor: Colors.white,
                          padding: EdgeInsets.symmetric(
                              horizontal: 40.w, vertical: 16.h),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30.r),
                          ),
                        ),
                        child: const Text('Read Full Article'),
                      ),
                    ),
                    SizedBox(height: 40.h),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCircularButton(IconData icon, VoidCallback onTap,
      {Color color = Colors.white}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(8.r),
        decoration: BoxDecoration(
          color: Colors.black.withValues(alpha: 0.3),
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: color, size: 20.r),
      ),
    );
  }

  Future<void> _launchURL(String url) async {
    final Uri uri = Uri.parse(url);
    if (!await launchUrl(uri)) {
      throw Exception('Could not launch $url');
    }
  }
}
