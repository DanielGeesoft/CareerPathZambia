
import 'package:careerpathtemplate/widgets/AdvertsWidget.dart';
import 'package:careerpathtemplate/widgets/AdvertsxWidget.dart';
import 'package:flutter/material.dart';


class ScholarshipsPage extends StatefulWidget {
  const ScholarshipsPage({super.key});

  @override
  _ScholarshipsPageState createState() => _ScholarshipsPageState();
}
class _ScholarshipsPageState extends State<ScholarshipsPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFFFAFAFA),
        elevation: 0,
        title: const Text(
          "Scholarships",
          style: TextStyle(
              color: Color(0xFF3a3737),
              fontSize: 16,
              fontWeight: FontWeight.w500),
        ),

      ),
      body: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            // AdvertsWidget(),
            AdvertsCarousel(),
            const Divider(color: Colors.grey, height: 1,),
            const SizedBox(height: 8,),
            InkWell(
              onTap: () {
                //  Navigator.push(context, ScaleRoute(page: FoodOrderPage()));
              },
              child: Container(
                width: 350.0,
                height: 45.0,
                decoration: BoxDecoration(
                  color: Colors.white54,
                  border: Border.all(color: Colors.black12, width: 2.0),
                  borderRadius: BorderRadius.circular(10.0),
                ),
                child: const Center(
                  child: Text(
                    'Coming Soon',
                    style: TextStyle(
                        fontSize: 18.0,
                        color: Colors.black54,
                        fontWeight: FontWeight.w400),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20,),

            // InkWell(
            //   onTap: () {
            //     //  Navigator.push(context, ScaleRoute(page: FoodOrderPage()));
            //   },
            //   child: Container(
            //     width: 350.0,
            //     height: 45.0,
            //     decoration: BoxDecoration(
            //       color: Colors.white54,
            //       border: Border.all(color: Colors.black12, width: 2.0),
            //       borderRadius: BorderRadius.circular(10.0),
            //     ),
            //     child: const Center(
            //       child: Text(
            //         'Batchelors Degree',
            //         style: TextStyle(
            //             fontSize: 18.0,
            //             color: Colors.black54,
            //             fontWeight: FontWeight.w400),
            //       ),
            //     ),
            //   ),
            // ),

            // SizedBox(height: 20,),
            //
            // InkWell(
            //   onTap: () {
            //     //  Navigator.push(context, ScaleRoute(page: FoodOrderPage()));
            //   },
            //   child: Container(
            //     width: 350.0,
            //     height: 45.0,
            //     decoration: BoxDecoration(
            //       color: Colors.white54,
            //       border: Border.all(color: Colors.black12, width: 2.0),
            //       borderRadius: BorderRadius.circular(10.0),
            //     ),
            //     child: const Center(
            //       child: Text(
            //         'Diploma',
            //         style: TextStyle(
            //             fontSize: 18.0,
            //             color: Colors.black54,
            //             fontWeight: FontWeight.w400),
            //       ),
            //     ),
            //   ),
            // ),
            //
            // SizedBox(height: 20,),
            //
            // InkWell(
            //   onTap: () {
            //     //  Navigator.push(context, ScaleRoute(page: FoodOrderPage()));
            //   },
            //   child: Container(
            //     width: 350.0,
            //     height: 45.0,
            //     decoration: BoxDecoration(
            //       color: Colors.white54,
            //       border: Border.all(color: Colors.black12, width: 2.0),
            //       borderRadius: BorderRadius.circular(10.0),
            //     ),
            //     child: const Center(
            //       child: Text(
            //         'Certificates',
            //         style: TextStyle(
            //             fontSize: 18.0,
            //             color: Colors.black54,
            //             fontWeight: FontWeight.w400),
            //       ),
            //     ),
            //   ),
            // ),
          ],
        ),
      ),
      //bottomNavigationBar: BottomNavBarWidget(),
    );
  }
}