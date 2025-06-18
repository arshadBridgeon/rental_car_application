import 'package:car_rental_aaplication/screens/widgets/ac_settings.dart';
import 'package:flutter/material.dart';

class SettingsHome extends StatelessWidget {
  const SettingsHome({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(kToolbarHeight + 20),
        child: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [ Color(0xFF2C5364),Color(0xFF0F2027),],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.vertical(bottom: Radius.circular(25)),
          ),
          child: SafeArea(
            child: AppBar(
              backgroundColor: Colors.transparent,
              elevation: 0,
              title: Row(
                children: const [
                  Icon(Icons.settings, size: 24, color: Colors.white),
                  SizedBox(width: 10),
                  Text(
                    'Settings',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              actions: [
                IconButton(
                  onPressed: () {},
                  icon: const Icon(Icons.search, color: Colors.white),
                ),
              ],
            ),
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        children: const [
          Padding(
            padding: EdgeInsets.symmetric(vertical: 15.0, horizontal: 5),
            child: Text(
              'Account Settings',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.black87),
            ),
          ),

          SettingsTile(
            icon: Icons.notification_add_outlined,
            text: 'Notifications',
            subtitle: 'Message, your booking',
          ),
          SettingsTile(
            icon: Icons.call,
            text: 'Call',
            subtitle: 'Your booking calls',
          ),
          SettingsTile(
            icon: Icons.help_outline,
            text: 'Help & Support',
            subtitle: 'Help center and contacts',
          ),
          SettingsTile(
            icon: Icons.person,
            text: 'About',
            subtitle: 'Your profile and details',
          ),
          SettingsTile(
            icon: Icons.logout,
            text: 'Logout',
            subtitle: 'You are exiting the app',
          ),
          SettingsTile(
            icon: Icons.language,
            text: 'Language',
            subtitle: 'Select your language',
          ),

          Padding(
            padding: EdgeInsets.symmetric(vertical: 15.0, horizontal: 5),
            child: Text(
              'App Settings',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.black87),
            ),
          ),

          SettingsTile(
            icon: Icons.dark_mode,
            text: 'App Theme',
            subtitle: 'Dark or Light mode',
          ),
        ],
      ),
    );
  }
}
