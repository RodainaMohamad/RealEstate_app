import 'package:eqarat/data/mock/mock_properties.dart';
import 'package:eqarat/data/models/property_model.dart';

class HomeController {
  final List<String> categories = const [
    'apartment',
    'villa',
    'commercial',
    'land',
  ];

  int selectedIndex = 0;

  String get selectedCategory => categories[selectedIndex];

  List<Property> get filteredProperties {
    return mockProperties
        .where((p) => p.category == selectedCategory)
        .toList();
  }

  void selectCategory(int index) {
    if (index < 0 || index >= categories.length) return;
    selectedIndex = index;
  }
}