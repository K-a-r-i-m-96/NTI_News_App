import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:news_app/features/news/cubit/headlines/headlines_cubit.dart';
import 'package:news_app/features/news/cubit/headlines/headlines_states.dart';
import 'package:news_app/features/news/views/widgets/news_item_builder.dart';
import 'package:news_app/features/news/views/widgets/section_item_builder.dart';

import 'package:news_app/features/news/views/search_view.dart';

class ExploreView extends StatelessWidget {
  const ExploreView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: Text(
          'Explore',
          style: TextStyle(
            color: Colors.black,
            fontSize: 24.sp,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: false,
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const SearchView()),
              );
            },
            icon: Icon(Icons.search, color: Colors.black, size: 24.r),
          ),
          SizedBox(width: 8.w),
        ],
      ),
      body: BlocBuilder<HeadlinesCubit, TopHeadlinesStates>(
        builder: (context, state) {
          final cubit = HeadlinesCubit.get(context);
          return RefreshIndicator(
            onRefresh: () async => cubit.fetchArticles(),
            child: CustomScrollView(
              slivers: [
                SliverToBoxAdapter(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 16.h),
                      SizedBox(
                        height: 40.h,
                        child: ListView.separated(
                          padding: EdgeInsets.symmetric(horizontal: 24.w),
                          scrollDirection: Axis.horizontal,
                          itemBuilder: (context, index) => SectionItemBuilder(
                            section: cubit.categories[index],
                            selected: index == cubit.categoryIndex,
                            onTap: () => cubit.onCategoryChanged(index),
                          ),
                          separatorBuilder: (context, index) =>
                              SizedBox(width: 12.w),
                          itemCount: cubit.categories.length,
                        ),
                      ),
                      SizedBox(height: 24.h),
                      if (state is TopHeadlinesSuccessState &&
                          state.responseModel.articles!.isNotEmpty)
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 24.w),
                          child: _buildFeaturedArticle(
                              context, state.responseModel.articles![0]),
                        ),
                      SizedBox(height: 24.h),
                    ],
                  ),
                ),
                if (state is TopHeadlinesLoadingState)
                  const SliverFillRemaining(
                    child: Center(child: CircularProgressIndicator()),
                  )
                else if (state is TopHeadlinesSuccessState)
                  SliverPadding(
                    padding: EdgeInsets.symmetric(horizontal: 24.w),
                    sliver: SliverList(
                      delegate: SliverChildBuilderDelegate(
                        (context, index) {
                          final articles = state.responseModel.articles!;
                          if (index + 1 < articles.length) {
                            return Padding(
                              padding: EdgeInsets.only(bottom: 16.h),
                              child: NewsItemBuilder(
                                isFirstItem: false,
                                articleModel: articles[index + 1],
                              ),
                            );
                          }
                          return null;
                        },
                        childCount: (state.responseModel.articles!.length - 1)
                            .clamp(0, 100),
                      ),
                    ),
                  ),
                SliverToBoxAdapter(child: SizedBox(height: 100.h)),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildFeaturedArticle(BuildContext context, dynamic article) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          height: 180.h,
          width: double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16.r),
            image: DecorationImage(
              image: NetworkImage(
                  article.urlToImage ?? 'https://via.placeholder.com/400x180'),
              fit: BoxFit.cover,
            ),
          ),
        ),
        SizedBox(height: 12.h),
        Text(
          article.title ?? '',
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            fontSize: 18.sp,
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: 8.h),
        Row(
          children: [
            CircleAvatar(radius: 10.r, backgroundColor: Colors.grey[200]),
            SizedBox(width: 8.w),
            Text(
              'Mr. Lana Kub . May 1, 2023',
              style: TextStyle(color: Colors.grey, fontSize: 12.sp),
            ),
          ],
        ),
      ],
    );
  }
}
