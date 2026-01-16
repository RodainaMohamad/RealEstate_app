import 'package:eqarat/presentation/constants/color.dart';
import 'package:eqarat/presentation/constants/string.dart';
import 'package:eqarat/presentation/screens/categoryScreen.dart';
import 'package:eqarat/presentation/widgets/categoryProperty.dart';
import 'package:eqarat/presentation/widgets/categoryTab.dart' show CategoryTab;
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _goToAddProperty() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const CategoryScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: SizedBox(
                height: 44,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  children: const [
                    CategoryTab(
                      title: AppStrings.apartments,
                      icon: Icons.apartment,
                      isSelected: true,
                    ),
                    SizedBox(width: 10),
                    CategoryTab(
                      title: AppStrings.villas,
                      icon: Icons.home_work,
                    ),
                    SizedBox(width: 10),
                    CategoryTab(
                      title: AppStrings.commercial,
                      icon: Icons.business,
                    ),
                    SizedBox(width: 10),
                    CategoryTab(title: AppStrings.land, icon: Icons.landscape),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                children: const [
                  Text(
                    "أحدث العقارات",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 12),
                  PropertyCard(),
                  SizedBox(height: 16),
                  PropertyCard(),
                ],
              ),
            ),
          ],
        ),
      ),

      bottomNavigationBar: BottomAppBar(
        shape: const CircularNotchedRectangle(),
        notchMargin: 8,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildNavItem(Icons.person, AppStrings.account),
              _buildNavItem(Icons.chat, AppStrings.chats),
              const SizedBox(width: 60),
              _buildNavItem(Icons.favorite_border, AppStrings.favorites),
              _buildNavItem(Icons.grid_view, AppStrings.ads),
            ],
          ),
        ),
      ),

      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,

      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.primary,
        elevation: 6,
        onPressed: _goToAddProperty,
        child: const Icon(Icons.add, size: 30),
      ),
    );
  }

  Widget _buildNavItem(IconData icon, String label) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 22, color: AppColors.textSecondary),
        Text(
          label,
          style: const TextStyle(fontSize: 10, color: AppColors.textSecondary),
        ),
      ],
    );
  }
}
