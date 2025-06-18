

import 'package:hive/hive.dart';
import 'dart:convert';

part 'carmodel.g.dart';

Carmodel carmodelFromJson(String str) => Carmodel.fromJson(json.decode(str));

String carmodelToJson(Carmodel data) => json.encode(data.toJson());

@HiveType(typeId: 1)
class Carmodel {
    @HiveField(1)
    String brand;
    @HiveField(2)
    String imagepath;

    Carmodel({
        required this.brand,
        required this.imagepath,
    });

    factory Carmodel.fromJson(Map<String, dynamic> json) => Carmodel(
        brand: json["brand"],
        imagepath: json["imagepath"],
    );

    Map<String, dynamic> toJson() => {
        "brand": brand,
        "imagepath": imagepath,
    };
}
