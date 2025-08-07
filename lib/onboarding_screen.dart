

import 'package:chef_marche/business_details_screen.dart';
import 'package:chef_marche/owner_details_screen.dart';
import 'package:chef_marche/store_details_screen.dart';
import 'package:flutter/material.dart';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class CompleteAccountSetup extends StatefulWidget {
  const CompleteAccountSetup({Key? key}) : super(key: key);

  @override
  State<CompleteAccountSetup> createState() => _CompleteAccountSetupState();
}

class _CompleteAccountSetupState extends State<CompleteAccountSetup> {
  @override
  void initState() {
    super.initState();
    // Set status bar to light content
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
        statusBarBrightness: Brightness.dark,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
        color: Colors.white
        ),
        child: Column(
            children: [
              SizedBox(height: 30,),
         Container(
                  width: double.infinity,
                  height: 250,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
            colors: [Colors.blue[800]!,Colors.red[800]!],
            begin: Alignment.topRight,
            end: Alignment.bottomLeft,
          ),
                    borderRadius: const BorderRadius.only(
                      bottomLeft: Radius.circular(20),
                      bottomRight: Radius.circular(20),
                    ),
                  ),
                  child:  Padding(
                    padding: const EdgeInsets.only(top:35.0),
                    child: _buildHeaderContent(),
                  ),
         ),
              
             
             
              // Main Content
              Expanded(
                child: Container(
                  width: double.infinity,
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(20),
                      topRight: Radius.circular(20),
                    ),
                  ),
                  child: Column(
                    children: [
                      const SizedBox(height: 20),
                      
                      // Setup Cards
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          child: Column(
                            children: [
                              _buildSetupCard(
                                icon: Icons.person,
                                number: "1",
                                title: "Owner details",
                                onAdd: () {
                                Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => OwnerDetailsScreen()
      ),);
                                },
                              ),
                              const SizedBox(height: 16),
                              _buildSetupCard(
                                icon: Icons.folder,
                                number: "2",
                                title: "Business details",
                                onAdd: () {
                                  // Handle business details
                                   Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => BusinessDetailsScreen()
      ),);
                                },
                              ),
                              const SizedBox(height: 16),
                              _buildSetupCard(
                                icon: Icons.store,
                                number: "3",
                                title: "Store details",
                                onAdd: () {
                                    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => StoreDetailsScreen()
      ),);
                                },
                              ),
                            ],
                          ),
                        ),
                      ),
                      
                      // Skip for Now
                      Padding(
                        padding: const EdgeInsets.only(bottom: 20),
                        child: TextButton(
                          onPressed: () {
                            // Handle skip
                          },
                          child: const Text(
                            "Skip for Now",
                            style: TextStyle(
                              color: Color(0xFFE53E3E),
                              fontSize: 16,
                              decoration: TextDecoration.underline,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        
      ),
    );
  }

 

  Widget _buildHeaderContent() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Complete ",
            style: TextStyle(
              color: Colors.white,
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ), 
            const Text(
            "account setup",
            style: TextStyle(
              color: Colors.white,
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            "to place orders and get the full experience",
            style: TextStyle(
              color: const Color.fromARGB(199, 255, 255, 255),
              fontSize: 16,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Container(
                width: 24,
                height: 24,
                decoration: const BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.check,
                  color: Colors.grey,
                  size: 16,
                ),
              ),
              const SizedBox(width: 8),
              const Text(
                "Place orders after onboarding",
                style: TextStyle(
                  color:  Color.fromARGB(199, 255, 255, 255),
                  fontSize: 14,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSetupCard({
    required IconData icon,
    required String number,
    required String title,
    required VoidCallback onAdd,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: const Color(0xFF3182CE).withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Stack(
              children: [
                Center(
                  child: Icon(
                    icon,
                    color: const Color(0xFF3182CE),
                    size: 24,
                  ),
                ),
                Positioned(
                  top: 4,
                  right: 4,
                  child: Container(
                    width: 16,
                    height: 16,
                    decoration: const BoxDecoration(
                      color: Color(0xFF3182CE),
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: Text(
                        number,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          ElevatedButton(
            onPressed: onAdd,
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFE53E3E),
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            ),
            child: const Text(
              "Add",
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}