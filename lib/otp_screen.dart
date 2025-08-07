import 'package:flutter/material.dart';
import 'onboarding_screen.dart';
import 'dart:async';

class OTPScreen extends StatefulWidget {
  final String verificationId;
  final String phoneNumber;

  OTPScreen({required this.verificationId, required this.phoneNumber});

  @override
  _OTPScreenState createState() => _OTPScreenState();
}

class _OTPScreenState extends State<OTPScreen> {
  final List<TextEditingController> _otpControllers = List.generate(4, (index) => TextEditingController());
  bool _termsChecked = false;
  bool _smsChecked = false;
  bool _timerStarted = false;
  late Timer _timer;
  int _startTime = 0;

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  void _startTimer() {
    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      if (_timerStarted) {
        setState(() {
          _startTime++;
        });
      }
    });
  }

  void _verifyOTP() {
    // Navigate to CompleteAccountSetup
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => CompleteAccountSetup()),
    );
  }

  @override
  void dispose() {
    for (var controller in _otpControllers) {
      controller.dispose();
    }
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    bool isOtpComplete = _otpControllers.every((controller) => controller.text.length == 1);
    bool isButtonEnabled = _termsChecked && _smsChecked && isOtpComplete;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.only(top: 50, bottom: 20, left: 15, right: 15),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Align(
                alignment: Alignment.topLeft,
                child: Text(
                  'Verification',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
              ),
              SizedBox(height: 10),
              Text(
                "We've set you the verification code on ",
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey,
                ),
              ),
              Text(
                "${widget.phoneNumber}",
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.black,
                ),
              ),
              SizedBox(height: 20),
              Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(
                        4,
                        (index) => Container(
                          margin: EdgeInsets.all(5),
                          width: 40,
                          child: TextField(
                            controller: _otpControllers[index],
                            textAlign: TextAlign.center,
                            keyboardType: TextInputType.number,
                            maxLength: 1,
                            decoration: InputDecoration(
                              counterText: '',
                              //border: OutlineInputBorder(),
                            ),
                            onChanged: (value) {
                              if (!_timerStarted && value.isNotEmpty) {
                                setState(() {
                                  _timerStarted = true;
                                });
                              }
                              if (value.isNotEmpty && index < 3) {
                                FocusScope.of(context).nextFocus();
                              }
                            },
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 20),
                    Text(
                      'Resend code in 27s',
                      style: TextStyle(color: Colors.red[700]),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 400), // Removed the arbitrary 400 height
              CheckboxListTile(
                title: Text(
                  'I agree to Chefs Marche privacy policy and Terms & Conditions',
                  style: TextStyle(color: Colors.black),
                ),
                value: _termsChecked,
                onChanged: (value) {
                  setState(() {
                    _termsChecked = value ?? false;
                  });
                },
                activeColor: Colors.red[900],
                checkColor: Colors.white,
              ),
              CheckboxListTile(
                title: Text(
                  'sent update on whatsapp',
                  style: TextStyle(color: Colors.black),
                ),
                value: _smsChecked,
                onChanged: (value) {
                  setState(() {
                    _smsChecked = value ?? false;
                  });
                },
                activeColor: Colors.red[900],
                checkColor: Colors.white,
              ),
              SizedBox(height: 20),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  foregroundColor: Colors.white,
                  backgroundColor: isButtonEnabled ? Color(0xFFCF1C23) : Colors.grey,
                  minimumSize: Size(double.infinity, 50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
                onPressed: isButtonEnabled ? _verifyOTP : null,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('Continue'),
                    SizedBox(width: 10),
                    Icon(Icons.arrow_forward, size: 20),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}