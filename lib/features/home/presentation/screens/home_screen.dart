
import 'package:cipherlab/features/home/presentation/widgets/category_section.dart';
import 'package:cipherlab/features/home/presentation/widgets/featured_lab_card.dart';
import 'package:cipherlab/features/home/presentation/widgets/home_header.dart';
import 'package:cipherlab/features/home/presentation/widgets/search_field.dart';
import 'package:flutter/material.dart';


class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  HomeScreenState createState() {
    return HomeScreenState();
  }
}

class HomeScreenState extends State<HomeScreen> {
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      HomeHeader(),
                      SizedBox(height: 18),
                      SearchField(),
                      SizedBox(height: 16),
                      FeaturedLabCard(),
                      SizedBox(height: 18),
                      CategorySection(),
                      SizedBox(height: 80),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}