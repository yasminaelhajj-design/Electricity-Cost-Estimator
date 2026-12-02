
import 'package:material_ui/material_ui.dart';
class Appliance {
  final String name;
  final String imagePath;
  final IconData icon;

  const Appliance({
    required this.name,
    required this.imagePath,
    required this.icon,
  });

  static const List<Appliance> all = [
    Appliance(
      name: 'Refrigerator',
      imagePath: 'lib/assets/images/refrigerator.jpg',
      icon: Icons.kitchen,
    ),
    Appliance(
      name: 'Washing Machine',
      imagePath: 'lib/assets/images/washingmachine.jpg',
      icon: Icons.local_laundry_service,
    ),
    Appliance(
      name: 'Air Conditioner',
      imagePath: 'lib/assets/images/airconditioner.jpg',
      icon: Icons.ac_unit,
    ),
    Appliance(
      name: 'Heater',
      imagePath: 'lib/assets/images/heater.jpg',
      icon: Icons.whatshot,
    ),
    Appliance(
      name: 'TV',
      imagePath: 'lib/assets/images/tv.jpg',
      icon: Icons.tv,
    ),
    Appliance(
      name: 'Others',
      imagePath: 'lib/assets/images/other.jpg',
      icon: Icons.devices_other,
    ),
  ];
}