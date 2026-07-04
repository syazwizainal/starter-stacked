import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';
import 'package:uniconfess/ui/common/app_colors.dart';
import 'package:uniconfess/ui/views/home/home_view.dart';
import 'package:uniconfess/ui/views/communities/communities_view.dart';
import 'package:uniconfess/ui/views/activity/activity_view.dart';

import 'bottom_navbar_viewmodel.dart';

class BottomNavbarView extends StackedView<BottomNavbarViewModel> {
  const BottomNavbarView({Key? key}) : super(key: key);

  @override
  Widget builder(
    BuildContext context,
    BottomNavbarViewModel viewModel,
    Widget? child,
  ) {
    return Scaffold(
      backgroundColor: kcBackgroundColor,
      body: SafeArea(
        child: IndexedStack(
          index: viewModel.currentIndex,
          children: const [
            HomeView(),
            CommunitiesView(),
            ActivityView(),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          border: Border(
            top: BorderSide(
              color: Colors.white.withOpacity(0.08),
              width: 1.0,
            ),
          ),
        ),
        child: BottomNavigationBar(
          currentIndex: viewModel.currentIndex,
          onTap: viewModel.setIndex,
          backgroundColor: kcDarkGreyColor,
          selectedItemColor: kcPrimaryColor,
          unselectedItemColor: Colors.white.withOpacity(0.4),
          selectedLabelStyle: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.bold,
          ),
          unselectedLabelStyle: const TextStyle(
            fontSize: 12,
          ),
          showSelectedLabels: true,
          showUnselectedLabels: true,
          type: BottomNavigationBarType.fixed,
          items: const [
            BottomNavigationBarItem(
              icon: Padding(
                padding: EdgeInsets.only(bottom: 4.0),
                child: Icon(Icons.home_rounded),
              ),
              activeIcon: Padding(
                padding: EdgeInsets.only(bottom: 4.0),
                child: Icon(Icons.home_rounded, size: 28),
              ),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Padding(
                padding: EdgeInsets.only(bottom: 4.0),
                child: Icon(Icons.forum_rounded),
              ),
              activeIcon: Padding(
                padding: EdgeInsets.only(bottom: 4.0),
                child: Icon(Icons.forum_rounded, size: 28),
              ),
              label: 'Communities',
            ),
            BottomNavigationBarItem(
              icon: Padding(
                padding: EdgeInsets.only(bottom: 4.0),
                child: Icon(Icons.notifications_rounded),
              ),
              activeIcon: Padding(
                padding: EdgeInsets.only(bottom: 4.0),
                child: Icon(Icons.notifications_rounded, size: 28),
              ),
              label: 'Activity',
            ),
          ],
        ),
      ),
    );
  }

  @override
  BottomNavbarViewModel viewModelBuilder(
    BuildContext context,
  ) =>
      BottomNavbarViewModel();
}
