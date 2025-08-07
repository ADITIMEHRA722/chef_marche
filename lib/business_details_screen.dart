import 'package:chef_marche/onboarding_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class BusinessDetailsScreen extends StatefulWidget {
  @override
  _BusinessDetailsScreenState createState() => _BusinessDetailsScreenState();
}

class _BusinessDetailsScreenState extends State<BusinessDetailsScreen> {
  final _formKey = GlobalKey<FormState>();
  final _panController = TextEditingController();
  final _entityController = TextEditingController();
  final _dobController = TextEditingController();
  final _gstController = TextEditingController();
  bool _isFormComplete = false;

  @override
  void initState() {
    super.initState();
    // Add listeners to update form completion status
    _panController.addListener(_updateFormStatus);
    _entityController.addListener(_updateFormStatus);
    _dobController.addListener(_updateFormStatus);
    _gstController.addListener(_updateFormStatus);
  }

  @override
  void dispose() {
    _panController.dispose();
    _entityController.dispose();
    _dobController.dispose();
    _gstController.dispose();
    super.dispose();
  }

  void _save() async{
    if (_formKey.currentState!.validate()) {
      try {
        await FirebaseFirestore.instance.collection('businessDetails').add({
          'panNumber': _panController.text,
          'entityName': _entityController.text,
          'dob': _dobController.text,
          'gstNumber': _gstController.text,
          'timestamp': FieldValue.serverTimestamp(),
        });
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => CompleteAccountSetup()),
        );
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to save data: $e')),
        );
      }
    }
  }

  void _updateFormStatus() {
    setState(() {
      _isFormComplete = _formKey.currentState!.validate() &&
                       _panController.text.isNotEmpty &&
                       _entityController.text.isNotEmpty &&
                       _dobController.text.isNotEmpty &&
                       _gstController.text.isNotEmpty;
    });
  }

  Future<void> _selectDate(BuildContext context) async {
    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      setState(() {
        _dobController.text = "${picked.day.toString().padLeft(2, '0')}${picked.month.toString().padLeft(2, '0')}${picked.year}";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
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
                    'Business Details',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              SizedBox(height: 20),
              Text(
                'Enter PAN of legal entity',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 8),
              Text(
                'This will be your primary PAN number and will be used for all your outlets',
                style: TextStyle(fontSize: 12, color: Colors.grey),
              ),
              SizedBox(height: 20),
              Form(
                key: _formKey,
                child: Column(
                  children: [
                    TextFormField(
                      controller: _panController,
                      decoration: InputDecoration(
                        labelText: 'PAN Number',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      inputFormatters: [
                        LengthLimitingTextInputFormatter(10),
                        FilteringTextInputFormatter.allow(RegExp(r'[A-Z0-9]')),
                      ],
                      validator: (value) {
                        if (value == null || value.isEmpty) return 'Please enter PAN Number';
                        if (!RegExp(r'^[A-Z]{5}[0-9]{4}[A-Z]$').hasMatch(value)) {
                          return 'PAN must be 10 characters (e.g., ABCDE1234F)';
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: 16),
                    TextFormField(
                      controller: _entityController,
                      decoration: InputDecoration(
                        labelText: 'Entity Name',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) return 'Please enter Entity Name';
                        return null;
                      },
                    ),
                    SizedBox(height: 16),
                    TextFormField(
                      controller: _dobController,
                      decoration: InputDecoration(
                        labelText: 'Date of Birth (DDMMYYYY)',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        suffixIcon: IconButton(
                          icon: Icon(Icons.calendar_today),
                          onPressed: () => _selectDate(context),
                        ),
                      ),
                      keyboardType: TextInputType.datetime,
                      inputFormatters: [
                        LengthLimitingTextInputFormatter(8),
                        FilteringTextInputFormatter.allow(RegExp(r'[0-9]')),
                      ],
                      validator: (value) {
                        if (value == null || value.isEmpty) return 'Please select Date of Birth';
                        if (!RegExp(r'^\d{2}\d{2}\d{4}$').hasMatch(value)) {
                          return 'Invalid date format (DDMMYYYY)';
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: 16),
                    TextFormField(
                      controller: _gstController,
                      decoration: InputDecoration(
                        labelText: 'GST Number',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      inputFormatters: [
                        LengthLimitingTextInputFormatter(15),
                        FilteringTextInputFormatter.allow(RegExp(r'[0-9A-Z]')),
                      ],
                      validator: (value) {
                        if (value == null || value.isEmpty) return 'Please enter GST Number';
                        if (!RegExp(r'^[0-9]{2}[A-Z]{5}[0-9]{4}[A-Z]{1}[0-9]{1}[Z]{1}[0-9]{1}$').hasMatch(value)) {
                          return 'GST must be 15 characters (e.g., 12ABCDE1234F5Z1)';
                        }
                        return null;
                      },
                    ),
                  ],
                ),
              ),
              Spacer(),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  foregroundColor: Colors.white,
                  backgroundColor: _isFormComplete ? Color(0xFFCF1C23) : Color(0xFF8B8B8B),
                  minimumSize: Size(double.infinity, 50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(25),
                  ),
                ),
                onPressed: _save,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text('Save'),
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