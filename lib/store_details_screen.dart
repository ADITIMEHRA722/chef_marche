import 'package:chef_marche/onboarding_screen.dart';
import 'package:flutter/material.dart';

class StoreDetailsScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(15),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Back Arrow
              IconButton(
                icon: Icon(Icons.arrow_back, color: Colors.black),
                onPressed: () {Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => CompleteAccountSetup()
      ),);}   
              ),
              SizedBox(height: 20),
              // Store Image
              Center(
                child: Image.asset(
                  'assets/images/logo.png', // Replace with store image or logo
                  height: 150,
                  width: 150,
                  fit: BoxFit.cover,
                ),
              ),
              SizedBox(height: 20),
              // Store Name
              Center(
                child: Text(
                  'Chefs Marche Store',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
              ),
              SizedBox(height: 20),
              // Store Details
              ListTile(
                leading: Icon(Icons.location_on, color: Colors.red[700]),
                title: Text(
                  '123 Culinary Lane, Food District, Mumbai, India',
                  style: TextStyle(fontSize: 16, color: Colors.black),
                ),
              ),
              ListTile(
                leading: Icon(Icons.phone, color: Colors.red[700]),
                title: Text(
                  '+91 9876543210',
                  style: TextStyle(fontSize: 16, color: Colors.black),
                ),
              ),
              ListTile(
                leading: Icon(Icons.email, color: Colors.red[700]),
                title: Text(
                  'info@chefsmarche.com',
                  style: TextStyle(fontSize: 16, color: Colors.black),
                ),
              ),
              SizedBox(height: 20),
              // Action Button
              Center(
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    foregroundColor: Colors.white,
                    backgroundColor: Color(0xFFCF1C23),
                    minimumSize: Size(double.infinity, 50),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                  onPressed: () {
                    // Add action (e.g., call, navigate to map)
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Contacting Store...')),
                    );
                  },
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text('Contact Store'),
                      SizedBox(width: 10),
                      Icon(Icons.phone, size: 20),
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
}