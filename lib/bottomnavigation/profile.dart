import 'package:car_rental_aaplication/bottomnavigation/booking_cares_list.dart';
import 'package:car_rental_aaplication/bottomnavigation/chart.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  runApp(MaterialApp(home: ProfilePage(), debugShowCheckedModeBanner: false));
}

class ProfilePage extends StatefulWidget {
  @override
  _ProfilePageState createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  String userName = 'Your Name';

  @override
  void initState() {
    super.initState();
    loadName();
  }

  Future<void> loadName() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? savedName = prefs.getString('username');
    if (savedName != null) {
      setState(() {
        userName = savedName;
      });
    }
  }

  Future<void> updateName(String newName) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.setString('username', newName);
    setState(() {
      userName = newName;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Personal Info', style: TextStyle(color: Colors.white)),
        centerTitle: true,
        elevation: 0,
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [ Color(0xFF2C5364),Color(0xFF0F2027),],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
      ),
      body: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF0F2027), Color(0xFF2C5364)],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ),
          SafeArea(
            child: Column(
              children: [
                const SizedBox(height: 30),
                Stack(
                  children: [
                    CircleAvatar(
                      backgroundImage: 
                          AssetImage('images/arshad.jpeg') as ImageProvider,
                      radius: 50,
                      backgroundColor: const Color.fromARGB(255, 163, 155, 155),
                    ),
                    Positioned(
                      bottom: 0,
                      right: 2,
                      child: GestureDetector(
                        onTap: () {},
                        child: CircleAvatar(
                          radius: 16,
                          backgroundColor: const Color.fromARGB(255, 148, 141, 141),
                          child: Icon(Icons.edit, size: 18, color: const Color.fromARGB(255, 255, 253, 253)),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Text(
                  userName,
                  style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: Colors.white),
                ),
                const SizedBox(height: 30),
                buildTile('My Bookings', Icons.calendar_month_outlined),
                buildTile('Edit Profile', Icons.edit),
                buildTile('Your Booking Discription', Icons.map_rounded),
                const Spacer(),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 30.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      SocialIcon('images/google.png'),
                      SocialIcon('images/apple.png'),
                      SocialIcon('images/phonb.png'),
                      SocialIcon('images/insta.png'),
                    ],
                  ),
                ),
                const SizedBox(height: 30),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget buildTile(String title, IconData icon) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: GestureDetector(
        onTap: () {
          if (title == 'Edit Profile') {
            showDialog(
              context: context,
              builder: (context) => EditAccountDialog(onSave: updateName),
            );
          } else if (title == 'My Bookings') {
            Navigator.push(context, MaterialPageRoute(builder: (context) => BookingList()));
          }else if(title == 'Your Booking Discription'){
            Navigator.push(context, MaterialPageRoute(builder: (context)=>ChartPage()));
          }
          
        },
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.15),
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: Colors.white24),
          ),
          child: ListTile(
            title: Text(title, style: TextStyle(color: Colors.white)),
            trailing: Icon(icon, color: Colors.white70),
          ),
        ),
      ),
    );
  }

  Widget SocialIcon(String path) {
    return CircleAvatar(
      backgroundColor: Colors.white.withOpacity(0.15),
      radius: 22,
      child: Image.asset(path, height: 24),
    );
  }
}

class EditAccountDialog extends StatefulWidget {
  final Function(String) onSave;
  EditAccountDialog({required this.onSave});

  @override
  _EditAccountDialogState createState() => _EditAccountDialogState();
}

class _EditAccountDialogState extends State<EditAccountDialog> {
  TextEditingController nameController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: const Color.fromARGB(255, 29, 42, 63),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      title: Text('Update Name', style: TextStyle(color: Colors.white)),
      content: TextField(
        controller: nameController,
        style: TextStyle(color: Colors.white),
        decoration: InputDecoration(
          labelText: 'Your Name',
          labelStyle: TextStyle(color: Colors.white70),
          focusedBorder: UnderlineInputBorder(
            borderSide: BorderSide(color: Colors.white),
          ),
        ),
      ),
      actions: [
        TextButton(
          child: Text('Cancel', style: TextStyle(color: Colors.grey[300])),
          onPressed: () => Navigator.pop(context),
        ),
        ElevatedButton(
          style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
          child: Text('Save'),
          onPressed: () {
            widget.onSave(nameController.text);
            Navigator.pop(context);
          },
        ),
      ],
    );
  }
}
