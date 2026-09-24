
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:environment/shared/widgets/basic_text_field.dart';
import 'package:environment/shared/widgets/basic_elevated_button.dart';
import 'package:environment/shared/widgets/basic_text.dart';
import 'package:environment/shared/feedback/app_feedback_type.dart';
import 'package:environment/shared/feedback/app_snackbar.dart';
import 'package:environment/features/search/logic/search_with_text_bloc/search_with_text_bloc.dart';
import 'package:environment/features/search/data/models/search_with_text.dart';

class SearchWithTextPage extends StatefulWidget {
  const SearchWithTextPage({super.key});

  @override
  State<SearchWithTextPage> createState() => _SearchWithTextPageState();
}

class _SearchWithTextPageState extends State<SearchWithTextPage> {
  TextEditingController searchController = TextEditingController();
  late List<Company>? _searchWithText;
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SearchWithTextBloc, SearchWithTextState>(
        listener: (context, state) {
          if (state is SearchWithTextSuccess) {
            _searchWithText = state.result.results;
          } else if (state is SearchWithTextFailed) {
            AppSnackBar.show(
              context,
              type: AppFeedbackType.error,
              message: state.error,
            );
          }
        },
        builder: (context, state) {
          return Padding(
            padding: EdgeInsets.all(20.r),
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: BasicTextField(
                        textEditingController: searchController,
                      ),
                    ),
                    SizedBox(width: 20.w),
                    BasicElevatedButton(
                      onTap: () {
                        if (searchController.text.trim().isNotEmpty) {
                          context.read<SearchWithTextBloc>().add(
                            SearchWithText(searchText: searchController.text),
                          );
                        }
                      },
                      icons: Icons.search,
                      iconSize: 30.r,
                      width: 60.w,
                    ),
                  ],
                ),
                SizedBox(height: 30.h),
                if (state is SearchWithTextLoading)
                  CircularProgressIndicator() ,

                if (state is SearchWithTextSuccess)
                  Expanded(
                    child: ListView.builder(
                      itemCount: _searchWithText!.length,
                      itemBuilder: (context, index) => InkWell(
                        // onTap: () => pushName(
                        //   context,
                        //   "/TaskDetailsPage",
                        //   arguments: taskModel.scheduledDistribution[index],
                        // ),
                        child: Card(
                          child: Padding(
                            padding: EdgeInsets.all(15.r),
                            child: Row(
                              children: [
                                Expanded(
                                  child: BasicText(
                                    titleText:
                                    _searchWithText![index].name ?? "",
                                    maxLines: 2,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          );
        }

    );
  }
}
