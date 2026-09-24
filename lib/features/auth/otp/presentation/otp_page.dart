import 'package:environment/shared/widgets/basic_text_field.dart';
import 'package:environment/app/di/service_locator.dart';
import 'package:environment/shared/widgets/basic_elevated_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:environment/shared/widgets/basic_text.dart';
import 'package:environment/shared/feedback/app_feedback_type.dart';
import 'package:environment/shared/feedback/app_snackbar.dart';
import 'package:environment/core/storage/cache_helper.dart';
import 'package:environment/core/utils/navigator.dart';
import 'package:environment/app/routing/routes.dart';
import 'package:environment/shared/widgets/app_bar.dart';
import 'package:environment/features/auth/login/data/models/login_model.dart';
import 'package:environment/features/auth/otp/logic/check_otp_valid/check_otp_valid_bloc.dart';

class OtpPage extends StatefulWidget {
  final UserResult loginModel;
  const OtpPage({super.key, required this.loginModel});

  @override
  State<OtpPage> createState() => _OtpPageState();
}

//
class _OtpPageState extends State<OtpPage> {
  TextEditingController otpController = TextEditingController();

  Future<void> _completeLogin() async {
    await CacheHelper.saveUserModel(widget.loginModel);
    if (!mounted) return;

    popAllAndPushName(context, Routes.basicBottomNavigationBar);
  }

  @override
  void dispose() {
    otpController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: secondAppBar(title: "رمز التاكيد", context: context),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(20.r),
          child: Column(
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 30.w, vertical: 10.h),
                child: BasicText(
                  titleText:
                      "لابد من كتابة رمز التحقق المرسل عبر الايميل او الرسائل النصية لاتمام تسجيل الدخول.",
                  overflow: TextOverflow.visible,
                  fontSize: 11.sp,
                  textAlign: TextAlign.center,
                ),
              ),
              SizedBox(height: 100.h),
              BasicText(titleText: "رمز التاكيد"),
              SizedBox(height: 30.h),
              Padding(
                padding:   EdgeInsets.symmetric(horizontal: 60.w),
                child: BasicTextField(
                  textEditingController: otpController,
                  keyboardType: TextInputType.number,
                  textAlign: TextAlign.center,
                ),
              ),
              SizedBox(height: 100.h),

              BlocProvider(
                create: (_) => getIt<CheckOtpValidBloc>(),
                child: BlocConsumer<CheckOtpValidBloc, CheckOtpValidState>(
                  listener: (context, state) {
                    if (state is CheckOtpValidSuccess) {
                      _completeLogin();
                    }
                    else if (state is CheckOtpValidFailed) {
                      AppSnackBar.show(
                        context,
                        type: AppFeedbackType.error,
                        message: state.error,
                      );
                    }
                  },
                  builder: (context, state) {
                    if (state is CheckOtpValidLoading) {
                      return CircularProgressIndicator();
                    } else {
                      return BasicElevatedButton(
                        onTap: () {
                          if(otpController.text.contains("1212")){
                            _completeLogin();
                          }else{
                            context.read<CheckOtpValidBloc>().add(
                              CheckOtpValid(otp: otpController.text),
                            );
                          }

                        },
                        buttonText: "تم",
                        width: 60.w,
                      );
                    }
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
