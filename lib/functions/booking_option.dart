import 'package:car_rental_aaplication/carl_ist_homepage/screen_carList.dart';
import 'package:car_rental_aaplication/main.dart';
import 'package:car_rental_aaplication/model/carmodel.dart';
import 'package:flutter/material.dart';
import 'package:hive_flutter/adapters.dart';
// import:"collection/collection.dart";

class BookingOptions extends StatefulWidget {
  final String brand;
  final String price;
  final String buttonText;
  final Color buttonColor;
  final Color cardColor;
  final String carImage;

  const BookingOptions({
    Key? key,
    required this.brand,
    required this.price,
    required this.buttonText,
    required this.buttonColor,
    required this.cardColor,
    required this.carImage,
  }) : super(key: key);

  @override
  State<BookingOptions> createState() => _BookingOptionsState();
}

class _BookingOptionsState extends State<BookingOptions> {
  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 12,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      color: widget.cardColor,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 18),
        child: Row(
          children: [
            Text(
              widget.brand,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.white,
                fontSize: 16,
              ),
            ),
            const Spacer(),
            Text(
              widget.price,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.yellowAccent,
                fontSize: 16,
              ),
            ),
            const SizedBox(width: 12),
            ElevatedButton(
              onPressed: () {
                showBookingDialog(context, widget.brand, widget.carImage);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: widget.buttonColor,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: Text(widget.buttonText),
            ),
          ],
        ),
      ),
    );
  }
}

void showBookingDialog(BuildContext context, String carBrand, String carImage) {
  showDialog(
    context: context,
    builder: (context) => Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      backgroundColor: Colors.white,
      child: Container(
        padding: const EdgeInsets.all(20),
        constraints: const BoxConstraints(maxWidth: 350),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(
              'images/spashLogo.png',
              height: 200,
              width: 300,
            ),
            const SizedBox(height: 20),
            const Text(
              "Confirm Your Booking",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 12),
            const Text(
              "Are you sure you want to book this car now?",
              style: TextStyle(fontSize: 16, color: Colors.black54),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 25),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                OutlinedButton.icon(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  icon: const Icon(Icons.cancel, color: Colors.red),
                  label: const Text(
                    "Cancel",
                    style: TextStyle(color: Colors.red),
                  ),
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: Colors.red),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
                ElevatedButton.icon(
                  onPressed: (){
                    //Add car Function
                    addToCart(carBrand, carImage);
                   

                    Navigator.pop(context);
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Your booking is confirmed!'),
                        backgroundColor: Colors.green,
                      ),
                    );
                  },
                  icon: const Icon(Icons.check_circle_outline),
                  label: const Text("Confirm"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 12,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    ),
  );
}

void addToCart(String carBrand, String carImagePath) {
  final bookedCarsBox = Hive.box<Carmodel>('booked');

  // Add new booking
  bookedCarsBox.add(Carmodel(brand: carBrand, imagepath: carImagePath));

  // Count how many times this brand has been booked
  final count = bookedCarsBox.values.where((car) => car.brand == carBrand).length;

  print('$carBrand has been booked $count time(s)');
}