import 'dart:convert';
import 'dart:io';

import 'package:careerpathtemplate/Services/AlertDialog.dart';
import 'package:careerpathtemplate/Services/NetworkHelper.dart';
import 'package:careerpathtemplate/pages/SignInPage_Profile.dart';
import 'package:careerpathtemplate/pages/SignUpPage.dart';
import 'package:careerpathtemplate/pages/SignUpPagePhoneNo.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get_it/get_it.dart';
import 'package:intl/intl.dart';
import 'package:http/http.dart';
import 'package:http/http.dart' as http;

// class ReservationPage extends StatelessWidget {
class ProfilePage extends StatefulWidget {
  String UserID;
  String Fullname;
  String Phonenumner;
  String Email;
  String Gender;
  String LocationID;
  ProfilePage(this.UserID,this.Fullname,this.Phonenumner,this.Email,this.Gender,this.LocationID,{Key? key}) : super(key: key);
  // ReservationPage(this.UserID,this.FirstName,this.LastName,this.PhoneNumber,this.Email,this.PropertyID,this.PropertyName,{Key? key,}) : super(key: key);

  @override
  _ProfilePageState createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {

  String userID = ""; // Assume this is initially empty
  String loginValue = "0"; // Default value

  final String predefinedString = "Incomplete";

  // late TextEditingController edtID;
  late TextEditingController edtFullname;
  late TextEditingController edtPhonenumber;
  late TextEditingController edtEmail;
  late TextEditingController edtGender;
  late TextEditingController edtStudentID;
  late TextEditingController edtLocation;
  late TextEditingController edtDOB = TextEditingController();
  late TextEditingController edtNationality = TextEditingController();
  // late TextEditingController edtLocation = TextEditingController();
  late TextEditingController edtIDNumber = TextEditingController();
  late TextEditingController edtGuardianName = TextEditingController();
  late TextEditingController edtGuardianPhonenumber = TextEditingController();
  late TextEditingController edtPermanentAddress = TextEditingController();
  late TextEditingController edtGCSEResults = TextEditingController();
  late TextEditingController edtPreviousSchool = TextEditingController();
  // late TextEditingController edtStudentID;

  @override
  void initState() {
    super.initState();
    // Initialize the controller in the initState method
    edtFullname = TextEditingController(text: widget.Fullname);
    edtPhonenumber = TextEditingController(text: widget.Phonenumner);
    edtEmail = TextEditingController(text: widget.Email);
    edtGender = TextEditingController(text: widget.Gender);
    edtStudentID = TextEditingController(text: widget.UserID);
    edtLocation = TextEditingController(text: widget.LocationID);
    userID = widget.UserID;
  }

  NetworkService get service => GetIt.instance<NetworkService>();

  bool isLoading = false;

  File? _selectedFileNRC;
  File? _selectedFileResults;

  Future<void> _pickFile() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles();

    if (result != null) {
      setState(() {
        _selectedFileNRC = File(result.files.single.path!);
      });
    }
  }

  Future<void> _pickFiler() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles();

