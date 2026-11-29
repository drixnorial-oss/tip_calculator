
import 'package:material_ui/material_ui.dart';

void main() => runApp(const TipApp());

class TipApp extends StatelessWidget {
  const TipApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Tip Calculator',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue,
        ),
        useMaterial3: true,
      ),
      home: const TipPage(),
    );
  }
}

// Parse the bill amount
double? parseBill(String input) {
  return double.tryParse(input.trim());
}

// Calculate tip and total
({double tip, double total}) computeTip(
    double bill, int percent) {
  final tip = bill * percent / 100;
  return (tip: tip, total: bill + tip);
}

class TipPage extends StatefulWidget {
  const TipPage({super.key});

  @override
  State<TipPage> createState() => _TipPageState();
}

class _TipPageState extends State<TipPage> {
  // Text controller and selected percentage
  final TextEditingController billController =
      TextEditingController();

  int selectedPercent = 15;

  @override
  void dispose() {
    billController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bill = parseBill(billController.text);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Tip Calculator'),
        centerTitle: true,
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Enter Bill Amount',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            TextField(
              controller: billController,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: const InputDecoration(
                labelText: 'Bill Amount',
                hintText: 'Enter amount',
                prefixIcon: Icon(Icons.money),
                border: OutlineInputBorder(),
              ),
              onChanged: (value) {
                setState(() {});
              },
            ),

            const SizedBox(height: 30),

            const Text(
              'Select Tip Percentage',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            Wrap(
              alignment: WrapAlignment.spaceEvenly,
              spacing: 10,
              children: [10, 15, 20].map((percent) {
                return ChoiceChip(
                  label: Text('$percent%'),
                  selected: selectedPercent == percent,
                  onSelected: (selected) {
                    setState(() {
                      selectedPercent = percent;
                    });
                  },
                );
              }).toList(),
            ),

            const SizedBox(height: 35),

            if (bill == null || bill < 0)
              const Center(
                child: Text(
                  'Enter a valid amount',
                  style: TextStyle(
                    fontSize: 18,
                    color: Colors.red,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              )
            else
              Builder(
                builder: (context) {
                  final result = computeTip(
                    bill,
                    selectedPercent,
                  );

                  return Card(
                    elevation: 3,
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        children: [
                          const Text(
                            'Tip Amount',
                            style: TextStyle(fontSize: 18),
                          ),

                          const SizedBox(height: 8),

                          Text(
                            result.tip.toStringAsFixed(2),
                            style: const TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                              color: Colors.blue,
                            ),
                          ),

                          const Divider(height: 35),

                          const Text(
                            'Total Amount',
                            style: TextStyle(fontSize: 18),
                          ),

                          const SizedBox(height: 8),

                          Text(
                            result.total.toStringAsFixed(2),
                            style: const TextStyle(
                              fontSize: 32,
                              fontWeight: FontWeight.bold,
                              color: Colors.green,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
          ],
        ),
      ),
    );
  }
}
