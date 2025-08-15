import 'package:careerpathtemplate/widgets/AdvertsWidget.dart';
import 'package:careerpathtemplate/widgets/AdvertsxWidget.dart';
import 'package:careerpathtemplate/widgets/AnnouncementsWidget.dart';
import 'package:flutter/material.dart';
import 'package:careerpathtemplate/animation/ScaleRoute.dart';
import 'package:careerpathtemplate/pages/SignInPage.dart';
import 'package:careerpathtemplate/widgets/BestFoodWidget.dart';
import 'package:careerpathtemplate/widgets/BottomNavBarWidget.dart';
import 'package:careerpathtemplate/widgets/PopularFoodsWidget.dart';
import 'package:careerpathtemplate/widgets/SearchWidget.dart';
import 'package:careerpathtemplate/widgets/TopMenus.dart';
import 'package:flutter/services.dart';

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}
class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xFFFAFAFA),
        elevation: 0,
        title: Text(
          "Welcome To Career Path Zambia",
          style: TextStyle(
              color: Color(0xFF3a3737),
              fontSize: 16,
              fontWeight: FontWeight.w500),
        ),
        // actions: <Widget>[
        //   Image.asset("assets/images/bestfood/devicon.png",)
          // IconButton(
          //     icon: Icon(
          //       Icons.notifications_none,
          //       color: Color(0xFF3a3737),
          //     ),
          //     onPressed: () {Navigator.push(context, ScaleRoute(page: SignInPage()));})
        // ], systemOverlayStyle: SystemUiOverlayStyle.dark,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: <Widget>[
            // SearchWidget(),
            Container(
              width: 530,
              height: 300,
              alignment: Alignment.center,
              child: Image.asset(
                "assets/images/bestfood/cpzlogo.png",
              ),
            ),
            AdvertsCarousel(),
            // AdvertsWidget(),
            // BestFoodWidget(),
            AnnouncementsWidget(),
          ],
        ),
      ),
      // bottomNavigationBar: BottomNavBarWidget(),
    );
  }
}
