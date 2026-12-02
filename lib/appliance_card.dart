
import 'package:material_ui/material_ui.dart';
import 'appliance.dart';

class ApplianceCard extends StatelessWidget {
  final Appliance appliance;
  final VoidCallback onTap;
  final bool isSelected;

  const ApplianceCard({
    super.key,
    required this.appliance,
    required this.onTap,
    this.isSelected = false,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      margin: const EdgeInsets.symmetric(
        vertical: 7,
        horizontal: 12,
      ),
      color: isSelected
          ? Colors.blue.shade50
          : Colors.white,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            children: [
              // Appliance name
              Text(
                appliance.name,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 10),

              // Appliance picture
              SizedBox(
                height: 140,
                width: double.infinity,
                child: Image.asset(
                  appliance.imagePath,
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) {
                    return Icon(
                      appliance.icon,
                      size: 75,
                      color: Colors.blue,
                    );
                  },
                ),
              ),

              const SizedBox(height: 8),

              // Selection indicator
              Icon(
                isSelected
                    ? Icons.check_circle
                    : Icons.arrow_forward_ios,
                color: Colors.blue,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
