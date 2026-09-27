import 'package:environment/features/search/logic/search_with_text_bloc/search_with_text_bloc.dart';
import 'package:environment/features/search/presentation/search_with_text_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:environment/shared/widgets/basic_text.dart';
import 'package:environment/shared/widgets/app_bar.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: secondAppBar(title: "البحث", context: context),
      body: BlocProvider(
        create: (_) => SearchWithTextBloc(),
        child: Padding(
          padding: EdgeInsets.all(20.r),
          child: Column(
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 30.w, vertical: 10.h),
                child: BasicText(
                  titleText:
                      "يساعدك فى عملية البحث عن منشأة عن طريق الاسم و الكود و السجل التجارى الخاصين بالمنشأة او الخريطة .",
                  overflow: TextOverflow.visible,
                  fontSize: 11.sp,
                  textAlign: TextAlign.center,
                ),
              ),
              SizedBox(height: 35.h),
              Expanded(
                child: DefaultTabController(
                  length: 1,
                  child: Column(
                    children: [
                      TabBar(
                        labelColor: Theme.of(context).colorScheme.primary,
                        unselectedLabelColor: Theme.of(context).textTheme.bodyMedium?.color,
                        indicatorColor: Theme.of(context).colorScheme.primary,
                        tabs: [
                          Tab(text: "اسم المنشأة"),
                        ],
                      ),

                      // 👇 مهم جدا Expanded
                      Expanded(
                        child: TabBarView(
                          children: [
                            SearchWithTextPage(),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

