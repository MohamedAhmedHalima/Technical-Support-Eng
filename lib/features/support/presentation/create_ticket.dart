import 'package:environment/shared/widgets/basic_text_field.dart';
import 'package:environment/shared/widgets/basic_elevated_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:environment/shared/widgets/basic_text.dart';
import 'package:environment/shared/widgets/dropdown_list.dart';
import 'package:environment/shared/widgets/app_bar.dart';

class CreateTicket extends StatefulWidget {
  const CreateTicket({super.key});

  @override
  State<CreateTicket> createState() => _CreateTicketState();
}

class _CreateTicketState extends State<CreateTicket> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: secondAppBar(title: "انشاء تذكرة", context: context),
      body: Padding(
        padding:   EdgeInsets.all(20.0.r),
        child: Column(
          children: [

            Padding(
              padding: EdgeInsets.symmetric(horizontal: 30.w, vertical: 10.h),
              child: BasicText(
                titleText:
                "يمكنك انشاء تذكرة مع الدعم الفنى بالتحديات التى تواجهك .",
                overflow: TextOverflow.visible,
                fontSize: 11.sp,
                textAlign: TextAlign.center,
              ),
            ),
            SizedBox(height: 35.h),


            CustomDropdown<String>(list: [],dBTitle: "المنطقة",  selectedIndex: (List<int> p1) {  }, itemLabel: (String value)=>value ,),
            SizedBox(height: 8.h,),
            BasicTextField(
              title: "العنوان",
            ),
            SizedBox(height: 8.h,),
            BasicTextField(
              title: "التفاصيل",
              minLines: 4,
              maxLines: 6,
            ),
            SizedBox(height: 50.h,),
            BasicElevatedButton(onTap: (){}, buttonText: "ارسال",)
          ],
        ),
      ),
    );
  }
}
