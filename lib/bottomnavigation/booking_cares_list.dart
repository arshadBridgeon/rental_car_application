import 'package:car_rental_aaplication/model/carmodel.dart';
import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

class BookingList extends StatefulWidget {
  const BookingList({super.key});

  @override
  State<BookingList> createState() => _BookingListState();
}

class _BookingListState extends State<BookingList> {
  void deleteData(BuildContext context, int index) {
    final mybox = Hive.box<Carmodel>('booked');
    showDialog(
      context: context,
      builder:
          (context) => AlertDialog(
            title: const Text('Confirm Deletion'),
            content: const Text(
              'Are you sure you want to delete this car from your bookings?',
            ),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.of(context).pop();
                },

                child: const Text('No', style: TextStyle(color: Colors.black)),
              ),
              TextButton(
                onPressed: () {
                  mybox.deleteAt(index);
                  Navigator.of(context).pop();
                },

                child: const Text('Yes', style: TextStyle(color: Colors.red)),
              ),
              TextButton(
                onPressed: () {
                  final mybox = Hive.box<Carmodel>('booked');


                  // Get the grouped map again
                  final Map<String, List<Carmodel>> grouped = {};
                  for (var car in mybox.values) {
                    grouped.putIfAbsent(car.brand, () => []).add(car);
                  }

                  // Get the selected brand using the index
                  final brandToDelete = grouped.keys.elementAt(index);

                  // Collect keys (indexes  in Hive box) for all cars of that brand
                  final keysToDelete =
                      mybox.keys.where((key) {
                        final car = mybox.get(key);
                        return car?.brand == brandToDelete;
                      }).toList();

                  // Delete each entry
                  for (var key in keysToDelete) {
                    mybox.delete(key);
                  }
              
                  Navigator.pop(context); // Close the dialog
                },
                child: const Text('All', style: TextStyle(color: Colors.red)),
              ),
            ],
          ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Booking Cars',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF2C5364), Color(0xFF0F2027)],
            ),
          ),
        ),
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF2C5364), Color.fromARGB(255, 111, 127, 134)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: ValueListenableBuilder(
          valueListenable: Hive.box<Carmodel>('booked').listenable(),
          builder: (context, Box<Carmodel> box, _) {
            if (box.values.isEmpty) {
              return const Center(
                child: Text(
                  "No cars booked yet.",
                  style: TextStyle(fontSize: 18),
                ),
              );
            }

            // Group by brand and count
            final Map<String, List<Carmodel>> grouped = {};
            for (var car in box.values) {
              grouped.putIfAbsent(car.brand, () => []).add(car);
            }

            return ListView.builder(
              itemCount: grouped.length,
              itemBuilder: (context, index) {
                final brand = grouped.keys.elementAt(index);
                final carList = grouped[brand]!;
                final car = carList.last;
                return Card(
                  margin: const EdgeInsets.symmetric(
                    vertical: 8.0,
                    horizontal: 12,
                  ),
                  color: Colors.blueGrey[200],
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 5,
                  child: ListTile(
                    contentPadding: const EdgeInsets.all(10.0),
                    leading: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.asset(
                        car.imagepath,
                        width: 100,
                        height: 100,
                        fit: BoxFit.cover,
                      ),
                    ),
                    title: Text(
                      '${car.brand} - Booked ${carList.length}',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    trailing: IconButton(
                      onPressed: () {
                        deleteData(context, index);
                      },
                      icon: const Icon(
                        Icons.delete,
                        color: Color.fromARGB(255, 223, 111, 103),
                      ),
                    ),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}


