import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:environment/core/theme/app_fonts.dart';
import 'package:environment/core/theme/app_radius.dart';
import 'package:environment/features/home/presentation/home_page.dart';
import 'package:environment/features/profile/presentation/profile_page.dart';
import 'package:environment/features/schedule/presentation/schedule_page.dart';
import 'package:environment/features/tasks/presentation/tasks_page.dart';
import 'package:environment/shared/widgets/basic_text.dart';

import 'abb_bar.dart';

class BasicBottomNavigationBar extends StatefulWidget {
  const BasicBottomNavigationBar({super.key, this.appBar});
  final PreferredSizeWidget? appBar;

  @override
  State<BasicBottomNavigationBar> createState() =>
      _BasicBottomNavigationBarState();
}

class _BasicBottomNavigationBarState extends State<BasicBottomNavigationBar> {
  int _selectedIndex = 0;
  late final PageController _pageController;

  static const _destinations = [
    _NavigationDestination('BNavBar.Home', Icons.home_outlined, Icons.home),
    _NavigationDestination(
      'BNavBar.Tasks',
      Icons.assignment_outlined,
      Icons.assignment,
    ),
    _NavigationDestination(
      'BNavBar.Schedule',
      Icons.calendar_month_outlined,
      Icons.calendar_month,
    ),
    _NavigationDestination(
      'BNavBar.Account',
      Icons.account_circle_outlined,
      Icons.account_circle,
    ),
  ];

  static const _pages = [
    HomePage(),
    TasksPage(),
    SchedulePage(),
    ProfilePage(),
  ];

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _selectPage(int index) {
    if (index == _selectedIndex) return;
    setState(() => _selectedIndex = index);
    _pageController.jumpToPage(index);
  }

  @override
  Widget build(BuildContext context) {
     return Scaffold(
      appBar:
          widget.appBar ??
          MainAppBar(
            title: _destinations[_selectedIndex].labelKey,
          ),
      body: PageView(
        controller: _pageController,
        physics: const NeverScrollableScrollPhysics(),
        children: _pages,
      ),
      bottomNavigationBar: _buildBottomNavigation(context),
    );
  }

  Widget _buildBottomNavigation(BuildContext context ) {
    final colors = Theme.of(context).colorScheme;
    return SafeArea(
      top: false,
      child: Container(
        height:   94.w ,
        padding: EdgeInsets.symmetric(
          horizontal: 10.w,
          vertical:  9.w  ,
        ),
        decoration: BoxDecoration(
          color:  Theme.of(context).scaffoldBackgroundColor
               ,
          border: Border(top: BorderSide(color: colors.outline)),
        ),
        child: Row(
          children: List.generate(
            _destinations.length,
            (index) => Expanded(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal:  7.w  ),
                child: _NavigationItem(
                   destination: _destinations[index],
                  selected: _selectedIndex == index,
                  onTap: () => _selectPage(index),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _NavigationItem extends StatelessWidget {
  const _NavigationItem({
    required this.destination,
    required this.selected,
    required this.onTap,
  });

  final _NavigationDestination destination;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final color =   (selected ? colors.onPrimary : colors.onSurface);
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppRadius.medium.r),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: EdgeInsets.symmetric(vertical: 4.w  ),
        decoration: BoxDecoration(
          color: selected
              ? (  colors.primary  )
              : Colors.transparent,
          borderRadius: BorderRadius.circular(AppRadius.medium.r),
        ),
        child: SizedBox(
          height:  65.w  ,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                selected
                    ? destination.selectedIcon
                    : destination.icon,
                color: color,
                size:  29.r  ,
              ),
              SizedBox(height: 4.w ),
              BasicText(
                titleText: destination.labelKey,
                fontFamily:   null  ,
                fontSize:   17.sp  ,
                style:   const TextStyle(height: 1.2) ,
                fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                color: color,
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavigationDestination {
  const _NavigationDestination(this.labelKey, this.icon, this.selectedIcon);
  final String labelKey;
  final IconData icon;
  final IconData selectedIcon;
}
