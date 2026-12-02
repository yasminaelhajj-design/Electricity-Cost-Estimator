
import 'package:material_ui/material_ui.dart';
import 'appliance.dart';
import 'result_screen.dart';

class Home extends StatefulWidget {
  final String userName;
  final Appliance appliance;

  const Home({
    super.key,
    required this.userName,
    required this.appliance,
  });

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final powerController = TextEditingController();
  final hoursController = TextEditingController();
  final daysController = TextEditingController(text: '30');
  final usdRateController = TextEditingController();
  final lbpRateController = TextEditingController();

  Widget buildInputField(
      String label,
      TextEditingController controller,
      ) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: TextField(
        controller: controller,
        keyboardType: const TextInputType.numberWithOptions(
          decimal: true,
        ),
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
        ),
      ),
    );
  }

  void calculateResults() {
    double? power = double.tryParse(powerController.text);
    double? hours = double.tryParse(hoursController.text);
    double? days = double.tryParse(daysController.text);
    double? usdRate = double.tryParse(usdRateController.text);
    double? lbpRate = double.tryParse(lbpRateController.text);

    if (power == null ||
        hours == null ||
        days == null ||
        usdRate == null ||
        lbpRate == null ||
        power <= 0 ||
        hours <= 0 ||
        hours > 24 ||
        days <= 0 ||
        days > 31 ||
        usdRate < 0 ||
        lbpRate < 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter valid electricity details.'),
        ),
      );
      return;
    }

    double energy = (power * hours * days) / 1000;
    double costUSD = energy * usdRate;
    double costLBP = energy * lbpRate;

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ResultScreen(
          applianceName: widget.appliance.name,
          energy: energy,
          costUSD: costUSD,
          costLBP: costLBP,
          days: days,
        ),
      ),
    );
  }

  @override
  void dispose() {
    powerController.dispose();
    hoursController.dispose();
    daysController.dispose();
    usdRateController.dispose();
    lbpRateController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Electricity Details'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Hello, ${widget.userName}!',
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 15),

            Text(
              'Enter details for ${widget.appliance.name}',
              style: const TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 20),

            buildInputField(
              'Power (Watts)',
              powerController,
            ),
            buildInputField(
              'Hours used per day',
              hoursController,
            ),
            buildInputField(
              'Number of days (maximum 31)',
              daysController,
            ),
            buildInputField(
              'Electricity rate per kWh (USD)',
              usdRateController,
            ),
            buildInputField(
              'Electricity rate per kWh (LBP)',
              lbpRateController,
            ),

            const SizedBox(height: 20),

            SizedBox(
              height: 50,
              child: ElevatedButton(
                onPressed: calculateResults,
                child: const Text(
                  'View Results',
                  style: TextStyle(fontSize: 18),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}