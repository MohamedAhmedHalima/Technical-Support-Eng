import 'package:environment/features/support/presentation/regular_questions_page.dart';
import 'package:environment/features/support/presentation/ticket_history.dart';
import 'package:environment/core/theme/app_colors.dart';
import 'package:environment/core/utils/navigator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:environment/shared/widgets/basic_text.dart';
import 'package:environment/app/routing/routes.dart';
import 'package:environment/shared/widgets/app_bar.dart';

class TecSupportUi extends StatefulWidget {
  const TecSupportUi({super.key});

  @override
  State<TecSupportUi> createState() => _TecSupportUiState();
}

class _TecSupportUiState extends State<TecSupportUi> {
  final List<QuestionsModel> qList = [
    QuestionsModel(
      id: 1,
      question: "كيف يمكننى اضافة منشأة ؟",
      answer: "من خلال الذهاب للصفحة الشخصية و من ثم صفحة اضافة منشأة ",
    ),
    QuestionsModel(
      id: 2,
      question: "كيف يمكننى اضافة منشأة ؟",
      answer: "من خلال الذهاب للصفحة الشخصية و من ثم صفحة اضافة منشأة ",
    ),
    QuestionsModel(
      id: 3,
      question: "كيف يمكننى اضافة منشأة ؟",
      answer: "من خلال الذهاب للصفحة الشخصية و من ثم صفحة اضافة منشأة ",
    ),
    QuestionsModel(
      id: 4,
      question: "كيف يمكننى اضافة منشأة ؟",
      answer: "من خلال الذهاب للصفحة الشخصية و من ثم صفحة اضافة منشأة ",
    ),
  ];
  final List<TicketModel> ticketList =[
    TicketModel(id: 1,title: "كيف يمكننى اضافة منشأة ؟",body:"من خلال الذهاب للصفحة الشخصية و من ثم صفحة اضافة منشأة ",state: "تم الحل" ,date: "13/5/2026"  ),
    TicketModel(id: 1,title: "كيف يمكننى اضافة منشأة ؟",body:"من خلال الذهاب للصفحة الشخصية و من ثم صفحة اضافة منشأة ",state: "تم الحل" ,date: "13/5/2026"  ),
    TicketModel(id: 1,title: "كيف يمكننى اضافة منشأة ؟",body:"من خلال الذهاب للصفحة الشخصية و من ثم صفحة اضافة منشأة ",state: "تم الحل" ,date: "13/5/2026"  ),
    TicketModel(id: 1,title: "كيف يمكننى اضافة منشأة ؟",body:"من خلال الذهاب للصفحة الشخصية و من ثم صفحة اضافة منشأة ",state: "تم الحل" ,date: "13/5/2026"  ),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: secondAppBar(title: "الدعم الفنى", context: context),
      floatingActionButtonLocation: FloatingActionButtonLocation.startFloat,
      floatingActionButton: Padding(
        padding: EdgeInsets.only(bottom: 40.h,right: 20.w),
        child: SizedBox(
          width: 56.r,
          height: 56.r,
          child: FloatingActionButton(
            onPressed: () {
              pushName(context, Routes.createTicket);
            },
            shape: const CircleBorder(),
            backgroundColor: Colors.white,
            child: Icon(
              Icons.add,
              size: 24.r,
              color: AppColors.primaryColor,
            ),
          ),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.all(20.r),
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 30.w, vertical: 10.h),
              child: BasicText(
                titleText:
                    "تساعدك صفحة الدعم الفنى فى التوصل لحل فى تحدى ما يواجهك من خلال الاسئلة الشائعة و اذا لما تجد الحل يمكنك  مشاهدة التذاكر السابقة او انشاء تذكرة جديدة .",
                overflow: TextOverflow.visible,
                fontSize: 11.sp,
                textAlign: TextAlign.center,
              ),
            ),
            SizedBox(height: 35.h),
            Column(
              children: [
                SupportUIHeader(
                  title: "الاسئلة الشائعة",
                  icon: Icons.auto_stories_outlined,
                  onTap: ()=>pushName(context, Routes.regularQuestionsPage,arguments: qList),
                ),
                SizedBox(height: 10.h),
                RegularQuestionsList(
                  questionsList: qList.length > 3
                      ? qList.sublist(0, 3)
                      : qList,
                ),
              ],
            ),
            SizedBox(height: 35.h),

            Column(
              children: [
                SupportUIHeader(
                  title: "التذاكر السابقة",
                  icon: Icons.auto_awesome_motion_outlined,
                  onTap: ()=>pushName(context, Routes.ticketHistory,arguments: ticketList),
                ),
                SizedBox(height: 10.h),
                TicketList(
                  ticketList: ticketList.length > 3
                      ? ticketList.sublist(0, 3)
                      : ticketList,

                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
class SupportUIHeader extends StatelessWidget {
  final String title;
  final IconData icon;
  final Function()? onTap;
  const SupportUIHeader({
    super.key,
    required this.title,
    required this.icon,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Icon(icon, size: 28.r, color: AppColors.primaryColor),
            SizedBox(width: 5.w),
            BasicText(titleText: title, fontSize: 16.sp),
          ],
        ),
        InkWell(
          onTap: onTap,
          child: BasicText(titleText: "المزيد", color: Colors.blue),
        ),
      ],
    );
  }
}
