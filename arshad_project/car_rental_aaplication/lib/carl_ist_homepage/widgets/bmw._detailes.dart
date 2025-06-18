import 'package:car_rental_aaplication/functions/booking_option.dart';
import 'package:car_rental_aaplication/main.dart';
import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/hive_flutter.dart';

class BMWdetailes extends StatefulWidget {
  @override
  State<BMWdetailes> createState() => _BMWdetailesState();
}

class _BMWdetailesState extends State<BMWdetailes> {
  
  bool pressed = false;
  
  final List<String> carImages = [
    'images/bmw1.avif',
    'images/bmw2.avif',
    'images/bmw3.avif',
  ];

  @override
  void initState(){
    super.initState();
   
    getFavourite();
  }
final bookingBox = Hive.box(favoritekey);
  void getFavourite() {
    setState(() {
      pressed = bookingBox.get(favoritekey) ?? false;
    });
  }

  void toggleFavourite() {
    setState(() {
      pressed = !pressed;
      bookingBox.put(favoritekey, pressed);
    });

    
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
        title: const Text(
          'Book & Conform Instantly',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ImageCarousel(),
            const SizedBox(height: 16),
            CarInfo(),
            const SizedBox(height: 16),
            DateInfo(),
            const SizedBox(height: 20),
            BookingOptions(
              brand: "BMW 5 Series",
              price: "₹ 3,478",
              buttonText: "Book Now",
              buttonColor: Colors.green[500]!,
              cardColor: Colors.blueGrey[800]!,
              carImage: carImages.first, 
            ),
            const SizedBox(height: 30),
            FavoriteSection(),
            const SizedBox(height: 30),
            const Center(
              child: Text(
                "(INR) per day, including taxes & Fee",
                style: TextStyle(color: Colors.grey, fontSize: 12),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget ImageCarousel() {
    return SizedBox(
      height: 230,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: carImages.length,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.only(right: 12),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.asset(
                carImages[index],
                width: 320,
                fit: BoxFit.cover,
              ),
            ),
          );
        },
      ),
    );
  }

  Widget CarInfo() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: const [
        Text(
          "BMW 5 Series",
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 4),
        Text(
          "or similar Economy",
          style: TextStyle(color: Colors.grey, fontSize: 14),
        ),
      ],
    );
  }

  Widget DateInfo() {
    return Row(
      children: const [
        Icon(Icons.calendar_today, size: 18, color: Colors.black54),
        SizedBox(width: 8),
        Text(
          "07 Dec, 12PM - 08 Dec, 12PM",
          style: TextStyle(fontSize: 15),
        ),
      ],
    );
  }

  Widget FavoriteSection() {
    return Material(
      elevation: 6,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        height: 60,
        decoration: BoxDecoration(
          color: Colors.blueGrey[800],
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Add to your favorite list',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            IconButton(
              onPressed: toggleFavourite,
              icon: Icon(
                Icons.favorite,
                size: 28,
                color: pressed ? Colors.redAccent : Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}