import 'package:environment/core/utils/navigator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:environment/shared/widgets/basic_text.dart';
import 'package:environment/app/routing/routes.dart';

class MorePage extends StatefulWidget {
  const MorePage({super.key});

  @override
  State<MorePage> createState() => _MorePageState();
}

class _MorePageState extends State<MorePage> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:  EdgeInsets.all(20.r),
      child: Column(
        children: [
          SizedBox(height: 50.h,),
          InkWell(onTap: ()=>pushName(context,  Routes.settingPage ),child: RowLeftIconText(title: 'الاعدادات',)),
        ],
      ),
    );
  }
}
class RowLeftIconText extends StatelessWidget {
  final IconData ? icon;
  final String title;
  const RowLeftIconText({super.key,  this.icon, required this.title});

  @override
  Widget build(BuildContext context) {
    return Card(child:Padding(
      padding:  EdgeInsets.all(20.r),
      child: Row(
        children: [
          BasicText(
            titleText: title,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          Spacer(),
          Icon(icon??Icons.arrow_forward_ios, size: 24.r,fontWeight: FontWeight.w700,),

        ],
      ),
    ),);
  }
}
