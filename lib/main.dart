import 'package:careerpathtemplate/Services/NetworkHelper.dart';
import 'package:careerpathtemplate/widgets/BottomNavBarWidget.dart';
import 'package:flutter/material.dart';
import 'package:careerpathtemplate/pages/InstitutionDetailsPage.dart';
import 'package:careerpathtemplate/pages/PaymentPage_Apply.dart';
import 'package:careerpathtemplate/pages/HomePage.dart';
import 'package:careerpathtemplate/pages/SignInPage.dart';
import 'package:careerpathtemplate/pages/SignUpPage.dart';
import 'package:get_it/get_it.dart';

void setupLocatorService(){
  GetIt.instance.registerLazySingleton(() =>NetworkService());
  GetIt.instance<NetworkService>();
}
// void main() => runApp(MaterialApp(
//   debugShowCheckedModeBanner: false,
//   theme: ThemeData(fontFamily: 'Roboto', hintColor: Color(0xFFd0cece)),
//   home: SignInPage(),
// ));

void main() {
  runApp(MaterialApp(
    debugShowCheckedModeBanner: false,
    theme: ThemeData(fontFamily: 'Roboto', hintColor: Color(0xFFd0cece)),
    // home: SignInPage(),
    home: BottomNavBarWidget('','','','','',''),
  )
  );
  setupLocatorService();
}
