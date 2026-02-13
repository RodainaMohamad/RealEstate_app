import 'package:eqarat/controllers/home_controller.dart';
import 'package:eqarat/controllers/language_controller.dart';
import 'package:eqarat/localization/app_localizations.dart';
import 'package:get/get.dart';
import 'package:eqarat/presentation/constants/color.dart';
import 'package:eqarat/presentation/screens/categoryScreen.dart';
import 'package:eqarat/presentation/widgets/categoryProperty.dart';
import 'package:eqarat/presentation/widgets/categoryTab.dart' show CategoryTab;
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  void _goToAddProperty(BuildContext context) {
    //Get.push();
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const CategoryScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    final HomeController controller = Get.find();
    final LanguageController languageController = Get.find();

    final categories = [
      {'key': 'apartments', 'icon': Icons.apartment},
      {'key': 'villas', 'icon': Icons.home_work},
      {'key': 'commercial', 'icon': Icons.business},
      {'key': 'land', 'icon': Icons.landscape},
    ];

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
                  children: List.generate(categories.length, (index) {
                    final item = categories[index];
                    return Padding(
                      padding: const EdgeInsetsDirectional.only(end: 10),
                      child: Obx(
                        () => CategoryTab(
                          title: t.t(item['key'] as String),
                          icon: item['icon'] as IconData,
                          isSelected: controller.selectedIndex.value == index,
                          onTap: () {
                            controller.selectCategory(index);
                          },
                        ),
                      ),
                    );
                  }),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    t.t('latest_properties'),
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Row(
                    children: [
                      Text(
                        t.t('english'),
                        style: TextStyle(color: AppColors.textSecondary),
                      ),
                      Switch(
                        value: Get.locale?.languageCode == 'ar',
                        onChanged: (_) => languageController.toggleLanguage(),
                      ),
                      Text(
                        t.t('arabic'),
                        style: TextStyle(color: AppColors.textSecondary),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Expanded(
              //listview is preferrable than for loop in performance it shows elements as scrolled
              //pagination is how to show the data (architecture)
              //code feedback tomorrow don't forget
              child: Obx(() {
                final properties = controller.filteredProperties;
                return ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: properties.length,
                  itemBuilder: (context, index) {
                    final property = properties[index];
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 16),
                      child: PropertyCard(property: property),
                    );
                  },
                );
              }),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomAppBar(
        //don't make it static=task!!!!!
        shape: const CircularNotchedRectangle(),
        notchMargin: 8,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildNavItem(Icons.person, t.t('account')),
              _buildNavItem(Icons.chat, t.t('chats')),
              const SizedBox(width: 60),
              _buildNavItem(Icons.favorite_border, t.t('favorites')),
              _buildNavItem(Icons.grid_view, t.t('ads')),
            ],
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.primary,
        elevation: 6,
        onPressed: () => _goToAddProperty(context),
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
