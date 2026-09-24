import 'package:easy_localization/easy_localization.dart';
import 'package:environment/shared/widgets/basic_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:environment/core/config/app_config.dart';
import 'package:environment/core/storage/cache_helper.dart';
import 'package:environment/core/theme/app_colors.dart';
import 'package:environment/core/theme/app_fonts.dart';
import 'package:environment/core/theme/app_images.dart';
import 'package:environment/core/utils/navigator.dart';
import 'package:environment/app/routing/routes.dart';

import 'package:environment/features/home/presentation/home_page.dart';
import 'package:environment/features/more/presentation/more_page.dart';
import 'package:environment/features/profile/presentation/profile_page.dart';
import 'package:environment/features/tasks/presentation/tasks_page.dart';

import '../../features/reports/presentation/report_page.dart';

class BasicBottomNavigationBar extends StatefulWidget {
  final PreferredSizeWidget? appBar;

  const BasicBottomNavigationBar({super.key, this.appBar});

  @override
  State<BasicBottomNavigationBar> createState() =>
      _BasicBottomNavigationBarState();
}

class _BasicBottomNavigationBarState extends State<BasicBottomNavigationBar> {
  int _selectedIndex = 0;

  late final List<Widget> _widgetOptions;
  late final List<String> _widgetTitleKeys;

  TextStyle get optionStyle => TextStyle(
    fontFamily: AppFonts.family,
    fontSize: 12.sp,
    fontWeight: FontWeight.w400,
    fontStyle: FontStyle.normal,
  );

  @override
  void initState() {
    super.initState();

    _widgetOptions = <Widget>[
      HomePage(),
      TasksPage(),
      ReportPage(),
      ProfilePage(),
      MorePage(),
    ];

    _widgetTitleKeys = <String>[
      'BNavBar.Home',
      'BNavBar.Tasks',
      'BNavBar.Report',
      'BNavBar.Profile',
      'BNavBar.More',
    ];
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  ColorFiltered _buildIcon({
    String? assetPath,
    IconData? icon,
    required bool isSelected,
  }) {
    return ColorFiltered(
      colorFilter: ColorFilter.mode(
        isSelected ? AppColors.primaryColor : AppColors.hintColor,
        BlendMode.srcIn,
      ),
      child: assetPath != null
          ? SvgPicture.asset(assetPath, height: 24.r, width: 24.r)
          : Icon(icon, size: 40.r),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: widget.appBar ?? mainAppBar(context),
      body: IndexedStack(index: _selectedIndex, children: _widgetOptions),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: AppColors.white,
        type: BottomNavigationBarType.fixed,
        selectedLabelStyle: optionStyle,
        unselectedLabelStyle: optionStyle,
        items: <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: _buildIcon(
              icon: Icons.home_filled,
              isSelected: _selectedIndex == 0,
            ),
            label: _widgetTitleKeys[0].tr(),
          ),
          BottomNavigationBarItem(
            icon: _buildIcon(icon: Icons.list, isSelected: _selectedIndex == 1),
            label: _widgetTitleKeys[1].tr(),
          ),
          BottomNavigationBarItem(
            icon: _buildIcon(
              icon: Icons.error_outline,
              isSelected: _selectedIndex == 2,
            ),
            label: _widgetTitleKeys[2].tr(),
          ),
          BottomNavigationBarItem(
            icon: _buildIcon(
              icon: Icons.person_2_rounded,
              isSelected: _selectedIndex == 3,
            ),
            label: _widgetTitleKeys[3].tr(),
          ),
          BottomNavigationBarItem(
            icon: _buildIcon(
              icon: Icons.more_horiz_outlined,
              isSelected: _selectedIndex == 4,
            ),
            label: _widgetTitleKeys[4].tr(),
          ),
        ],
        unselectedItemColor: AppColors.hintColor,
        selectedItemColor: AppColors.primaryColor,
        unselectedFontSize: 0,
        selectedFontSize: 0,
        iconSize: 30,
        currentIndex: _selectedIndex,
        selectedIconTheme: const IconThemeData(color: AppColors.primaryColor),
        unselectedIconTheme: const IconThemeData(color: AppColors.hintColor),
        onTap: _onItemTapped,
      ),
    );
  }

  PreferredSizeWidget mainAppBar(BuildContext context) {
    return PreferredSize(
      preferredSize: Size.fromHeight(90.h),
      child: ValueListenableBuilder<bool>(
        valueListenable: CacheHelper.isDarkNot,
        builder: (BuildContext context, bool isDark, Widget? child) {
          return AppBar(
            toolbarHeight: 90.h,
            flexibleSpace: Container(
              decoration: BoxDecoration(
                color: !isDark ? AppColors.primaryColor : null,
              ),
            ),
            centerTitle: true,
            title: Row(
              children: [
                Column(
                  children: [
                    SvgPicture.asset(
                      AppImages.appLogo,
                      colorFilter: const ColorFilter.mode(
                        AppColors.white,
                        BlendMode.srcIn,
                      ),
                      width: 44.r,
                      height: 44.r,
                    ),
                    BasicText(
                      titleText: AppConfig.appName,
                      color: AppColors.white,
                    ),
                  ],
                ),

                Expanded(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      BasicText(
                        titleText: _widgetTitleKeys[_selectedIndex].tr(),
                        color: AppColors.white,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            actions: [
              Row(
                children: [
                  SizedBox(width: 6.w),
                  InkWell(
                    onTap: () => pushName(context, Routes.searchPage),
                    child: Icon(
                      Icons.search,
                      size: 40.r,
                      color: AppColors.white,
                    ),
                  ),
                  SizedBox(width: 14.w),
                ],
              ),
            ],
          );
        },
      ),
    );
  }
}
