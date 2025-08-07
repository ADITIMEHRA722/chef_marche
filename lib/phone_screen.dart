
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import 'otp_screen.dart';

class PhoneScreen extends StatefulWidget {
  @override
  _PhoneScreenState createState() => _PhoneScreenState();
}

class _PhoneScreenState extends State<PhoneScreen> {
  String _phoneNumber = '';
  bool _isButtonEnabled = false;

  void _updatePhoneNumber(String number) {
    setState(() {
      _phoneNumber = number;
      _isButtonEnabled = number.length == 10; // Enable button only when exactly 10 digits
    });
  }

  void _sendOTP() {
    // Navigate to OTPScreen with the phone number
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => OTPScreen(
          verificationId: 'dummy-verification-id',
          phoneNumber: _phoneNumber,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: EdgeInsets.only(left: 15, right: 15, bottom: 20, top: 10),
        child: Column(
          // mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Logo
            Image.asset(
              'assets/images/logo.png', // Replace with your logo asset path
              height: 300,
            ),
            SizedBox(height: 5),
            // Text
            Padding(
              padding: const EdgeInsets.only(left: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'secret ingredients!!',
                      style: TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                  ),
                  Text(
                    'supplied daily',
                    style: TextStyle(
                      fontSize: 30,
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 30),
            // Phone Number Input
            Padding(
              padding: const EdgeInsets.only(left: 20), // Align with the input field's left padding
              child: TextFormField(
                keyboardType: TextInputType.phone,
                onChanged: (value) {
                  _updatePhoneNumber(value);
                },
                inputFormatters: [
                  FilteringTextInputFormatter.allow(RegExp(r'[0-9]')), // Only allow digits
                  LengthLimitingTextInputFormatter(10), // Limit to 10 digits
                ],
                validator: (value) {
                  if (value == null || value.isEmpty) return 'Please enter a phone number';
                  if (value.length != 10) return 'Phone number must be exactly 10 digits';
                  return null;
                },
                decoration: InputDecoration(
                  // labelText: 'Phone Number',
                  hintText: ' your Contact no.',
                  prefixIcon: Padding(
                    padding: EdgeInsets.all(8),
                    child: Container(
                      height: 10,
                      width: 10,
                      child: Image.asset(
                        'assets/images/phone.png', // Updated to match file location
                        height: 8, // Decreased height
                        width: 8,  // Decreased width
                        color: Colors.red,
                      ),
                    ),
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide(color: Colors.grey),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(color: Colors.grey),
                  ),
                  errorStyle: TextStyle(fontSize: 12),
                ),
              ),
            ),
            //SizedBox(height: 30),
            Spacer(),
            // Send OTP Button
            Padding(
              padding: const EdgeInsets.only(left: 20), // Align button with input field
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  foregroundColor: Colors.white,
                  backgroundColor: Color(0xFFCF1C23), // Exact red from the image
                  minimumSize: Size(200, 50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
                onPressed: _isButtonEnabled ? _sendOTP : null,
                child: Row(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('Send OTP'),
                    SizedBox(width: 10),
                    Icon(Icons.arrow_forward, size: 20),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}