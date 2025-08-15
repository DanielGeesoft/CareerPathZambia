import 'dart:ffi';

import 'package:careerpathtemplate/Services/AlertDialog.dart';
import 'package:careerpathtemplate/Services/NetworkHelper.dart';
import 'package:careerpathtemplate/animation/ScaleRoute.dart';
import 'package:careerpathtemplate/pages/SignInPage.dart';
import 'package:careerpathtemplate/pages/SignUpPage.dart';
import 'package:careerpathtemplate/pages/SignUpPageOTP.dart';
import 'package:careerpathtemplate/widgets/BottomNavBarWidget.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get_it/get_it.dart';

class PaymentNumber extends StatefulWidget {
  const PaymentNumber({Key? key}) : super(key: key);

  @override
  _SignUpPagePhoneNoPage createState() => _SignUpPagePhoneNoPage();
}

class _SignUpPagePhoneNoPage extends State<PaymentNumber> {

  final double _headerHeight = 250;
  final Key _formKey = GlobalKey<FormState>();

  // late ProgressDialog pr;
  NetworkService get service => GetIt.instance<NetworkService>();
  TextEditingController editPhoneNoController = TextEditingController();


  @override
  initState(){
    super.initState();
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
                  Container(
                    margin: const EdgeInsets.fromLTRB(10, 20, 10, 20),
                    //child: Text('Don\'t have an account? Create'),
                    child: Text.rich(
                        TextSpan(
                            children: [
                              const TextSpan(
                                  text: "Make payment of"),
                              TextSpan(
                                text: ' K150',
                                recognizer: TapGestureRecognizer()
                                  ..onTap = () {
                                    // Navigator.push(context, MaterialPageRoute(builder: (context) => const TermsofUsePage()));
                                  },
                                style: TextStyle(
                                  fontSize: 20.0,fontWeight: FontWeight.bold, color: Theme.of(context).colorScheme.secondary,),
                              ),
                              const TextSpan(
                                  text: " to complete application"),
                            ]
                        )
                    ),
                  ),
                  Flexible(
                    child: SingleChildScrollView(
                      child: Form(
                          key: _formKey,
                          child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: <Widget>[
                                TextFormField(
                                  controller: editPhoneNoController,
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
                                      Icons.phone,
                                      color: const Color(0xFF666666),
                                      size: defaultIconSize,
                                    ),
                                    fillColor: const Color(0xFFF2F3F5),
                                    hintStyle: TextStyle(
                                        color: const Color(0xFF666666),
                                        fontFamily: defaultFontFamily,
                                        fontSize: defaultFontSize),
                                    hintText: "Phone Number",
                                  ),
                                ),
                                const SizedBox(
                                  height: 20,
                                ),

                                Container(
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
                                          "Make Payment",
                                          style: TextStyle(
                                              color: Colors.white,
                                              fontSize: 20.0,
                                              fontFamily: "WorkSansBold"),
                                        ),
                                      ),
                                      // onPressed: (){GenerateOTP();}
                                    onPressed: () {
                                      // Pass the text to the next screen
                                    },
                                      // onPressed: (){Navigator.push(context, ScaleRoute(page: SignUpPageOTP(text: _controller.text)));}
                                  ),
                                  // onPressed: () => {}
                                ),
                                const SizedBox(
                                  height: 20,
                                ),
                                /*
                                Container(
                                  margin: const EdgeInsets.fromLTRB(10, 20, 10, 20),
                                  //child: Text('Don\'t have an account? Create'),
                                  child: Text.rich(
                                      TextSpan(
                                          children: [
                                            const TextSpan(
                                                text: "By continuing, I accept the terms of "),
                                            TextSpan(
                                              text: ' User Agreement ',
                                              recognizer: TapGestureRecognizer()
                                                ..onTap = () {
                                                  // Navigator.push(context, MaterialPageRoute(builder: (context) => const TermsofUsePage()));
                                                },
                                              style: TextStyle(
                                                  fontWeight: FontWeight.bold, color: Theme
                                                  .of(context)
                                                  .colorScheme
                                                  .secondary),
                                            ),
                                            const TextSpan(
                                                text: " and consent to the processing of my personal information in accordance with the terms of the "),
                                            TextSpan(
                                              text: ' Privacy Policy ',
                                              recognizer: TapGestureRecognizer()
                                                ..onTap = () {
                                                  // Navigator.push(context, MaterialPageRoute(builder: (context) => const PrivacyPolicyPage()));
                                                },
                                              style: TextStyle(
                                                  fontWeight: FontWeight.bold, color: Theme
                                                  .of(context)
                                                  .colorScheme
                                                  .secondary),
                                            ),
                                          ]
                                      )
                                  ),
                                ),
                                */
                              ]
                          )
                      ),

                    ),
                  ),

                  // FacebookGoogleLogin()
                ],
              ),
            ),
            /*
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
                          color: const Color(0xFF666666),
                          fontFamily: defaultFontFamily,
                          fontSize: defaultFontSize,
                          fontStyle: FontStyle.normal,
                        ),
                      ),
                    ),
                    InkWell(
                      onTap: () {
                        Navigator.push(context, ScaleRoute(page: const SignInPage()));
                      },
                      child: Container(
                        child: Text(
                          "Sign In",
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
            */
          ],
        ),
      ),
    );
  }
  void GenerateOTP() async{
    //if (_formKey.currentState.validate()) {

    String mobile = editPhoneNoController.text.toString();
    // if(mobile.length < 8){
    //   showAlertDialog(context, "Error", "Mobile number should be at least 8 characters");
    //   return;
    // }else{
      debugPrint("about to process OTP");
      await service
          .GenerateOTPCode(mobile, false)
          .then((_otpResult) {
        // pr.hide();
        if (_otpResult.OTPCode != null){
          // Navigator.push(context, ScaleRoute(page: SignUpPageOTP(editPhoneNoController.text, _otpResult.OTPCode)));
          Navigator.push(context, ScaleRoute(page: SignUpPage(editPhoneNoController.text)));
          print(_otpResult.OTPCode);
        }else{
          showAlertDialog(context, "Error", "OTP CODE failed").then((_) {
            return;
          });
        }

      });
    }

    //}
  }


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
              "Next",
              style: TextStyle(
                  color: Colors.white,
                  fontSize: 20.0,
                  fontFamily: "WorkSansBold"),
            ),
          ),
          onPressed: () =>
          {
            // Navigator.push(context, ScaleRoute(page: SignUpPageOTP('')))
          }),
      // onPressed: () => {}),
    );
  }
}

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