import 'package:eqarat/data/mock/mock_properties.dart';
import 'package:eqarat/data/models/property_model.dart';
import 'package:get/get.dart';

class HomeController extends GetxController {
  final List<String> categories = const [
    'apartment',
    'villa',
    'commercial',
    'land',
  ];

  var selectedIndex = 0.obs;

  String get selectedCategory => categories[selectedIndex.value];

  List<Property> get filteredProperties {
    return mockProperties.where((p) => p.category == selectedCategory).toList();
  }

  void selectCategory(int index) {
    if (index < 0 || index >= categories.length) return;
    selectedIndex.value = index;
  }
}
