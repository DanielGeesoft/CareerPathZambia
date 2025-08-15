import 'dart:convert';

import 'package:careerpathtemplate/models/Courses.dart';
import 'package:careerpathtemplate/models/Locations.dart';
import 'package:careerpathtemplate/pages/SignInPage.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get_it/get_it.dart';
import 'package:careerpathtemplate/Services/NetworkHelper.dart';
import 'package:careerpathtemplate/animation/ScaleRoute.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';

// class SignUpPage extends StatelessWidget {
class SignUpPage extends StatefulWidget {

  String Phonenumber;
  SignUpPage(this.Phonenumber,{Key? key,}) : super(key: key);

  @override
  _SignInPageState createState() => _SignInPageState();
}

class _SignInPageState extends State<SignUpPage> {

  final TextEditingController edtFullName = TextEditingController();
  final TextEditingController edtPhoneNumber = TextEditingController();
  final TextEditingController edtEmail = TextEditingController();
  final TextEditingController edtUserName = TextEditingController();
  final TextEditingController edtPassword = TextEditingController();
  final TextEditingController edtConfirmPassword = TextEditingController();

  bool _obscureText = true;
  bool isLoading = false;

  NetworkService get service => GetIt.instance<NetworkService>();

  List<Locations> _items = [];
  String? _selectedId;

  // Simulate a login process
  Future<void> signup() async {
    startUploading();
    setState(() {
      isLoading = true;
    });

    // Simulate a network request
    await Future.delayed(Duration(seconds: 5));

    setState(() {
      isLoading = false;
    });

    // After login, handle success/failure logic
  }

  @override
  void initState() {
    super.initState();
    fetchItems();
    print(fetchItems());
  }

  Future<void> fetchItems() async {
    final response = await http.get(Uri.parse(
        'https://careerpathzm.com/DBHelper/Functions.php?getlocation'));
    // final response = await http.get(Uri.parse('https://api.jsoneditoronline.org/v1/docs/99b6f77804804c138c29078eb760278a/data'));

    if (response.statusCode == 200) {
      final List<dynamic> data = json.decode(response.body);
      setState(() {
        _items = data.map((item) => Locations.fromJson(item)).toList();
      });
    } else {
      throw Exception('Failed to load items');
    }
  }

  final _formKey = GlobalKey<FormState>();

  String? GenderValue;

  String dropdownValue = 'Select Gender';
  List <String> spinnerItems = [
    'Select Gender',
    'Male',
    'Female',
  ];

  @override
  void dispose() {
    edtPassword.dispose();
    edtConfirmPassword.dispose();
    super.dispose();
  }

