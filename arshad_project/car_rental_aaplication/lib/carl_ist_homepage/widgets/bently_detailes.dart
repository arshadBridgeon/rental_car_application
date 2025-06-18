import 'package:car_rental_aaplication/functions/booking_option.dart';
import 'package:car_rental_aaplication/main.dart';
import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

class BentlyDetailes extends StatefulWidget {
  const BentlyDetailes({super.key});

  @override
  State<BentlyDetailes> createState() => _BentlyDetailesState();
}

class _BentlyDetailesState extends State<BentlyDetailes> {
  // late Box favoritesBox;
  bool pressed = false;
  // final String favoritekey = 'liked_bently';

  final List<String> carImages = [
    'images/bently.webp',
    'images/bently2.webp',
    'images/bently3.avif',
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
          'Book & Confirm Instantly',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            buildImageCarousel(),
            const SizedBox(height: 16),
            buildCarInfo(),
            const SizedBox(height: 12),
            buildDateInfo(),
            const SizedBox(height: 24),
            BookingOptions(
              brand: "Bentley",
              price: "₹ 10,200",
              buttonText: "Book Now",
              buttonColor: Colors.green[500]!,
              cardColor: Colors.blueGrey[800]!,
              carImage: carImages.first,
            ),
            const SizedBox(height: 30),
            buildFavoriteSection(),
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

  Widget buildImageCarousel() {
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

  Widget buildCarInfo() {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Bentley",
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 4),
        Text(
          "or similar Luxury",
          style: TextStyle(color: Colors.grey, fontSize: 14),
        ),
      ],
    );
  }

  Widget buildDateInfo() {
    return const Row(
      children: [
        Icon(Icons.calendar_today, size: 18, color: Colors.black54),
        SizedBox(width: 8),
        Text(
          "11 Jun, 10AM - 12 Jun, 10AM",
          style: TextStyle(fontSize: 15),
        ),
      ],
    );
  }

  Widget buildFavoriteSection() {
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
