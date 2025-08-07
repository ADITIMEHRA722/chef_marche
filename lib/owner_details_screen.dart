

import 'package:chef_marche/onboarding_screen.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class OwnerDetailsScreen extends StatefulWidget {
  @override
  _OwnerDetailsScreenState createState() => _OwnerDetailsScreenState();
}

class _OwnerDetailsScreenState extends State<OwnerDetailsScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  String? _businessType;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  Future<void> _complete() async {
    if (_formKey.currentState!.validate()) {
      try {
        await FirebaseFirestore.instance.collection('owners').add({
          'name': _nameController.text,
          'email': _emailController.text,
          'businessType': _businessType,
          'timestamp': FieldValue.serverTimestamp(),
        });
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => CompleteAccountSetup()),
        );
      } catch (e) {
        String errorMessage = 'Failed to save data';
        if (e.toString().contains('PERMISSION_DENIED')) {
          errorMessage += '. Please enable the Firestore API at https://console.developers.google.com/apis/api/firestore.googleapis.com/overview?project=chefs-marche-app and ensure rules allow writes.';
        }
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(errorMessage)),
        );
      }
    }
  }

  bool _isFormComplete() {
    return _nameController.text.isNotEmpty &&
           _emailController.text.isNotEmpty &&
           _businessType != null;
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double buttonWidth = (screenWidth - 48) / 4; // 48 is padding (16 * 2) + spacing

    return Scaffold(
      body: Container(
        color: Color(0xFFF5E6EA), // Light pink background
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    IconButton(
                      icon: Icon(Icons.arrow_back, color: Colors.blue),
                      onPressed: () {
                         Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (context) => CompleteAccountSetup()),
                      );
                      },
                    ),
                    Text(
                      'Owner Details',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
                SizedBox(height: 20),
                Text(
                  'Enter your details',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 8),
                Text(
                  'This will be linked to your account and outlet',
                  style: TextStyle(fontSize: 12, color: Colors.grey),
                ),
                SizedBox(height: 20),
                Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      TextFormField(
                        controller: _nameController,
                        decoration: InputDecoration(
                          labelText: 'Your full name',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter your full name';
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: 16),
                      TextFormField(
                        controller: _emailController,
                        decoration: InputDecoration(
                          labelText: 'Your email ID',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        keyboardType: TextInputType.emailAddress,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter your email';
                          } else if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(value)) {
                            return 'Please enter a valid email';
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: 16),
                      Text(
                        'Your Business Type',
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                      ),
                      SizedBox(height: 8),
                      Wrap(
                        spacing: 8.0, // Horizontal spacing between buttons
                        runSpacing: 8.0, // Vertical spacing between wrapped lines
                        alignment: WrapAlignment.center,
                        children: [
                          ElevatedButton(
                            onPressed: () => setState(() => _businessType = 'Restaurant'),
                            style: ElevatedButton.styleFrom(
                              foregroundColor: Colors.black,
                              backgroundColor: _businessType == 'Restaurant' ? Colors.blue : Colors.white,
                              side: BorderSide(color: Colors.grey),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                              minimumSize: Size(buttonWidth, 40), // Responsive width
                            ),
                            child: Text('Restaurant'),
                          ),
                          ElevatedButton(
                            onPressed: () => setState(() => _businessType = 'Retail'),
                            style: ElevatedButton.styleFrom(
                              foregroundColor: Colors.black,
                              backgroundColor: _businessType == 'Retail' ? Colors.blue : Colors.white,
                              side: BorderSide(color: Colors.grey),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                              minimumSize: Size(buttonWidth, 40), // Responsive width
                            ),
                            child: Text('Retail'),
                          ),
                          ElevatedButton(
                            onPressed: () => setState(() => _businessType = 'Services'),
                            style: ElevatedButton.styleFrom(
                              foregroundColor: Colors.black,
                              backgroundColor: _businessType == 'Services' ? Colors.blue : Colors.white,
                              side: BorderSide(color: Colors.grey),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                              minimumSize: Size(buttonWidth, 40), // Responsive width
                            ),
                            child: Text('Services'),
                          ),
                          ElevatedButton(
                            onPressed: () => setState(() => _businessType = 'E-Commerce'),
                            style: ElevatedButton.styleFrom(
                              foregroundColor: Colors.black,
                              backgroundColor: _businessType == 'E-Commerce' ? Colors.blue : Colors.white,
                              side: BorderSide(color: Colors.grey),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                              minimumSize: Size(buttonWidth, 40), // Responsive width
                            ),
                            child: Text('E-Commerce'),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Spacer(),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    foregroundColor: Colors.white,
                    backgroundColor: _isFormComplete() ? Color(0xFFCF1C23) : Color(0xFF8B8B8B),
                    minimumSize: Size(double.infinity, 50),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(25),
                    ),
                  ),
                  onPressed: _complete,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text('Complete'),
                      SizedBox(width: 10),
                      Icon(Icons.arrow_forward, size: 20),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}