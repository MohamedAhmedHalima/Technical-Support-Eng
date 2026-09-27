import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:environment/shared/widgets/basic_text.dart';
import 'package:environment/shared/widgets/app_bar.dart';
import 'package:environment/core/theme/app_colors.dart';

class RegularQuestionsPage extends StatefulWidget {
  final List<QuestionsModel> questionsList;

  const RegularQuestionsPage({super.key, required this.questionsList});

  @override
  State<RegularQuestionsPage> createState() => _RegularQuestionsPageState();
}

class _RegularQuestionsPageState extends State<RegularQuestionsPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: secondAppBar(title: "الاسئلة الشائعة", context: context),
      body: Padding(
        padding: EdgeInsets.all(20.r),
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 30.w, vertical: 10.h),
              child: BasicText(
                titleText:
             "تحتوى الصفحة على جميع الاسئلة التى تكرر سؤالها مسبقا .",
                overflow: TextOverflow.visible,
                fontSize: 11.sp,
                textAlign: TextAlign.center,
              ),
            ),
            SizedBox(height: 35.h),
            RegularQuestionsList(questionsList: widget.questionsList,)
          ],
        ),
      ),
    );
  }
}


class RegularQuestionsList extends StatefulWidget {
   final List<QuestionsModel> questionsList;
  const RegularQuestionsList({
    super.key,
    required this.questionsList,
  });

  @override
  State<RegularQuestionsList> createState() => _RegularQuestionsListState();
}

class _RegularQuestionsListState extends State<RegularQuestionsList> {
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: true,
      itemCount: widget.questionsList.length,
      itemBuilder: (context, index) {
        return Card(
          elevation: 0,
          margin: EdgeInsets.symmetric(vertical: 8.h, horizontal: 12.w),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12.r),
            side: BorderSide(
              color: AppColors.border,
              width: 1,
            ),
          ),
          child: Theme(
            data: Theme.of(context).copyWith(
              dividerColor: Colors.transparent,
            ),
            child: ExpansionTile(
              tilePadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 6.h),
              childrenPadding: EdgeInsets.fromLTRB(16.w, 0, 16.w, 12.h),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12.r),
                side: BorderSide(
                  color: AppColors.primary,
                  width: 1,
                ),
              ),
              collapsedShape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12.r),
                side: BorderSide(
                  color: AppColors.border,
                  width: 1,
                ),
              ),
              title: BasicText(
                titleText: widget.questionsList[index].question,
              ),
              children: <Widget>[
                Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: BasicText(
                    titleText: widget.questionsList[index].answer,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class QuestionsModel {
  final int id;
  final String question;
  final String answer;
  const QuestionsModel({
    required this.id,
    required this.question,
    required this.answer,
  });
}
