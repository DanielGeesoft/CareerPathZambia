import 'dart:convert';

import 'package:careerpathtemplate/Services/AlertDialog.dart';
import 'package:careerpathtemplate/Services/NetworkHelper.dart';
import 'package:careerpathtemplate/animation/ScaleRoute.dart';
import 'package:careerpathtemplate/models/Courses.dart';
import 'package:careerpathtemplate/models/IntPrograms.dart';
import 'package:careerpathtemplate/pages/SignUpPage.dart';
import 'package:careerpathtemplate/pages/SignUpPagePhoneNo.dart';
import 'package:careerpathtemplate/widgets/BottomNavBarWidget.dart';
import 'package:careerpathtemplate/widgets/BottomNavBarWidget_Profile.dart';
import 'package:careerpathtemplate/widgets/InstitutionsOfferingProgram.dart';
import 'package:crypto/crypto.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get_it/get_it.dart';

class SignInPage_Apply_Programs extends StatefulWidget {
  final IntPrograms intPrograms;
  SignInPage_Apply_Programs({required this.intPrograms});
  // const SignInPage_Apply({super.key});

  @override
  _SignInPageState createState() => _SignInPageState();
}

class _SignInPageState extends State<SignInPage_Apply_Programs> {

  final TextEditingController edtUserName = TextEditingController();
  final TextEditingController edtPassword = TextEditingController();
  late TextEditingController loginValue;

  bool _obscureText = true;
  bool isLoading = false;
  final _formKey = GlobalKey<FormState>();

  String generateMD5(String input) {
    return md5.convert(utf8.encode(input)).toString();
  }

  NetworkService get service => GetIt.instance<NetworkService>();

