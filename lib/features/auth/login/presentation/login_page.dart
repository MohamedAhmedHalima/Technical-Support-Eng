import 'package:environment/shared/widgets/basic_text_field.dart';
import 'package:environment/app/di/service_locator.dart';
import 'package:environment/shared/widgets/basic_elevated_button.dart';
import 'package:environment/shared/widgets/basic_text.dart';
import 'package:environment/core/utils/app_validator.dart';
import 'package:environment/core/utils/navigator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:environment/shared/widgets/basic_password_text_field.dart';
import 'package:environment/shared/feedback/app_feedback_type.dart';
import 'package:environment/shared/feedback/app_snackbar.dart';
import 'package:environment/core/theme/app_colors.dart';
import 'package:environment/core/theme/app_fonts.dart';
import 'package:environment/core/theme/app_images.dart';
import 'package:environment/app/routing/routes.dart';
import 'package:environment/features/auth/login/logic/manual_sign_in_bloc/manual_sign_in_bloc.dart';

class LoginUi extends StatefulWidget {
  const LoginUi({super.key});

  @override
  State<LoginUi> createState() => _LoginUiState();
}

class _LoginUiState extends State<LoginUi> {
  final TextEditingController _userNameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsetsGeometry.all(20.r),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(height: 60.h),
                SvgPicture.asset(
                  AppImages.appLogo,
                  height: 170.h,
                  width: 175.w,
                ),
                SizedBox(height: 34.h),

                BasicText(
                  titleText: 'LOGIN.title',
                  maxLines: 2,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w400,
                  ),
                ),
                SizedBox(height: 23.h),
                BasicTextField(
                  textEditingController: _userNameController,
                  validation: (v) => AppValidator.validatorEmpty(v!, context),
                  title: 'LOGIN.userName',
                ),
                SizedBox(height: 10.h),
                BasicPasswordField(
                  validation: (v) => AppValidator.validatorEmpty(v!, context),
                  textEditingController: _passwordController,
                  title: 'LOGIN.password',
                ),
                SizedBox(height: 40.h),

                BlocProvider(
                  create: (_) => getIt<ManualSignInBloc>(),
                  child: BlocConsumer<ManualSignInBloc, ManualSignInState>(
                    listener: (context, state) {
                      if (state is ManualSignInSuccess) {
                        pushName(
                          context,
                          Routes.otpPage,
                          arguments: state.result,
                        );
                      } else if (state is ManualSignInFailed) {
                        AppSnackBar.show(
                          context,
                          type: AppFeedbackType.error,
                          message: state.error,
                        );
                      }
                    },
                    builder: (context, state) {
                      if (state is ManualSignInLoading) {
                        return const CircularProgressIndicator(
                          color: AppColors.primary,
                        );
                      } else {
                        return BasicElevatedButton(
                          buttonText: 'LOGIN.loginBTN',
                          textStyle: TextStyle(
                            fontFamily: AppFonts.family,
                            fontSize: 16.sp,
                            color: AppColors.white,
                            fontWeight: FontWeight.w700,
                            fontStyle: FontStyle.normal,
                          ),
                          onTap: () {
                            if (_formKey.currentState!.validate()) {
                              popAllAndPushName(context, Routes.basicBottomNavigationBar);

                            // context.read<ManualSignInBloc>().add(
                              //   ManualSignIn(
                              //     email: _userNameController.text,
                              //     password: _passwordController.text,
                              //     isRemember: true,
                              //   ),
                              // );
                            }
                          },
                        );
                      }
                    },
                  ),
                ),

                SizedBox(height: 20.h),

                BasicText(
                  titleText: 'LOGIN.developmentNotice',
                  maxLines: 2,
                  textAlign: TextAlign.center,
                  color: AppColors.red,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
