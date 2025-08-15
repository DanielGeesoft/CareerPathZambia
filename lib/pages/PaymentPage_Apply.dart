import 'package:careerpathtemplate/animation/ScaleRoute.dart';
import 'package:careerpathtemplate/pages/PaymentNumber.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';

class PaymentPage_Apply extends StatefulWidget {
  @override
  _PaymentPage_ApplyState createState() => _PaymentPage_ApplyState();
}

class _PaymentPage_ApplyState extends State<PaymentPage_Apply> {
  int counter = 3;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          backgroundColor: Color(0xFFFAFAFA),
          elevation: 0,
          leading: IconButton(
            icon: Icon(
              Icons.arrow_back_ios,
              color: Color(0xFF3a3737),
            ),
            onPressed: () => Navigator.of(context).pop(),
          ),
          title: Center(
            child: Text(
              "Payments",
              style: TextStyle(
                  color: Color(0xFF3a3737),
                  fontWeight: FontWeight.w600,
                  fontSize: 18),
              textAlign: TextAlign.center,
            ),
          ),
          actions: <Widget>[
            // CartIconWithBadge(),
          ], systemOverlayStyle: SystemUiOverlayStyle.dark,
        ),
        body: SingleChildScrollView(
          child: Container(
            padding: EdgeInsets.all(15),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Container(
                  padding: EdgeInsets.only(left: 5),
                  child: Text(
                    "Payment Method",
                    style: TextStyle(
                        fontSize: 20,
                        color: Color(0xFF3a3a3b),
                        fontWeight: FontWeight.w600),
                    textAlign: TextAlign.left,
                  ),
                ),
                SizedBox(
                  height: 10,
                ),
                Container(
                  width: double.infinity,
                  height: 130,
                  decoration: BoxDecoration(boxShadow: [
                    BoxShadow(
                      color: Color(0xFFfae3e2).withOpacity(0.3),
                      spreadRadius: 1,
                      blurRadius: 1,
                      offset: Offset(0, 1),
                    ),
                  ]),
                  child: Card(
                      color: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: const BorderRadius.all(
                          Radius.circular(5.0),
                        ),
                      ),
                      child: InkWell(
                          onTap: () {Navigator.push(context, ScaleRoute(page: PaymentNumber()));},
                          child: Container(
                            alignment: Alignment.center,
                            padding: EdgeInsets.only(left: 5, right: 5, top: 10, bottom: 10),
                            child: Row(
                              mainAxisSize: MainAxisSize.max,
                              children: <Widget>[
                                Container(
                                  child: Align(
                                    alignment: Alignment.centerLeft,
                                    child: Center(
                                        child: Image.asset(
                                          "assets/images/bestfood/airtel.jpg",
                                          width: 110,
                                          height: 100,
                                        )),
                                  ),
                                ),

                                Container(
                                  child: Text(
                                    "Airtel Money",
                                    style: TextStyle(
                                        fontSize: 22,
                                        color: Color(0xFF3a3a3b),
                                        fontWeight: FontWeight.w400),
                                    textAlign: TextAlign.left,
                                  ),
                                ),
                              ],
                            ),
                          )
                      )
                  ),
                ),
                SizedBox(
                  height: 10,
                ),
                Container(
                  width: double.infinity,
                  height: 130,
                  decoration: BoxDecoration(boxShadow: [
                    BoxShadow(
                      color: Color(0xFFfae3e2).withOpacity(0.3),
                      spreadRadius: 1,
                      blurRadius: 1,
                      offset: Offset(0, 1),
                    ),
                  ]),
                  child: Card(
                      color: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: const BorderRadius.all(
                          Radius.circular(5.0),
                        ),
                      ),
                      child: InkWell(
                          onTap: () {Navigator.push(context, ScaleRoute(page: PaymentNumber()));},
                          child: Container(
                            alignment: Alignment.center,
                            padding: EdgeInsets.only(left: 5, right: 5, top: 10, bottom: 10),
                            child: Row(
                              mainAxisSize: MainAxisSize.max,
                              children: <Widget>[
                                Container(
                                  child: Align(
                                    alignment: Alignment.centerLeft,
                                    child: Center(
                                        child: Image.asset(
                                          "assets/images/bestfood/mtn.jpg",
                                          width: 110,
                                          height: 100,
                                        )),
                                  ),
                                ),

                                Container(
                                  child: Text(
                                    "MTN MoMo",
                                    style: TextStyle(
                                        fontSize: 22,
                                        color: Color(0xFF3a3a3b),
                                        fontWeight: FontWeight.w400),
                                    textAlign: TextAlign.left,
                                  ),
                                ),
                              ],
                            ),
                          )
                      ),
                  ),
                ),
                SizedBox(
                  height: 10,
                ),
                Container(
                  width: double.infinity,
                  height: 130,
                  decoration: BoxDecoration(boxShadow: [
                    BoxShadow(
                      color: Color(0xFFfae3e2).withOpacity(0.3),
                      spreadRadius: 1,
                      blurRadius: 1,
                      offset: Offset(0, 1),
                    ),
                  ]),
                  child: Card(
                      color: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: const BorderRadius.all(
                          Radius.circular(5.0),
                        ),
                      ),
                      child: InkWell(
                          onTap: () {Navigator.push(context, ScaleRoute(page: PaymentNumber()));},
                          child: Container(
                            alignment: Alignment.center,
                            padding: EdgeInsets.only(left: 5, right: 5, top: 10, bottom: 10),
                            child: Row(
                              mainAxisSize: MainAxisSize.max,
                              children: <Widget>[
                                Container(
                                  child: Align(
                                    alignment: Alignment.centerLeft,
                                    child: Center(
                                        child: Image.asset(
                                          "assets/images/bestfood/zamtel.jpg",
                                          width: 110,
                                          height: 100,
                                        )),
                                  ),
                                ),

                                Container(
                                  child: Text(
                                    "Zamtel Money",
                                    style: TextStyle(
                                        fontSize: 22,
                                        color: Color(0xFF3a3a3b),
                                        fontWeight: FontWeight.w400),
                                    textAlign: TextAlign.left,
                                  ),
                                ),
                              ],
                            ),
                          )
                      ),
                  ),
                ),
                SizedBox(
                  height: 10,
                ),
                Container(
                  width: double.infinity,
                  height: 130,
                  decoration: BoxDecoration(boxShadow: [
                    BoxShadow(
                      color: Color(0xFFfae3e2).withOpacity(0.3),
                      spreadRadius: 1,
                      blurRadius: 1,
                      offset: Offset(0, 1),
                    ),
                  ]),
                  child: Card(
                      color: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: const BorderRadius.all(
                          Radius.circular(5.0),
                        ),
                      ),
                      child: Container(
                        alignment: Alignment.center,
                        padding: EdgeInsets.only(left: 5, right: 5, top: 10, bottom: 10),
                        child: Row(
                          mainAxisSize: MainAxisSize.max,
                          children: <Widget>[
                            Container(
                              child: Align(
                                alignment: Alignment.centerLeft,
                                child: Center(
                                    child: Image.asset(
                                      "assets/images/bestfood/tingg.png",
                                      width: 110,
                                      height: 100,
                                    )),
                              ),
                            ),

                            Container(
                              child: Text(
                                "Tingg",
                                style: TextStyle(
                                    fontSize: 22,
                                    color: Color(0xFF3a3a3b),
                                    fontWeight: FontWeight.w400),
                                textAlign: TextAlign.left,
                              ),
                            ),
                          ],
                        ),
                      )),
                ),
                SizedBox(
                  height: 10,
                ),

              ],
            ),
          ),
        ));
  }
}
