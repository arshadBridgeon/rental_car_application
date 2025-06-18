import 'package:car_rental_aaplication/bottomnavigation/profile.dart';
import 'package:car_rental_aaplication/carl_ist_homepage/home_appbar.dart';
import 'package:flutter/material.dart';



class SettingsTile extends StatelessWidget {
  final IconData icon;
  final String text;
  final String subtitle;

  const SettingsTile({
    Key? key,
    required this.icon,
    required this.text,
    required this.subtitle,
  }) : super(key: key);

  void _handleNavigation(BuildContext context) {
    switch (text) {
      
      case 'About':
        Navigator.push(context, MaterialPageRoute(builder: (_) => ProfilePage()));
        break;
     
      
      
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8),
      child: ListTile(
        leading: Icon(icon, color: Colors.blue),
        title: Text(text, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(subtitle, style: const TextStyle(color: Colors.grey)),
        trailing: const Icon(Icons.arrow_forward_ios, size: 15),
        onTap: () => _handleNavigation(context),
      ),
    );
  }
}
