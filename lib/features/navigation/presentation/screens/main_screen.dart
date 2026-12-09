
import 'package:cipherlab/features/history/presentation/screens/history_screen.dart';
import 'package:cipherlab/features/home/presentation/screens/home_screen.dart';
import 'package:cipherlab/features/learn/presentation/screens/learn_screen.dart';
import 'package:flutter/material.dart';
import 'package:cipherlab/core/themes/app_colors.dart';
import 'package:cipherlab/core/themes/app_styles.dart';
import 'package:google_nav_bar/google_nav_bar.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  MainScreenState createState() {
    return MainScreenState();
  }
}

class MainScreenState extends State<MainScreen> {
  int selectedIndex = 0;

  late final List<Widget> screens = [
    HomeScreen(),
    LearnScreen(
      onBackToLab: () {
        setState(() {
          selectedIndex = 0;
        });
      },
    ),
    HistoryScreen(
      onBackToLab: () {
        setState(() {
          selectedIndex = 0;
        });
      },
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          IndexedStack(
            index: selectedIndex,
            children: screens,
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: SafeArea(
              child: Container(
                margin: EdgeInsets.symmetric(
                  horizontal: 30,
                  vertical: 5,
                ),
                padding: EdgeInsets.symmetric(
                  horizontal: 25,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: Colors.white10,
                  borderRadius: BorderRadius.circular(50),
                  border: Border.all(
                    color: AppColors.borderClr,
                    width: 2,
                  ),
                ),
                child: GNav(
                  selectedIndex: selectedIndex,
                  onTabChange: (index) {
                    setState(() {
                      selectedIndex = index;
                    });
                  },
                  gap: 10,
                  tabBackgroundColor: AppColors.primaryClr,
                  padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  tabs: [
                    GButton(
                      icon: Icons.grid_view,
                      text: 'Lab',
                      textStyle: AppStyles.style14Bold.copyWith(
                        color: AppColors.onPrimaryClr,
                      ),
                    ),
                    GButton(
                      icon: Icons.menu_book,
                      text: 'Learn',
                      textStyle: AppStyles.style14Bold.copyWith(
                        color: AppColors.onPrimaryClr,
                      ),
                    ),
                    GButton(
                      icon: Icons.history,
                      text: 'History',
                      textStyle: AppStyles.style14Bold.copyWith(
                        color: AppColors.onPrimaryClr,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}