  // Simulate a login process
  Future<void> login() async {
    processLogin();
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
  void initState(){
    super.initState();
    loginValue = TextEditingController(text: '1');
  }

  // void login()async{
  //   processLogin();
  // }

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
                                  controller: edtUserName,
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
                                        fontSize: defaultFontSize),
                                    hintText: "User Name",
                                  ),
                                ),
                                SizedBox(
                                  height: 15,
                                ),
                                TextFormField(
                                  controller: edtPassword,
                                  obscureText: _obscureText,
                                  showCursor: true,
                                  decoration: InputDecoration(
                                    border: const OutlineInputBorder(
                                      borderRadius: BorderRadius.all(Radius.circular(10.0)),
                                      borderSide: BorderSide(
                                        width: 0,
                                        style: BorderStyle.none,
                                      ),
                                    ),
                                    filled: true,
                                    prefixIcon: Icon(
                                      Icons.lock_outline,
                                      color: const Color(0xFF666666),
                                      size: defaultIconSize,
                                    ),
                                    suffixIcon: IconButton(
                                      icon: Icon(
                                        _obscureText ? Icons.visibility : Icons.visibility_off,
                                        color: Color(0xFF666666),
                                        size: defaultIconSize,
                                      ),
                                      onPressed: () {
                                        setState(() {
                                          _obscureText = !_obscureText;
                                        });
                                      },
                                    ),
                                    fillColor: const Color(0xFFF2F3F5),
                                    hintStyle: TextStyle(
                                      color: const Color(0xFF666666),
                                      fontFamily: defaultFontFamily,
                                      fontSize: defaultFontSize,
                                    ),
                                    hintText: "Password",
                                  ),
                                ),
                                SizedBox(
                                  height: 15,
                                ),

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
                                        "SIGN IN",
                                        style: TextStyle(
                                            color: Colors.white,
                                            fontSize: 25.0,
                                            fontFamily: "WorkSansBold"),
                                      ),
                                    ),
                                    // onPressed: () => {Navigator.push(context, MaterialPageRoute(builder:(context) => BottomNavBarWidget('','','','','')),)}
                                    onPressed: () {
                                      login();
                                    },
                                  ),
                                ),
                                // Show the loading indicator on top of the UI if _isLoading is true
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
                        "Don't have an account? ",
                        style: TextStyle(
                          color: const Color(0xFF666666),
                          fontFamily: defaultFontFamily,
                          fontSize: defaultFontSize,
                          fontStyle: FontStyle.normal,
                        ),
                      ),
                    ),
                    InkWell(
                      onTap: () => {
                        Navigator.push(context, ScaleRoute(page: const SignUpPagePhoneNo()))
                      },
                      child: Container(
                        child: Text(
                          "Sign Up",
                          style: TextStyle(
                            color: const Color(0xff41b1f7),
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
  void processLogin() async {
    if (edtUserName != null){
      String lvusername = edtUserName.text.toString();
      String password = edtPassword.text.toString();
      if (lvusername.length < 2) {
        showAlertDialog(
            context, "Error", "Invalid UserName");
        setState(() {
        });
        return;
      }else if (password.length < 2){
        showAlertDialog(
            context, "Error", "Invalid Password");
        // pr.hide();
        return;
      } else {
        debugPrint("about to process Login");
        setState(() {
          isLoading = true;
        });
        String hashedPassword = generateMD5(password);
        await service
            .doLogin(lvusername, password,false)
            .then((loginResult) {

          if ((loginResult.Username==lvusername)&&(loginResult.Password==hashedPassword)){
            Navigator.push(context, MaterialPageRoute(builder:(context) => CourseDetailsPage(loginResult.ID, value: widget.intPrograms,)),);
          }
          // else if((_loginResult.Active=="1")&&(_loginResult.AccountType=="Showbiz")&&(_loginResult.Password==hashedPassword)){
          //   Navigator.push(context, MaterialPageRoute(builder:(context) =>ShowbizHomePage(_loginResult.ID,_loginResult.Fullname)),);
          // }else if((_loginResult.Active=="1")&&(_loginResult.AccountType=="Chillax")&&(_loginResult.Password==hashedPassword)) {
          //   Navigator.push(context, MaterialPageRoute(builder: (context) => ChillazHomePage(_loginResult.ID, _loginResult.Fullname)),);
          // }
          else{
            print("Check Userame and Password");
            showAlertDialog(context, "Error", "Login failed,please try again!").then((_){
              setState(() {
                isLoading = false;
              });
              return;
            });
          }
        });
      }
    }
  }
}
/*
class SignInButtonWidget extends StatelessWidget {
  const SignInButtonWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        borderRadius: BorderRadius.all(Radius.circular(5.0)),
        boxShadow: <BoxShadow>[
          BoxShadow(
            color: Color(0xff66f6fb),
          ),
          BoxShadow(
            color: Color(0xff41b1f7),
          ),
        ],
        gradient: LinearGradient(
            colors: [Color(0xff41b1f7), Color(0xff66f6fb)],
            begin: FractionalOffset(0.2, 0.2),
            end: FractionalOffset(1.0, 1.0),
            stops: [0.0, 1.0],
            tileMode: TileMode.clamp),
      ),
      child: MaterialButton(
          highlightColor: Colors.transparent,
          splashColor: const Color(0xff41b1f7),
          //shape: RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(5.0))),
          child: const Padding(
            padding:
            EdgeInsets.symmetric(vertical: 10.0, horizontal: 42.0),
            child: Text(
              "SIGN IN",
              style: TextStyle(
                  color: Colors.white,
                  fontSize: 25.0,
                  fontFamily: "WorkSansBold"),
            ),
          ),
          onPressed: () => {Navigator.push(context, ScaleRoute(page:  BottomNavBarWidget()))}),
    );
  }
}
*/
/*
class FacebookGoogleLogin extends StatelessWidget {
  const FacebookGoogleLogin({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
        child: Column(
          children: <Widget>[
            Padding(
              padding: const EdgeInsets.only(top: 10.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  Container(
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                          colors: [
                            Colors.black12,
                            Colors.black54,
                          ],
                          begin: FractionalOffset(0.0, 0.0),
                          end: FractionalOffset(1.0, 1.0),
                          stops: [0.0, 1.0],
                          tileMode: TileMode.clamp),
                    ),
                    width: 100.0,
                    height: 1.0,
                  ),
                  const Padding(
                    padding: EdgeInsets.only(left: 15.0, right: 15.0),
                    child: Text(
                      "Or",
                      style: TextStyle(
                          color: Color(0xFF2c2b2b),
                          fontSize: 16.0,
                          fontFamily: "WorkSansMedium"),
                    ),
                  ),
                  Container(
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                          colors: [
                            Colors.black54,
                            Colors.black12,
                          ],
                          begin: FractionalOffset(0.0, 0.0),
                          end: FractionalOffset(1.0, 1.0),
                          stops: [0.0, 1.0],
                          tileMode: TileMode.clamp),
                    ),
                    width: 100.0,
                    height: 1.0,
                  ),
                ],
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                Padding(
                  padding: const EdgeInsets.only(top: 10.0, right: 40.0),
                  child: GestureDetector(
                    onTap: () {},
                    child: Container(
                      padding: const EdgeInsets.all(15.0),
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: Color(0xFFf7418c),
                      ),
                      child: const Icon(
                        FontAwesomeIcons.facebookF,
                        color: Color(0xFFFFFFFF),
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 10.0),
                  child: GestureDetector(
                    onTap: () => {},
                    child: Container(
                      padding: const EdgeInsets.all(15.0),
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: Color(0xFFf7418c),
                      ),
                      child: const Icon(
                        FontAwesomeIcons.google,
                        color: Color(0xFFFFFFFF),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ));
  }
}
*/