  String? _validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter your password';
    }
    return null;
  }

  String? _validateConfirmPassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please confirm your password';
    }
    if (value != edtPassword.text) {
      return 'Passwords do not match';
    }
    return null;
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      // Perform the desired action, e.g., submit the form
      //startUploading();
      // ScaffoldMessenger.of(context).showSnackBar(
      //   SnackBar(content: Text('Registration successful')),
      // );
    }
  }


  @override
  Widget build(BuildContext context) {
    String defaultFontFamily = 'Roboto-Light.ttf';
    double defaultFontSize = 14;
    double defaultIconSize = 17;

    return Scaffold(
      body: Container(
        padding: EdgeInsets.only(left: 20, right: 20, top: 35, bottom: 30),
        width: double.infinity,
        height: double.infinity,
        color: Colors.white70,
        child: Column(
          children: <Widget>[
            Flexible(
              flex: 1,
              child: InkWell(
                child: Container(
                  child: Align(
                    alignment: Alignment.topLeft,
                    child: Icon(Icons.close),
                  ),
                ),
                onTap: () {
                  Navigator.pop(context);
                },
              ),
            ),
            Flexible(
              flex: 15,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  Container(
                    width: 330,
                    height: 200,
                    alignment: Alignment.center,
                    child: Image.asset(
                      "assets/images/bestfood/cpzlogo.png",
                    ),
                  ),
                  SizedBox(
                    height: 15,
                  ),
                  Flexible(
                    child: SingleChildScrollView(
                      child: Form(
                          key: _formKey,
                          child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: <Widget>[
                                TextFormField(
                                  controller: edtFullName,
                                  showCursor: true,
                                  decoration: InputDecoration(
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.all(
                                          Radius.circular(10.0)),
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
                                        fontSize: defaultFontSize),
                                    hintText: "Full Name",
                                  ),
                                ),
                                SizedBox(
                                  height: 15,
                                ),
                                TextFormField(
                                  controller: edtPhoneNumber,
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
                                        fontSize: defaultFontSize),
                                    hintText: "Phone Number",
                                  ),
                                ),
                                SizedBox(
                                  height: 15,
                                ),
                                TextFormField(
                                  controller: edtEmail,
                                  showCursor: true,
                                  decoration: InputDecoration(
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.all(
                                          Radius.circular(10.0)),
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
                                    hintText: "Email",
                                  ),
                                ),

                                SizedBox(
                                  height: 15,
                                ),
                                Container(
                                  // decoration: ThemeHelper().inputBoxDecorationShaddow(),
                                  child: DropdownButtonFormField(
                                    // decoration: ThemeHelper().textInputDecoration('Sex', ''),
                                    decoration: InputDecoration(
                                      border: OutlineInputBorder(
                                        borderRadius: BorderRadius.all(
                                            Radius.circular(10.0)),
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
                                      hintText: "Gender",
                                    ),
                                    value: dropdownValue,
                                    items: spinnerItems.map<
                                        DropdownMenuItem<String>>((
                                        String value) {
                                      return DropdownMenuItem<String>(
                                        value: value,
                                        child: Text(value),
                                      );
                                    }).toList(),
                                    onChanged: (String? Selectedvalue) {
                                      setState(() {
                                        dropdownValue = Selectedvalue!;
                                        GenderValue = Selectedvalue;
                                      });
                                    },
                                  ),
                                ),
                                SizedBox(
                                  height: 15,
                                ),

                                Container(
                                  // decoration: ThemeHelper().inputBoxDecorationShaddow(),
                                  child: DropdownButtonFormField(
                                    // decoration: ThemeHelper().textInputDecoration('Sex', ''),
                                    decoration: InputDecoration(
                                      border: OutlineInputBorder(
                                        borderRadius: BorderRadius.all(
                                            Radius.circular(10.0)),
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
                                      hintText: "Location",
                                    ),
                                    value: _selectedId,
                                    onChanged: (String? newValue) {
                                      setState(() {
                                        _selectedId = newValue;
                                      });
                                    },
                                    items: _items.map<
                                        DropdownMenuItem<String>>((
                                        Locations item) {
                                      return DropdownMenuItem<String>(
                                        value: item.L_Id,
                                        child: Text(item.L_Name),
                                      );
                                    }).toList(),
                                  ),
                                ),

                                // Column(
                                //
                                //   mainAxisAlignment: MainAxisAlignment.center,
                                //   children: [
                                //     _items.isEmpty
                                //         ? CircularProgressIndicator()
                                //         : DropdownButton<String>(
                                //       hint: Text('Select an item'),
                                //       value: _selectedId,
                                //       onChanged: (String? newValue) {
                                //         setState(() {
                                //           _selectedId = newValue;
                                //         });
                                //       },
                                //       items: _items.map<DropdownMenuItem<String>>((Locations item) {
                                //         return DropdownMenuItem<String>(
                                //           value: item.L_Id,
                                //           child: Text(item.L_Name),
                                //         );
                                //       }).toList(),
                                //     ),
                                //   ],
                                // ),
                                SizedBox(
                                  height: 15,
                                ),

                                TextFormField(
                                  controller: edtUserName,
                                  showCursor: true,
                                  decoration: InputDecoration(
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.all(
                                          Radius.circular(10.0)),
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
                                    hintText: "Username",
                                  ),
                                ),
                                SizedBox(height: 15,),
                                TextFormField(
                                  controller: edtPassword,
                                  obscureText: _obscureText,
                                  validator: _validatePassword,
                                  showCursor: true,
                                  decoration: InputDecoration(
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.all(
                                          Radius.circular(10.0)),
                                      borderSide: BorderSide(
                                        width: 0,
                                        style: BorderStyle.none,
                                      ),
                                    ),
                                    filled: true,
                                    prefixIcon: Icon(
                                      Icons.lock_outline,
                                      color: Color(0xFF666666),
                                      size: defaultIconSize,
                                    ),
                                    suffixIcon: IconButton(
                                      icon: Icon(
                                        _obscureText ? Icons.visibility : Icons
                                            .visibility_off,
                                        color: Color(0xFF666666),
                                        size: defaultIconSize,
                                      ),
                                      onPressed: () {
                                        setState(() {
                                          _obscureText = !_obscureText;
                                        });
                                      },
                                    ),
                                    fillColor: Color(0xFFF2F3F5),
                                    hintStyle: TextStyle(
                                      color: Color(0xFF666666),
                                      fontFamily: defaultFontFamily,
                                      fontSize: defaultFontSize,
                                    ),
                                    hintText: "Password",
                                  ),
                                ),
                                SizedBox(height: 15,),
                                TextFormField(
                                  controller: edtConfirmPassword,
                                  obscureText: _obscureText,
                                  validator: _validateConfirmPassword,
                                  showCursor: true,
                                  decoration: InputDecoration(
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.all(
                                          Radius.circular(10.0)),
                                      borderSide: BorderSide(
                                        width: 0,
                                        style: BorderStyle.none,
                                      ),
                                    ),
                                    filled: true,
                                    prefixIcon: Icon(
                                      Icons.lock_outline,
                                      color: Color(0xFF666666),
                                      size: defaultIconSize,
                                    ),
                                    suffixIcon: IconButton(
                                      icon: Icon(
                                        _obscureText ? Icons.visibility : Icons
                                            .visibility_off,
                                        color: Color(0xFF666666),
                                        size: defaultIconSize,
                                      ),
                                      onPressed: () {
                                        setState(() {
                                          _obscureText = !_obscureText;
                                        });
                                      },
                                    ),
                                    fillColor: Color(0xFFF2F3F5),
                                    hintStyle: TextStyle(
                                      color: Color(0xFF666666),
                                      fontFamily: defaultFontFamily,
                                      fontSize: defaultFontSize,
                                    ),
                                    hintText: "Confirm Password",
                                  ),
                                ),
                                SizedBox(
                                  height: 20,
                                ),
                                // SignInButtonWidget(),
                                Container(
                                  width: double.infinity,
                                  decoration: new BoxDecoration(
                                    borderRadius: BorderRadius.all(
                                        Radius.circular(5.0)),
                                    boxShadow: <BoxShadow>[
                                      BoxShadow(
                                        color: Color(0xff66f6fb),
                                      ),
                                      BoxShadow(
                                        color: Color(0xff41b1f7),
                                      ),
                                    ],
                                    gradient: new LinearGradient(
                                        colors: [
                                          Color(0xff41b1f7),
                                          Color(0xff66f6fb)
                                        ],
                                        begin: const FractionalOffset(0.2, 0.2),
                                        end: const FractionalOffset(1.0, 1.0),
                                        stops: [0.0, 1.0],
                                        tileMode: TileMode.clamp),
                                  ),
                                  child: MaterialButton(
                                    highlightColor: Colors.transparent,
                                    splashColor: Color(0xff66f6fb),
                                    //shape: RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(5.0))),
                                    child: Padding(
                                      padding:
                                      const EdgeInsets.symmetric(
                                          vertical: 10.0, horizontal: 42.0),
                                      child: Text(
                                        "SIGN UP",
                                        style: TextStyle(
                                            color: Colors.white,
                                            fontSize: 25.0,
                                            fontFamily: "WorkSansBold"),
                                      ),
                                    ),
                                    // onPressed: _submit,
                                    onPressed: () async {
                                      // String lvFullname = edtFullName.text.toString();
                                      // String lvEmail = edtEmail.text.toString();
                                      // String lvUsername = edtUserName.text.toString();
                                      // String lvPassword = edtPassword.text.toString();
                                      //
                                      // final Map<String, dynamic>? response = await service.StudentRegistration(lvFullname,widget.Phonenumber,lvEmail,GenderValue!,
                                      //     _selectedId.toString(),lvUsername, lvPassword);
                                      //
                                      // if (response == null) {
                                      //   ScaffoldMessenger.of(context).showSnackBar(
                                      //     SnackBar(content: Text('SignUp failed, try again')),
                                      //   );
                                      //
                                      // } else {
                                      //   ScaffoldMessenger.of(context).showSnackBar(
                                      //     SnackBar(content: Text('Signed successfully')),
                                      //   );
                                      //   edtFullName.clear();
                                      //   edtEmail.clear();
                                      //   edtUserName.clear();
                                      // }
                                      signup();
                                    },

                                  ),
                                ),
                                if (isLoading)
                                  Center(
                                    child: CircularProgressIndicator(),

                                  ),

                                SizedBox(
                                  height: 10,
                                ),
                              ]
                          )
                      ),

                    ),
                  ),

                  // FacebookGoogleLogin()
                ],
              ),
            ),
            Flexible(
              flex: 1,
              child: Align(
                alignment: Alignment.bottomCenter,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: <Widget>[
                    Container(
                      child: Text(
                        "Already have an account? ",
                        style: TextStyle(
                          color: Color(0xFF666666),
                          fontFamily: defaultFontFamily,
                          fontSize: defaultFontSize,
                          fontStyle: FontStyle.normal,
                        ),
                      ),
                    ),
                    InkWell(
                      onTap: () {
                        Navigator.push(context, ScaleRoute(page: SignInPage()));
                      },
                      child: Container(
                        child: Text(
                          "Sign In",
                          style: TextStyle(
                            color: Color(0xff41b1f7),
                            fontFamily: defaultFontFamily,
                            fontSize: defaultFontSize,
                            fontStyle: FontStyle.normal,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }

  void startUploading() async {
    String lvFullname = edtFullName.text.toString();
    String lvPhonenumber = edtPhoneNumber.text.toString();
    String lvEmail = edtEmail.text.toString();
    String lvUsername = edtUserName.text.toString();
    String lvPassword = edtPassword.text.toString();

    final Map<String, dynamic>? response = await service.StudentRegistration(
        lvFullname,
        lvPhonenumber,
        // widget.Phonenumber,
        lvEmail,
        GenderValue!,
        _selectedId.toString(),
        lvUsername,
        lvPassword);

    if (response == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('SignUp failed, try again')),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Signed successfully')),
      );
      edtFullName.clear();
      edtEmail.clear();
      edtUserName.clear();
    }
  }
}
