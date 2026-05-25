import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:news_app/features/news/cubit/search/search_cubit.dart';
import 'package:news_app/features/news/cubit/search/search_states.dart';
import 'package:news_app/features/news/views/widgets/news_item_builder.dart';
import 'package:news_app/features/news/views/widgets/section_item_builder.dart';

class SearchView extends StatelessWidget {
  const SearchView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => SearchCubit(),
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          leading: IconButton(
            onPressed: () => Navigator.pop(context),
            icon: const Icon(Icons.arrow_back, color: Colors.black),
          ),
          title: BlocBuilder<SearchCubit, SearchStates>(
            builder: (context, state) {
              if (state is SearchInitialState) {
                return _buildSearchInput(context);
              }
              return Text(
                'Search results',
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 18.sp,
                  fontWeight: FontWeight.bold,
                ),
              );
            },
          ),
          centerTitle: true,
          actions: [
            BlocBuilder<SearchCubit, SearchStates>(
              builder: (context, state) {
                if (state is! SearchInitialState) {
                  return IconButton(
                    onPressed: () => SearchCubit.get(context).clearSearch(),
                    icon: const Icon(Icons.close, color: Colors.black),
                  );
                }
                return const SizedBox.shrink();
              },
            ),
          ],
        ),
        body: BlocBuilder<SearchCubit, SearchStates>(
          builder: (context, state) {
            final cubit = SearchCubit.get(context);
            return Column(
              children: [
                if (state is! SearchInitialState) ...[
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: 16.h),
                    child: SizedBox(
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
                  ),
                ],
                Expanded(
                  child: _buildBody(state),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildSearchInput(BuildContext context) {
    final cubit = SearchCubit.get(context);
    return Row(
      children: [
        Expanded(
          child: Container(
            height: 45.h,
            decoration: BoxDecoration(
              color: Colors.grey[100],
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: TextField(
              controller: cubit.searchController,
              autofocus: true,
              decoration: InputDecoration(
                hintText: 'Search...',
                prefixIcon: const Icon(Icons.search, color: Colors.grey),
                border: InputBorder.none,
                contentPadding: EdgeInsets.symmetric(vertical: 10.h),
              ),
              onSubmitted: (value) => cubit.search(),
            ),
          ),
        ),
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(
            'Cancel',
            style: TextStyle(color: Colors.blue, fontSize: 14.sp),
          ),
        ),
      ],
    );
  }

  Widget _buildBody(SearchStates state) {
    if (state is SearchInitialState) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.search, size: 100.r, color: Colors.grey[200]),
            SizedBox(height: 16.h),
            Text(
              'Search for news',
              style: TextStyle(
                color: Colors.grey,
                fontSize: 16.sp,
              ),
            ),
          ],
        ),
      );
    } else if (state is SearchLoadingState) {
      return const Center(child: CircularProgressIndicator());
    } else if (state is SearchErrorState) {
      return Center(child: Text(state.error));
    } else if (state is SearchSuccessState) {
      final articles = state.responseModel.articles ?? [];
      if (articles.isEmpty) {
        return const Center(child: Text('No results found'));
      }
      return ListView.separated(
        padding: EdgeInsets.all(24.r),
        itemBuilder: (context, index) => NewsItemBuilder(
          isFirstItem: false,
          articleModel: articles[index],
        ),
        separatorBuilder: (context, index) => SizedBox(height: 16.h),
        itemCount: articles.length,
      );
    }
    return const SizedBox.shrink();
  }
}