    if (result != null) {
      setState(() {
        _selectedFileResults = File(result.files.single.path!);
      });
    }
  }

  bool _isEditingName = false;
  bool _isEditingPhone = false;
  bool _isEditingEmail = false;
  bool _isEditingGender= false;
  bool _isEditingDOB = false;
  bool _isEditingStudentID = false;
  bool _isEditingLocation = false;
  bool _isEditingNationality = false;
  bool _isEditingIDNumber = false;
  bool _isEditingGuardianName= false;
  bool _isEditingGuardianPhone = false;
  bool _isEditingAddress= false;
  bool _isEditingPreviousSchool = false;


  Future<void> _selectDOB(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(1900),
      lastDate: DateTime(2100),
      initialDatePickerMode: DatePickerMode.day,
    );
    if (picked != null) {
      setState(() {
        // _dateControllerarrival.text = picked.toString();
        edtDOB.text = DateFormat('yyyy-MM-dd').format(picked);
      });
    }
  }


  @override
  Widget build(BuildContext context) {
    String defaultFontFamily = 'Roboto-Light.ttf';
    double defaultFontSize = 14;
    double defaultIconSize = 17;

    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    // Check if userID is not empty and set textValue to "1"
    if (userID.isNotEmpty) {
      loginValue = "1";
    }

    return Scaffold(
      body: Container(
        padding: EdgeInsets.only(left: 20, right: 20, top: 40, bottom: 30),
        width: double.infinity,
        height: double.infinity,
        color: Colors.white70,
        child: Column(
          children: <Widget>[
            // Flexible(
            //   flex: 1,
            //   child: InkWell(
            //     child: Container(
            //       child: Align(
            //         alignment: Alignment.topLeft,
            //         child: Icon(Icons.close),
            //       ),
            //     ),
            //     onTap: () {
            //       Navigator.pop(context);
            //     },
            //   ),
            // ),
            Padding(
              padding: EdgeInsets.only(left: 5, right: 10, top: 10, bottom: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // GestureDetector(
                  //   onTap: () {
                  //     // Navigator.pop(context);
                  //     _showBottomSheetMenu();
                  //   },
                  //   child: Icon(
                  //     Icons.menu,
                  //     color: Colors.black,
                  //     size: 28,
                  //   ),
                  // ),
                  // InkWell(
                  //   child: Container(
                  //     child: Align(
                  //       alignment: Alignment.topLeft,
                  //       child: Icon(Icons.close),
                  //     ),
                  //   ),
                  //   onTap: () {
                  //     Navigator.pop(context);
                  //   },
                  // ),
                ],
              ),
            ),
            Flexible(
              flex: 15,
              child: SingleChildScrollView(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: <Widget>[
                    Container(
                      // width: 230,
                      // height: 50,
                      alignment: Alignment.center,
                      child: Text(
                        "Profile registration",
                        style: TextStyle(
                            fontSize: 22,
                            color: Color(0xFFa9a9a9),
                            fontWeight: FontWeight.bold),
                      ),
                    ),
                Visibility(
                  visible: loginValue != "1", // Hide when textValue is "1"
                  // visible: loginValue != loginValue, // Hide when textValue is "1"
                  child: Container(
                    width: 300,
                    height: 75,
                    // width: screenWidth * 0.9, // 90% of screen width
                    // height: screenHeight * 0.2, // 20% of screen height
                    alignment: Alignment.center,
                    child: Text.rich(
                        TextSpan(
                            children: [
                              const TextSpan(
                                  text: "Set up your profile to make it easy to submit your application"),
                              TextSpan(
                                text: ' LOGIN ',
                                recognizer: TapGestureRecognizer()
                                  ..onTap = () {
                                    Navigator.push(context, MaterialPageRoute(builder: (context) => SignInPage_Profile()));
                                  },
                                style: TextStyle(
                                  fontWeight: FontWeight.bold, color: Colors.blue,),
                              ),
                              TextSpan(
                                text: '/ SIGUP',
                                recognizer: TapGestureRecognizer()
                                  ..onTap = () {
                                    Navigator.push(context, MaterialPageRoute(builder: (context) => SignUpPage('')));
                                  },
                                style: TextStyle(
                                  fontWeight: FontWeight.bold, color: Colors.red,),
                              ),
                            ]
                        )
                    ),
                  ),
                ),

                    Divider(),
                    SizedBox(height: 15,),
                Visibility(
                  visible: loginValue != "0", // Hide when textValue is "0"
                  child: Column(
                    children: [
                      TextField(
                        enabled: true,
                        controller: edtFullname,
                        showCursor: true,
                        decoration: InputDecoration(
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.all(Radius.circular(10.0)),
                            borderSide: BorderSide(
                              width: 0,
                              style: BorderStyle.none,
                            ),
                          ),
                          filled: true,
                          prefixIcon: Icon(
                            Icons.person,
                            color: Color(0xFF666666),
                            size: defaultIconSize,
                          ),
                          fillColor: Color(0xFFF2F3F5),
                          hintStyle: TextStyle(
                            color: Color(0xFF666666),
                            fontFamily: defaultFontFamily,
                            fontSize: defaultFontSize,
                          ),
                          // hintText: "Message",
                          labelText: _isEditingName ? 'Full Name' : 'Full Name',
                        ),
                        onTap: () {
                          setState(() {
                            _isEditingName = false;
                            edtFullname.clear();  // Optionally clear the field on tap
                          });
                        },
                        onEditingComplete: () {
                          setState(() {
                            _isEditingName = false;
                            if (edtFullname.text.isEmpty) {
                              edtFullname.text = widget.UserID;
                              // _edtMessageController.text = "Placeholder Value";
                            }
                          });
                        },
                        maxLines: null, // Allow multiple lines
                        keyboardType: TextInputType.multiline,
                      ),
                      SizedBox(height: 20,),
                      Row(
                        children: <Widget>[
                          Flexible(
                            flex: 1,
                            child: TextField(
                              enabled: true,
                              controller: edtPhonenumber,
                              showCursor: true,
                              decoration: InputDecoration(
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.all(Radius.circular(10.0)),
                                  borderSide: BorderSide(
                                    width: 0,
                                    style: BorderStyle.none,
                                  ),
                                ),
                                filled: true,
                                prefixIcon: Icon(
                                  Icons.phone,
                                  color: Color(0xFF666666),
                                  size: defaultIconSize,
                                ),
                                fillColor: Color(0xFFF2F3F5),
                                hintStyle: TextStyle(
                                  color: Color(0xFF666666),
                                  fontFamily: defaultFontFamily,
                                  fontSize: defaultFontSize,
                                ),
                                // hintText: "Message",
                                labelText: _isEditingPhone ? 'Phone Number' : 'Phone Number',
                              ),
                              onTap: () {
                                setState(() {
                                  _isEditingPhone = true;
                                  edtPhonenumber.clear();  // Optionally clear the field on tap
                                });
                              },
                              onEditingComplete: () {
                                setState(() {
                                  _isEditingPhone = false;
                                  if (edtPhonenumber.text.isEmpty) {
                                    edtPhonenumber.text = widget.UserID;
                                    // _edtMessageController.text = "Placeholder Value";
                                  }
                                });
                              },
                              maxLines: null, // Allow multiple lines
                              keyboardType: TextInputType.multiline,
                            ),
                          ),
                          SizedBox(
                            width: 10,
                          ),
                          Flexible(
                            flex: 1,
                            child: TextField(
                              enabled: true,
                              controller: edtEmail,
                              showCursor: true,
                              decoration: InputDecoration(
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.all(Radius.circular(10.0)),
                                  borderSide: BorderSide(
                                    width: 0,
                                    style: BorderStyle.none,
                                  ),
                                ),
                                filled: true,
                                prefixIcon: Icon(
                                  Icons.email,
                                  color: Color(0xFF666666),
                                  size: defaultIconSize,
                                ),
                                fillColor: Color(0xFFF2F3F5),
                                hintStyle: TextStyle(
                                  color: Color(0xFF666666),
                                  fontFamily: defaultFontFamily,
                                  fontSize: defaultFontSize,
                                ),
                                // hintText: "Message",
                                labelText: _isEditingEmail ? 'Email' : 'Email',
                              ),
                              onTap: () {
                                setState(() {
                                  _isEditingEmail = true;
                                  edtEmail.clear();  // Optionally clear the field on tap
                                });
                              },
                              onEditingComplete: () {
                                setState(() {
                                  _isEditingEmail = false;
                                  if (edtEmail.text.isEmpty) {
                                    edtEmail.text = widget.UserID;
                                    // _edtMessageController.text = "Placeholder Value";
                                  }
                                });
                              },
                              maxLines: null, // Allow multiple lines
                              keyboardType: TextInputType.multiline,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 20,),

                      Row(
                        children: <Widget>[
                          Flexible(
                            flex: 1,
                            child: TextField(
                              enabled: true,
                              controller: edtGender,
                              showCursor: true,
                              decoration: InputDecoration(
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.all(Radius.circular(10.0)),
                                  borderSide: BorderSide(
                                    width: 0,
                                    style: BorderStyle.none,
                                  ),
                                ),
                                filled: true,
                                prefixIcon: Icon(
                                  Icons.transgender,
                                  color: Color(0xFF666666),
                                  size: defaultIconSize,
                                ),
                                fillColor: Color(0xFFF2F3F5),
                                hintStyle: TextStyle(
                                  color: Color(0xFF666666),
                                  fontFamily: defaultFontFamily,
                                  fontSize: defaultFontSize,
                                ),
                                // hintText: "Message",
                                labelText: _isEditingGender ? 'Gender' : 'Gender',
                              ),
                              onTap: () {
                                setState(() {
                                  _isEditingGender = true;
                                  edtGender.clear();  // Optionally clear the field on tap
                                });
                              },
                              onEditingComplete: () {
                                setState(() {
                                  _isEditingGender = false;
                                  if (edtGender.text.isEmpty) {
                                    edtGender.text = widget.UserID;
                                    // _edtMessageController.text = "Placeholder Value";
                                  }
                                });
                              },
                              maxLines: null, // Allow multiple lines
                              keyboardType: TextInputType.multiline,
                            ),
                          ),
                          SizedBox(
                            width: 10,
                          ),
                          Flexible(
                            flex: 1,
                            child: TextFormField(
                              enabled: true,
                              controller: edtDOB,
                              onTap: () => _selectDOB(context),
                              readOnly: true,
                              // showCursor: true,
                              decoration: InputDecoration(
                                border: OutlineInputBorder(
                                  borderRadius:
                                  BorderRadius.all(Radius.circular(10.0)),
                                  borderSide: BorderSide(
                                    width: 0,
                                    style: BorderStyle.none,
                                  ),
                                ),
                                filled: true,
                                prefixIcon: Icon(
                                  Icons.calendar_today,
                                  color: Color(0xFF666666),
                                  size: defaultIconSize,
                                ),
                                fillColor: Color(0xFFF2F3F5),
                                hintStyle: TextStyle(
                                    color: Color(0xFF666666),
                                    fontFamily: defaultFontFamily,
                                    fontSize: defaultFontSize),
                                hintText: "Date of Birth",
                              ),
                            ),
                          ),
                        ],
                      ),

                      SizedBox(height: 20,),

                      Row(
                        children: <Widget>[
                          Flexible(
                            flex: 1,
                            child: TextField(
                              controller: edtStudentID,
                              enabled: true,
                              showCursor: true,
                              decoration: InputDecoration(
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.all(Radius.circular(10.0)),
                                  borderSide: BorderSide(
                                    width: 0,
                                    style: BorderStyle.none,
                                  ),
                                ),
                                filled: true,
                                prefixIcon: Icon(
                                  Icons.perm_identity,
                                  color: Color(0xFF666666),
                                  size: defaultIconSize,
                                ),
                                fillColor: Color(0xFFF2F3F5),
                                hintStyle: TextStyle(
                                  color: Color(0xFF666666),
                                  fontFamily: defaultFontFamily,
                                  fontSize: defaultFontSize,
                                ),
                                // hintText: "Message",
                                labelText: _isEditingStudentID ? 'Student ID' : 'Student ID',
                              ),
                              onTap: () {
                                setState(() {
                                  _isEditingStudentID = true;
                                  edtStudentID.clear();  // Optionally clear the field on tap
                                });
                              },
                              onEditingComplete: () {
                                setState(() {
                                  _isEditingStudentID = false;
                                  if (edtStudentID.text.isEmpty) {
                                    edtStudentID.text = widget.UserID;
                                    // _edtMessageController.text = "Placeholder Value";
                                  }
                                });
                              },
                              maxLines: null, // Allow multiple lines
                              keyboardType: TextInputType.multiline,
                            ),
                          ),
                          SizedBox(
                            width: 10,
                          ),
                          Flexible(
                            flex: 1,
                            child: TextField(
                              controller: edtLocation,
                              enabled: true,
                              showCursor: true,
                              decoration: InputDecoration(
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.all(Radius.circular(10.0)),
                                  borderSide: BorderSide(
                                    width: 0,
                                    style: BorderStyle.none,
                                  ),
                                ),
                                filled: true,
                                prefixIcon: Icon(
                                  Icons.location_on,
                                  color: Color(0xFF666666),
                                  size: defaultIconSize,
                                ),
                                fillColor: Color(0xFFF2F3F5),
                                hintStyle: TextStyle(
                                  color: Color(0xFF666666),
                                  fontFamily: defaultFontFamily,
                                  fontSize: defaultFontSize,
                                ),
                                // hintText: "Message",
                                labelText: _isEditingLocation ? 'Location' : 'Location',
                              ),
                              onTap: () {
                                setState(() {
                                  _isEditingLocation = true;
                                  edtLocation.clear();  // Optionally clear the field on tap
                                });
                              },
                              onEditingComplete: () {
                                setState(() {
                                  _isEditingLocation = false;
                                  if (edtLocation.text.isEmpty) {
                                    edtLocation.text = widget.UserID;
                                    // _edtMessageController.text = "Placeholder Value";
                                  }
                                });
                              },
                              maxLines: null, // Allow multiple lines
                              keyboardType: TextInputType.multiline,
                            ),
                          ),
                        ],
                      ),

                      SizedBox(height: 20,),

                      Row(
                        children: <Widget>[
                          Flexible(
                            flex: 1,
                            child: TextField(
                              enabled: true,
                              controller: edtNationality,
                              showCursor: true,
                              decoration: InputDecoration(
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.all(Radius.circular(10.0)),
                                  borderSide: BorderSide(
                                    width: 0,
                                    style: BorderStyle.none,
                                  ),
                                ),
                                filled: true,
                                prefixIcon: Icon(
                                  Icons.flag,
                                  color: Color(0xFF666666),
                                  size: defaultIconSize,
                                ),
                                fillColor: Color(0xFFF2F3F5),
                                hintStyle: TextStyle(
                                  color: Color(0xFF666666),
                                  fontFamily: defaultFontFamily,
                                  fontSize: defaultFontSize,
                                ),
                                // hintText: "Message",
                                labelText: _isEditingNationality ? 'Nationality' : 'Nationality',
                              ),
                              onTap: () {
                                setState(() {
                                  _isEditingNationality = true;
                                  edtGender.clear();  // Optionally clear the field on tap
                                });
                              },
                              onEditingComplete: () {
                                setState(() {
                                  _isEditingNationality = false;
                                  if (edtNationality.text.isEmpty) {
                                    edtNationality.text = widget.UserID;
                                    // _edtMessageController.text = "Placeholder Value";
                                  }
                                });
                              },
                              maxLines: null, // Allow multiple lines
                              keyboardType: TextInputType.multiline,
                            ),
                          ),
                          SizedBox(
                            width: 10,
                          ),
                          Flexible(
                            flex: 1,
                            child: TextField(
                              enabled: true,
                              controller: edtIDNumber,
                              showCursor: true,
                              decoration: InputDecoration(
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.all(Radius.circular(10.0)),
                                  borderSide: BorderSide(
                                    width: 0,
                                    style: BorderStyle.none,
                                  ),
                                ),
                                filled: true,
                                prefixIcon: Icon(
                                  Icons.perm_identity,
                                  color: Color(0xFF666666),
                                  size: defaultIconSize,
                                ),
                                fillColor: Color(0xFFF2F3F5),
                                hintStyle: TextStyle(
                                  color: Color(0xFF666666),
                                  fontFamily: defaultFontFamily,
                                  fontSize: defaultFontSize,
                                ),
                                // hintText: "Message",
                                labelText: _isEditingIDNumber ? 'ID Number' : 'ID Number',
                              ),
                              onTap: () {
                                setState(() {
                                  _isEditingIDNumber = true;
                                  edtIDNumber.clear();  // Optionally clear the field on tap
                                });
                              },
                              onEditingComplete: () {
                                setState(() {
                                  _isEditingIDNumber = false;
                                  if (edtIDNumber.text.isEmpty) {
                                    edtIDNumber.text = widget.UserID;
                                    // _edtMessageController.text = "Placeholder Value";
                                  }
                                });
                              },
                              maxLines: null, // Allow multiple lines
                              keyboardType: TextInputType.multiline,
                            ),
                          ),
                        ],
                      ),

                      SizedBox(height: 20,),

                      Row(
                        children: <Widget>[
                          Flexible(
                            flex: 1,
                            child: TextField(
                              enabled: true,
                              controller: edtGuardianName,
                              showCursor: true,
                              decoration: InputDecoration(
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.all(Radius.circular(10.0)),
                                  borderSide: BorderSide(
                                    width: 0,
                                    style: BorderStyle.none,
                                  ),
                                ),
                                filled: true,
                                prefixIcon: Icon(
                                  Icons.person,
                                  color: Color(0xFF666666),
                                  size: defaultIconSize,
                                ),
                                fillColor: Color(0xFFF2F3F5),
                                hintStyle: TextStyle(
                                  color: Color(0xFF666666),
                                  fontFamily: defaultFontFamily,
                                  fontSize: defaultFontSize,
                                ),
                                // hintText: "Message",
                                labelText: _isEditingGuardianName ? 'Guardian Name' : 'Guardian Name',
                              ),
                              onTap: () {
                                setState(() {
                                  _isEditingGuardianName = true;
                                  edtGuardianName.clear();  // Optionally clear the field on tap
                                });
                              },
                              onEditingComplete: () {
                                setState(() {
                                  _isEditingGuardianName = false;
                                  if (edtGuardianName.text.isEmpty) {
                                    edtGuardianName.text = widget.UserID;
                                    // _edtMessageController.text = "Placeholder Value";
                                  }
                                });
                              },
                              maxLines: null, // Allow multiple lines
                              keyboardType: TextInputType.multiline,
                            ),
                          ),
                          SizedBox(
                            width: 10,
                          ),
                          Flexible(
                            flex: 1,
                            child: TextField(
                              enabled: true,
                              controller: edtGuardianPhonenumber,
                              showCursor: true,
                              decoration: InputDecoration(
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.all(Radius.circular(10.0)),
                                  borderSide: BorderSide(
                                    width: 0,
                                    style: BorderStyle.none,
                                  ),
                                ),
                                filled: true,
                                prefixIcon: Icon(
                                  Icons.phone,
                                  color: Color(0xFF666666),
                                  size: defaultIconSize,
                                ),
                                fillColor: Color(0xFFF2F3F5),
                                hintStyle: TextStyle(
                                  color: Color(0xFF666666),
                                  fontFamily: defaultFontFamily,
                                  fontSize: defaultFontSize,
                                ),
                                // hintText: "Message",
                                labelText: _isEditingGuardianPhone ? 'Guardian Phone Number' : 'Guardian Phone Number',
                              ),
                              onTap: () {
                                setState(() {
                                  _isEditingGuardianPhone = true;
                                  edtGuardianPhonenumber.clear();  // Optionally clear the field on tap
                                });
                              },
                              onEditingComplete: () {
                                setState(() {
                                  _isEditingGuardianPhone = false;
                                  if (edtGuardianPhonenumber.text.isEmpty) {
                                    edtGuardianPhonenumber.text = widget.UserID;
                                    // _edtMessageController.text = "Placeholder Value";
                                  }
                                });
                              },
                              maxLines: null, // Allow multiple lines
                              keyboardType: TextInputType.multiline,
                            ),
                          ),
                        ],
                      ),

                      SizedBox(height: 20,),

                      TextField(
                        enabled: true,
                        controller: edtPermanentAddress,
                        showCursor: true,
                        decoration: InputDecoration(
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.all(Radius.circular(10.0)),
                            borderSide: BorderSide(
                              width: 0,
                              style: BorderStyle.none,
                            ),
                          ),
                          filled: true,
                          prefixIcon: Icon(
                            Icons.home,
                            color: Color(0xFF666666),
                            size: defaultIconSize,
                          ),
                          fillColor: Color(0xFFF2F3F5),
                          hintStyle: TextStyle(
                            color: Color(0xFF666666),
                            fontFamily: defaultFontFamily,
                            fontSize: defaultFontSize,
                          ),
                          // hintText: "Message",
                          labelText: _isEditingAddress ? 'Permanent Address' : 'Permanent Address',
                        ),
                        onTap: () {
                          setState(() {
                            _isEditingAddress = true;
                            edtPermanentAddress.clear();  // Optionally clear the field on tap
                          });
                        },
                        onEditingComplete: () {
                          setState(() {
                            _isEditingAddress = false;
                            if (edtPermanentAddress.text.isEmpty) {
                              edtPermanentAddress.text = widget.UserID;
                              // _edtMessageController.text = "Placeholder Value";
                            }
                          });
                        },
                        maxLines: null, // Allow multiple lines
                        keyboardType: TextInputType.multiline,
                      ),

                      SizedBox(height: 20,),

                      TextField(
                        enabled: true,
                        controller: edtPreviousSchool,
                        showCursor: true,
                        decoration: InputDecoration(
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.all(Radius.circular(10.0)),
                            borderSide: BorderSide(
                              width: 0,
                              style: BorderStyle.none,
                            ),
                          ),
                          filled: true,
                          prefixIcon: Icon(
                            Icons.school,
                            color: Color(0xFF666666),
                            size: defaultIconSize,
                          ),
                          fillColor: Color(0xFFF2F3F5),
                          hintStyle: TextStyle(
                            color: Color(0xFF666666),
                            fontFamily: defaultFontFamily,
                            fontSize: defaultFontSize,
                          ),
                          // hintText: "Message",
                          labelText: _isEditingPreviousSchool ? 'Previous school' : 'Previous school',
                        ),
                        onTap: () {
                          setState(() {
                            _isEditingPreviousSchool = true;
                            edtPreviousSchool.clear();  // Optionally clear the field on tap
                          });
                        },
                        onEditingComplete: () {
                          setState(() {
                            _isEditingPreviousSchool = false;
                            if (edtPreviousSchool.text.isEmpty) {
                              edtPreviousSchool.text = widget.UserID;
                              // _edtMessageController.text = "Placeholder Value";
                            }
                          });
                        },
                        maxLines: null, // Allow multiple lines
                        keyboardType: TextInputType.multiline,
                      ),

                      SizedBox(height: 20,),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          ElevatedButton(
                            onPressed: _pickFiler,
                            child: Text('Select Certicificate / Results'),
                          ),
                          if (_selectedFileNRC != null)
                            Text('File Selected: ${_selectedFileResults!.path}'),
                        ],
                      ),
                      SizedBox(height: 20,),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          ElevatedButton(
                            onPressed: _pickFile,
                            child: Text('Select Identification Card'),
                          ),
                          if (_selectedFileNRC != null)
                            Text('File Selected: ${_selectedFileNRC!.path}'),
                        ],
                      ),

                      SizedBox(
                        height: 30,
                      ),
                      // SignInButtonWidget(),
                      Container(
                        width: double.infinity,
                        decoration: new BoxDecoration(
                          borderRadius: BorderRadius.all(Radius.circular(5.0)),
                          boxShadow: <BoxShadow>[
                            BoxShadow(
                              color: Color(0xff66f6fb),
                            ),
                            BoxShadow(
                              color: Color(0xff41b1f7),
                            ),
                          ],
                          gradient: new LinearGradient(
                              colors: [Color(0xff41b1f7), Color(0xff66f6fb)],
                              begin: const FractionalOffset(0.2, 0.2),
                              end: const FractionalOffset(1.0, 1.0),
                              stops: [0.0, 1.0],
                              tileMode: TileMode.clamp),
                        ),
                        child: MaterialButton(
                          highlightColor: Colors.transparent,
                          splashColor: Color(0xff41b1f7),
                          //shape: RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(5.0))),

                          child: Padding(
                            padding:
                            const EdgeInsets.symmetric(vertical: 10.0, horizontal: 42.0),
                            child: Text(
                              "Update Profile",
                              style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 25.0,
                                  fontFamily: "WorkSansBold"),
                            ),
                          ),
                          // onPressed: () {  print('Text: ${edtFullname.text}'); },

                          onPressed: () async {
                            String lvFullname = edtFullname.text.toString();
                            String lvPhonenumber = edtPhonenumber.text.toString();
                            String lvEmail =   edtEmail.text.toString();
                            String lvGender =   edtGender.text.toString();
                            String lvLocation = edtLocation.text.toString();
                            String lvDOB = edtDOB.text.toString();
                            String lvNationality = edtNationality.text.toString();
                            String lvNRCID =   edtIDNumber.text.toString();
                            String lvGuardianName = edtGuardianName.text.toString();
                            String lvGuardianNumber = edtGuardianPhonenumber.text.toString();
                            String lvAddress = edtPermanentAddress.text.toString();
                            String lvPreviousSchool = edtPreviousSchool.text.toString();
                            String lvStudentID = edtStudentID.text.toString();
                            if (edtFullname != null) {
                              setState(() {
                                isLoading = true;
                              });
                              final Map<String, dynamic>? response = await service.StudentProfileUpdate(
                                  lvFullname, lvPhonenumber, lvEmail!, lvGender, lvLocation!,lvDOB, lvNationality, lvNRCID!, lvGuardianName, lvGuardianNumber,lvAddress, _selectedFileNRC!
                                  ,_selectedFileResults!,lvStudentID, lvPreviousSchool);
                              // Check if any error occured
                              if (response == null) {
                                // pr?.hide();
                                setState(() {
                                  isLoading = false;
                                });
                                showAlertDialog(context, "Message ", "Update failed \n Try again");
                              } else{
                                setState(() {
                                  isLoading = false;
                                });
                                showDialog(
                                    context: context,
                                    builder: (BuildContext context) {
                                      return AlertDialog(
                                        scrollable: true,
                                        title: Text("Message"),
                                        content: Text('Profile Updated.'),
                                        actions: [
                                          ElevatedButton(
                                              child: const Text("Okay"),
                                              onPressed: () {
                                                // your code
                                                // Navigator.push(context, MaterialPageRoute(builder:(context) =>LoginPage()),);
                                                Navigator.pop(context);
                                              })
                                        ],
                                      );
                                    });
                              }

                            }
                            else {
                              showAlertDialog(context, "Message ", "Error image not uploaded");
                            }
                          },

                        ),
                      ),
                      SizedBox(
                        height: 10,
                      ),

                    ],
                  ),
                ),

                    // FacebookGoogleLogin()
                  ],
                ),
              ),
            ),

          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    // Clean up the controller when the widget is disposed.
    edtFullname.dispose();
    super.dispose();
  }

}

