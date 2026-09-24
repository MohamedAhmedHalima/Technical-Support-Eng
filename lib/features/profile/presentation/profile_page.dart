import 'package:environment/core/storage/cache_helper.dart';
import 'package:environment/core/utils/navigator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:environment/shared/widgets/basic_text.dart';
import 'package:environment/core/theme/app_colors.dart';
import 'package:environment/app/routing/routes.dart';
import 'package:environment/features/more/presentation/more_page.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(20.r),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Card(
            child: Padding(
              padding: EdgeInsets.all(20.0.r),
              child: Column(
                children: [
                  RowTextText(
                    title: "الاسم",
                    text: CacheHelper.userModel?.fullname ?? "",
                  ),
                  Divider(),
                  RowTextText(
                    title: "الايميل",
                    text: CacheHelper.userModel?.user?.email ?? "",
                  ),
                  Divider(),
                  RowTextText(
                    title: "اسم المستخدم",
                    text: CacheHelper.userModel?.user?.userName ?? "",
                  ),
                  Divider(),
                  RowTextText(title: "نوع الحساب", text: "مفتش"),
                  Divider(),
                  RowTextText(
                    title: "رقم  الجوال",
                    text: CacheHelper.userModel?.user?.mobileNumber ?? "",
                  ),
                  // Divider(),
                  // RowTextText(title:"المنطقة" ,text:"الرياض" ,),
                  // Divider(),
                  // RowTextText(title:"نوع العقد" ,text:"الرياض" ,),
                ],
              ),
            ),
          ),
          SizedBox(height: 20.h),
          InkWell(
            onTap: () {
              pushName(context, Routes.engazatyPage);
            },
            child: RowLeftIconText(title: 'انجازاتى'),
          ),
        ],
      ),
    );
  }
}

class RowTextText extends StatelessWidget {
  final String title;
  final String text;
  final Widget? icon;
  const RowTextText({
    super.key,
    required this.title,
    this.icon,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        BasicText(titleText: title, color: AppColors.secondHintColor),
        SizedBox(width: 5.w),
        Expanded(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Expanded(
                child: Center(
                  child: BasicText(
                    titleText: text,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                    maxLines: 3,
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            ],
          ),
        ),
        if (icon != null) ...[SizedBox(width: 5.w), icon!],
      ],
    );
  }
}
