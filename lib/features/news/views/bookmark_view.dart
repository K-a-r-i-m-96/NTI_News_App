import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:news_app/features/news/cubit/bookmark/bookmark_cubit.dart';
import 'package:news_app/features/news/cubit/bookmark/bookmark_states.dart';
import 'package:news_app/features/news/views/widgets/news_item_builder.dart';

class BookmarkView extends StatelessWidget {
  const BookmarkView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: Text(
          'Bookmark',
          style: TextStyle(
            color: Colors.black,
            fontSize: 24.sp,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: BlocBuilder<BookmarkCubit, BookmarkStates>(
        builder: (context, state) {
          if (state is BookmarkLoadingState) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is BookmarkSuccessState) {
            final bookmarks = state.bookmarks;
            if (bookmarks.isEmpty) {
              return _buildEmptyState();
            }
            return ListView.separated(
              padding: EdgeInsets.all(24.r),
              itemBuilder: (context, index) => NewsItemBuilder(
                isFirstItem: false,
                articleModel: bookmarks[index],
              ),
              separatorBuilder: (context, index) => SizedBox(height: 16.h),
              itemCount: bookmarks.length,
            );
          } else if (state is BookmarkErrorState) {
            return Center(child: Text(state.error));
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.bookmark_outline, size: 100.r, color: Colors.grey[300]),
          SizedBox(height: 16.h),
          Text(
            'No Bookmarks Yet',
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeight.bold,
              color: Colors.grey[600],
            ),
          ),
          SizedBox(height: 8.h),
          Text(
            'Articles you bookmark will appear here.',
            style: TextStyle(
              fontSize: 14.sp,
              color: Colors.grey[400],
            ),
          ),
        ],
      ),
    );
  }
}
