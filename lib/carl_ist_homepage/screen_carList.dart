import 'package:car_rental_aaplication/carl_ist_homepage/widgets/bently_detailes.dart';
import 'package:car_rental_aaplication/carl_ist_homepage/widgets/benz_detailes.dart';
import 'package:car_rental_aaplication/carl_ist_homepage/widgets/bmw._detailes.dart';
import 'package:car_rental_aaplication/carl_ist_homepage/widgets/jimny_detailes.dart';
import 'package:car_rental_aaplication/carl_ist_homepage/widgets/mini_detailes.dart';
import 'package:car_rental_aaplication/carl_ist_homepage/widgets/nano_detailes.dart';
import 'package:car_rental_aaplication/carl_ist_homepage/widgets/thar_detailes.dart';
import 'package:flutter/material.dart';

class CarListView extends StatelessWidget {
  

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: cars.length,
      itemBuilder: (context, index) {
        final car = cars[index];
        return Card(
          margin: EdgeInsets.all(10),
          child: Column(
            children: [
              Stack(
                children: [
                  GestureDetector(
                    onTap: () {
                      switch (car['name']) {
                        case 'BMW 5 Series':
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => BMWdetailes(),
                            ),
                          );
                          break;
                        case 'Rent Bentley':
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => BentlyDetailes(),
                            ),
                          );
                          break;
                        case 'Mercedes-Benz Sports car':
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => Benzdetailes(),
                            ),
                          );
                          break;
                        case 'Mini Cooper':
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => MINIdetailes(),
                            ),
                          );
                          break;
                        case 'Thar Roxx 4x4':
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => TharDetailes(),
                            ),
                          );
                          break;
                        case 'Maruti Suzuki Jimny':
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => JimnyDetailes(),
                            ),
                          );
                          break;
                        case 'Tata Nano':
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => NanoDetailes(),
                            ),
                          );
                      }
                    },
                    child: Image.asset(car["image"]),
                  ),
                  Positioned(
                    right: 10,
                    top: 10,
                    child: GestureDetector(
                      onTap: () {
                        switch(car['name']){
                          case 'BMW 5 Series':
                          Navigator.push(context, MaterialPageRoute(builder: (context)=>BMWdetailes()));
                          break;
                          case 'Rent Bentley':
                          Navigator.push(context, MaterialPageRoute(builder: (context)=>BentlyDetailes()));
                          break;
                          case 'Mercedes-Benz Sports car':
                          Navigator.push(context, MaterialPageRoute(builder: (context)=>Benzdetailes()));
                          break;
                          case 'Mini Cooper':
                          Navigator.push(context, MaterialPageRoute(builder: (context)=>MINIdetailes()));
                          break;
                          case 'Thar Roxx 4x4':
                          Navigator.push(context, MaterialPageRoute(builder: (context)=>TharDetailes()));
                          break;
                          case 'Maruti Suzuki Jimny':
                          Navigator.push(context, MaterialPageRoute(builder: (context)=>JimnyDetailes()));
                          break;
                          case 'Tata Nano':
                          Navigator.push(context, MaterialPageRoute(builder: (context)=>NanoDetailes()));
                          break;

                        }
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          color: Colors.amber,
                        ),
                        padding: EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 5,
                        ),

                        child: Text(
                          
                          "Book now",
                          style: TextStyle(color: Colors.black),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              ListTile(
                title: Text(car["name"]),
                subtitle: Text(car["distance"]),
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("₹ ${car["pricePerHour"]}/hr"),
                    Text("₹ ${car["pricePerDay"]}/day"),
                    TextButton(
                      onPressed: () {},
                      child: Text("View More ${car["name"].split(" ")[0]}"),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
final List<Map<String, dynamic>> cars = [
    {
      "name": "BMW 5 Series",
      "image": "images/bmw1.avif",
      "distance": "22.2 km Near You",
      "pricePerHour": 145,
      "pricePerDay": 7480,
    },
    {
      "name": "Rent Bentley",
      "image": "images/bently.webp",
      "distance": "22.2 km Near You",
      "pricePerHour": 130,
      "pricePerDay": 10200,
    },
    {
      "name": "Mercedes-Benz Sports car",
      "image": "images/benz.jpg",
      "distance": "22.2 km Near You",
      "pricePerHour": 130,
      "pricePerDay": 9200,
    },
    {
      "name": "Mini Cooper",
      "image": "images/minicoper.avif",
      "distance": "22.2 km Near You",
      "pricePerHour": 130,
      "pricePerDay": 8200,
    },
    {
      "name": "Thar Roxx 4x4",
      "image": "images/thar.webp",
      "distance": "22.2 km Near You",
      "pricePerHour": 130,
      "pricePerDay": 6500,
    },
    {
      "name": "Maruti Suzuki Jimny",
      "image": "images/jimny.jpg",
      "distance": "22.2 km Near You",
      "pricePerHour": 130,
      "pricePerDay": 5500,
    },
    {
      "name": "Tata Nano",
      "image": "images/nano.avif",
      "distance": "22.2 km Near You",
      "pricePerHour": 130,
      "pricePerDay": 500,
    },
  ];

  // class CarDetails{
  //   String name;
  //   final image;
  //   final distance;
  //   final pricePerHour;
  //   final pricePerDay;

  //   CarDetails({required this.name,  required this.image,required this.distance,required this.pricePerHour,required this.pricePerDay,} );

  // }

  // List<CarDetails> mycars = [
  //   CarDetails(name: 'BMW 5 Series',image: "images/bmw1.avif",distance: "22.2 km Near You" , pricePerHour: 120,pricePerDay: 7500),
  //       CarDetails(name: 'Rent Bentley',image: "images/bently.webp",distance: "22.2 km" , pricePerHour: 130,pricePerDay: 500),
  //   CarDetails(name: 'BMW',image: "images/nano.avif",distance: "22.2 km" , pricePerHour: 120,pricePerDay: 500),
  //   CarDetails(name: 'BMW',image: "images/nano.avif",distance: "22.2 km" , pricePerHour: 120,pricePerDay: 500),

  // ];

  // void main(){
  //   mycars.forEach( (cars) => print(cars.name),);

  // }