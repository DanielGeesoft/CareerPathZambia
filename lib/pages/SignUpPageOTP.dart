import 'package:careerpathtemplate/Services/AlertDialog.dart';
import 'package:careerpathtemplate/Services/NetworkHelper.dart';
import 'package:careerpathtemplate/animation/ScaleRoute.dart';
import 'package:careerpathtemplate/pages/SignInPage.dart';
import 'package:careerpathtemplate/pages/SignUpPage.dart';
import 'package:careerpathtemplate/widgets/BottomNavBarWidget.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get_it/get_it.dart';
import 'package:otp_text_field/otp_text_field.dart';
import 'package:otp_text_field/style.dart';

class SignUpPageOTP extends StatefulWidget {
  String Phonenumber;
  String OTPCode;
  SignUpPageOTP(this.Phonenumber, this.OTPCode,{Key? key,}) : super(key: key);

  @override
  _SignUpPageOTPPage createState() => _SignUpPageOTPPage();
}

class _SignUpPageOTPPage extends State<SignUpPageOTP> {

  bool _pinSuccess = false;
  NetworkService get service => GetIt.instance<NetworkService>();
  late String getpin;

  @override
  Widget build(BuildContext context) {
    String defaultFontFamily = 'Roboto-Light.ttf';
    double defaultFontSize = 14;
    double defaultIconSize = 17;

    return Scaffold(
      body: Container(
        padding: const EdgeInsets.only(left: 20, right: 20, top: 35, bottom: 30),
        width: double.infinity,
        height: double.infinity,
        color: Colors.white70,
        child: Column(
          children: <Widget>[
            Flexible(
              flex: 1,
              child: InkWell(
                child: Container(
                  child: const Align(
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
                  const SizedBox(
                    height: 15,
                  ),
                  SizedBox(
                      width: double.infinity,
                      child: Row(
                        children: <Widget>[
                          Icon(
                            Icons.info_outline,
                            color: const Color(0xFF666666),
                            size: defaultIconSize,
                          ),
                          Text(
                            // "Enter code received OPT code",
                            "Enter OPT code below",
                            style: TextStyle(
                              color: const Color(0xFF666666),
                              fontFamily: defaultFontFamily,
                              fontSize: defaultFontSize,
                              fontStyle: FontStyle.normal,
                            ),
                            textAlign: TextAlign.left,
                          ),
                        ],
                      )),
                  const SizedBox(
                    height: 15,
                  ),
                  OTPTextField(
                    length: 5,
                    width: 300,
                    fieldWidth: 50,
                    style: const TextStyle(
                        fontSize: 30
                    ),
                    textFieldAlignment: MainAxisAlignment.spaceAround,
                    fieldStyle: FieldStyle.underline,
                    onCompleted: (pin) {
                      setState(() {
                        _pinSuccess = true;
                        getpin =pin;
                      });
                    },
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  Text.rich(
                    TextSpan(
                      children: [
                        const TextSpan(
                          text: "If you didn't receive a code! ",
                          style: TextStyle(
                            color: Colors.black38,
                          ),
                        ),
                        TextSpan(
                          text: 'Resend',
                          recognizer: TapGestureRecognizer()
                            ..onTap = () {
                              RegenerateOTP();

                            },
                          style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.orange
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  Text(
                    // "Enter code received OPT code",
                    widget.OTPCode,
                    style: TextStyle(
                      color: const Color(0xFF111111),
                      fontFamily: defaultFontFamily,
                      fontSize: 20,
                      fontStyle: FontStyle.normal,
                    ),
                    textAlign: TextAlign.left,
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  // const SignInButtonWidget(),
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
                            "Verify",
                            style: TextStyle(
                                color: Colors.white,
                                fontSize: 20.0,
                                fontFamily: "WorkSansBold"),
                          ),
                        ),
                        // onPressed: () => {Navigator.push(context, ScaleRoute(page: SignUpPage(widget.Phonenumber)))},

                        onPressed: _pinSuccess ? () {
                        OTPVerification();
                      } : null,

                    ),
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  // const FacebookGoogleLogin()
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
                          color: const Color(0xFF666666),
                          fontFamily: defaultFontFamily,
                          fontSize: defaultFontSize,
                          fontStyle: FontStyle.normal,
                        ),
                      ),
                    ),
                    InkWell(
                      onTap: () {
                        Navigator.push(context, ScaleRoute(page:  SignInPage()));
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
          ],
        ),
      ),
    );
  }

  void OTPVerification() async {
    debugPrint("about to process OTPVerification");
    await service
        .VerifyOTP(getpin, false)
        .then((_otpverification) {

      if ((_otpverification.OTPCode == getpin)){
        Navigator.push(context, ScaleRoute(page: SignUpPage(widget.Phonenumber)));
      }if((_otpverification.OTPCode != getpin)){
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('OTP is incorrect')),
        );
        // showDialog(
        //     context: context,
        //     builder: (context){
        //       return const AlertDialog(
        //         title: Text("Error"),
        //         content: Text('OTP is incorrect'),
        //       );
        //     }
        // );
      }
    });
  }

  void RegenerateOTP() async{
    await service
        .RegenerateOTPCode(false)
        .then((_otpResult) {
      // pr.hide();
      if (_otpResult.OTPCode != null){
        showAlertDialog(context, "Message ", "Verification code resent successful.");
      }else{
        showAlertDialog(context, "Error", "OTP CODE failed").then((_) {
          return;
        });
      }
    });
  }
}
