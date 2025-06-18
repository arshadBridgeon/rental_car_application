import 'package:car_rental_aaplication/model/carmodel.dart';
import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:hive_flutter/hive_flutter.dart';

class ChartPage extends StatefulWidget {
  const ChartPage({super.key});

  @override
  State<ChartPage> createState() => _ChartPageState();
}

class _ChartPageState extends State<ChartPage> {
  Map<String, int> brandCounts = {};

  @override
  void initState() {
    super.initState();
    _loadChartData();
  }

void _loadChartData() {
  final box = Hive.box<Carmodel>('booked');
  final Map<String, int> tempCounts = {};

  for (int i = 0; i < box.length; i++) {
    final car = box.getAt(i);
    if (car != null) {
      final brand = car.brand;
      tempCounts[brand] = (tempCounts[brand] ?? 0) + 1;
    }
  }

  setState(() {
    brandCounts = tempCounts;
  });
}


  @override
  Widget build(BuildContext context) {
    final total = brandCounts.values.fold(0, (a, b) => a + b);

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Pie Chart",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF2C5364), Color(0xFF0F2027)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF2C5364), Color(0xFF0F2027)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Center(
          child: brandCounts.isEmpty
              ? const Text(
                  "No bookings yet",
                  style: TextStyle(color: Colors.white, fontSize: 18),
                )
              : Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      'Car Booking Distribution',
                      style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.white),
                    ),
                    const SizedBox(height: 20),
                    SizedBox(
                      width: 350,
                      height: 350,
                      child: PieChart(
                        PieChartData(
                          centerSpaceRadius: 90,
                          sectionsSpace: 3,
                          sections: brandCounts.entries.map((entry) {
                            final percent =
                                ((entry.value / total) * 100).toStringAsFixed(1);
                            return PieChartSectionData(
                              color: getColorForBrand(entry.key),
                              value: entry.value.toDouble(),
                              title: '$percent %',
                              radius: 80,
                              titleStyle: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold),
                            );
                          }).toList(),
                        ),
                      ),
                    ),
                    const SizedBox(height: 30),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8.0),
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            buildLegendItem(Colors.cyan, 'Jimny'),
                            buildLegendItem(Colors.brown, 'Mercedes'),
                            buildLegendItem(Colors.indigo, 'Bently'),
                            buildLegendItem(Colors.amber, 'Mini'),
                            buildLegendItem(Colors.pink, 'Thar'),
                            buildLegendItem(
                                const Color.fromARGB(255, 110, 150, 0), 'BMW 5'),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
        ),
      ),
    );
  }

  Color getColorForBrand(String brand) {
    final Map<String, Color> brandColorMap = {
      'bmw 5 series': const Color.fromARGB(255, 110, 150, 0),
      'Mini Cooper': Colors.amber,
      'Thar Rox 4*4': Colors.pink,
      'Bently': Colors.indigo,
      'Maruti Suzuki Jimny': Colors.cyan,
      'Mercedes_Benz': Colors.brown,
    };

    if (brandColorMap.containsKey(brand)) {
      return brandColorMap[brand]!;
    }

    final List<Color> fallbackColors = [
      Colors.cyan,
      Colors.brown,
      Colors.indigo,
      Colors.amber,
      Colors.pink,
      const Color.fromARGB(255, 110, 150, 0),
    ];

    return fallbackColors[brand.hashCode % fallbackColors.length];
  }

  Widget buildLegendItem(Color color, String label) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15.0),
      child: Column(
        children: [
          CircleAvatar(
            backgroundColor: color,
            radius: 10,
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: const TextStyle(color: Colors.white, fontSize: 12),
          ),
        ],
      ),
    );
  }
}
