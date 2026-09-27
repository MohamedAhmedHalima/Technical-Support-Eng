import 'package:environment/shared/widgets/basic_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:environment/core/theme/app_colors.dart';

import '../../../shared/widgets/app_bar.dart';

class TicketHistory extends StatefulWidget {
  final List<TicketModel> ticketList;
  final bool showAppBar;

  const TicketHistory({
    super.key,
    required this.ticketList,
    this.showAppBar = true,
  });

  @override
  State<TicketHistory> createState() => _TicketHistoryState();
}

class _TicketHistoryState extends State<TicketHistory> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: widget.showAppBar
          ? secondAppBar(title: "التذاكر السابقة", context: context)
          : null,
      body: Padding(
        padding: EdgeInsets.all(20.r),
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 30.w, vertical: 10.h),
              child: BasicText(
                titleText:
                "تحتوى الصفحة على جميع التذاكر التى تم اصدارها مسبقا .",
                overflow: TextOverflow.visible,
                fontSize: 11.sp,
                textAlign: TextAlign.center,
              ),
            ),
            SizedBox(height: 35.h),
            TicketList(ticketList: widget.ticketList,)
          ],
        ),
      ),
    );
  }
}
class TicketList extends StatefulWidget {
  final List<TicketModel> ticketList;
  const TicketList({
    super.key,
    required this.ticketList,
  });

  @override
  State<TicketList> createState() => _TicketListState();
}

class _TicketListState extends State<TicketList> {
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: true,
      itemCount: widget.ticketList.length,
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
            child: Padding(
              padding:  EdgeInsets.all(10.0.r),
              child: Row(
                children: [
                  Expanded(child: BasicText(titleText: widget.ticketList[index].title,maxLines: 3,)),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(Icons.circle_outlined, color: AppColors.primaryColor,fontWeight: FontWeight.bold,),
                          SizedBox(width: 5.w,),
                          BasicText(titleText: widget.ticketList[index].state)
                        ],
                      ),
                      SizedBox(height: 5.h,),
                      Row(
                        children: [
                          Icon(Icons.date_range, ),
                          SizedBox(width: 5.w,),
                          BasicText(titleText: widget.ticketList[index].date)
                        ],
                      ),
                    ],
                  )

                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
class TicketModel {
  final int id;
  final String title;
  final String body;
  final String date;
  final String state;
  const TicketModel({
    required this.id,
    required this.title,
    required this.body,
    required this.date,
    required this.state,
  });

  static const List<TicketModel> demoTickets = [
    TicketModel(
      id: 1,
      title: 'كيف يمكننى اضافة منشأة ؟',
      body: 'من خلال الذهاب للصفحة الشخصية و من ثم صفحة اضافة منشأة.',
      state: 'تم الحل',
      date: '13/5/2026',
    ),
    TicketModel(
      id: 2,
      title: 'تحديث بيانات المنشأة',
      body: 'يرجى مراجعة بيانات المنشأة من الصفحة الشخصية.',
      state: 'قيد المراجعة',
      date: '14/5/2026',
    ),
  ];
}
