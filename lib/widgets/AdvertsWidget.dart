import 'dart:convert';

import 'package:careerpathtemplate/animation/ScaleRoute.dart';
import 'package:careerpathtemplate/models/Adverts.dart';
import 'package:careerpathtemplate/pages/InstitutionDetailsPage.dart';
// import 'package:careerpathtemplate/pages/InstitutionsPage.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart';

class AdvertsWidget extends StatefulWidget {
  const AdvertsWidget({super.key});

  @override
  _AdvertsWidgetState createState() => _AdvertsWidgetState();
}

class _AdvertsWidgetState extends State<AdvertsWidget> {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 200,
      width: double.infinity,
      child: Column(
        children: <Widget>[
          const AdvertsTitle(),
          Expanded(
            //child: PopularSchoolsItems(),
            child: FutureBuilder<List<Adverts>>(
              future: downloadJSON(),
              //we pass a BuildContext and an AsyncSnapshot object which is an
              //Immutable representation of the most recent interaction with
              //an asynchronous computation.
              builder: (context, snapshot) {
                if (snapshot.hasData) {
                  List<Adverts>? adverts = snapshot.data;
                  return AdvertsTiles(adverts!);
                } else if (snapshot.hasError) {
                  return Text('${snapshot.error}');
                }
                //return  a circular progress indicator.
                return const CircularProgressIndicator();
              },
            ),
          )
        ],
      ),
    );
  }
}

class AdvertsTiles extends StatelessWidget {

  final List<Adverts> adverts;
  const AdvertsTiles(this.adverts, {super.key});

  @override
  Widget build(context) {
    return SizedBox(
      // height: 180,
       width: double.infinity,
      child: ListView.builder(
        //itemCount: adverts.length,
        itemBuilder: (context, int currentIndex) {
          return createViewItem(adverts[currentIndex], context);
        },
      ),
    );

  }

  @override
  Widget createViewItem( Adverts adverts,BuildContext context) {
    return
       CarouselSlider(
        items: [
          //1st Image of Slider
          InkWell(
            onTap: (){
              showDialog(
                context: context,
                builder: (context) {
                  return Dialog(
                      shape: RoundedRectangleBorder(
                          borderRadius:
                          BorderRadius.circular(10.0),
                      ),
                  child: SizedBox(
                  height: 300,
                  width:double.infinity,
                  child: Padding(
                  padding: const EdgeInsets.all(5.0),
                  child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                    // const Text("Career Path",style: TextStyle(fontSize: 20.0,fontWeight:FontWeight.bold,color: Colors.black),),
                    //   const SizedBox(height: 20,),
                      Column(
                          children: <Widget>[
                            Padding(
                              padding:
                              const EdgeInsets.only(left: 3.0,right: 3.0),
                              child: Image.network(adverts.AdvertImage),
                              ),
                          ]
                      )
                      ]
                  )
                  ),
                  ),
                  );
                }
              );
            },
            child: Container(
              margin: const EdgeInsets.all(6.0),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8.0),
                image: DecorationImage(
                  image: NetworkImage(adverts.AdvertImage),
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),

          //2nd Image of Slider
          InkWell(
            onTap: (){
              showDialog(
                  context: context,
                  builder: (context) {
                    return Dialog(
                      shape: RoundedRectangleBorder(
                        borderRadius:
                        BorderRadius.circular(10.0),
                      ),
                      child: SizedBox(
                        height: 300,
                        width:double.infinity,
                        child: Padding(
                            padding: const EdgeInsets.all(5.0),
                            child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  // const Text("Career Path",style: TextStyle(fontSize: 20.0,fontWeight:FontWeight.bold,color: Colors.black),),
                                  //   const SizedBox(height: 20,),
                                  Column(
                                      children: <Widget>[
                                        Padding(
                                          padding:
                                          const EdgeInsets.only(left: 3.0,right: 3.0),
                                          child: Image.network(adverts.AdvertImage2),
                                        ),
                                      ]
                                  )
                                ]
                            )
                        ),
                      ),
                    );
                  }
              );
            },
            child: Container(
              margin: const EdgeInsets.all(6.0),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8.0),
                image: DecorationImage(
                  image: NetworkImage(adverts.AdvertImage2),
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),

          //3rd Image of Slider
          InkWell(
            onTap: (){
              showDialog(
                  context: context,
                  builder: (context) {
                    return Dialog(
                      shape: RoundedRectangleBorder(
                        borderRadius:
                        BorderRadius.circular(10.0),
                      ),
                      child: SizedBox(
                        height: 300,
                        width:double.infinity,
                        child: Padding(
                            padding: const EdgeInsets.all(5.0),
                            child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  // const Text("Career Path",style: TextStyle(fontSize: 20.0,fontWeight:FontWeight.bold,color: Colors.black),),
                                  //   const SizedBox(height: 20,),
                                  Column(
                                      children: <Widget>[
                                        Padding(
                                          padding:
                                          const EdgeInsets.only(left: 3.0,right: 3.0),
                                          child: Image.network(adverts.AdvertImage3),
                                        ),
                                      ]
                                  )
                                ]
                            )
                        ),
                      ),
                    );
                  }
              );
            },
            child: Container(
              margin: const EdgeInsets.all(6.0),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8.0),
                image: DecorationImage(
                  image: NetworkImage(adverts.AdvertImage3),
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),

          //4th Image of Slider
          InkWell(
            onTap: (){
              showDialog(
                  context: context,
                  builder: (context) {
                    return Dialog(
                      shape: RoundedRectangleBorder(
                        borderRadius:
                        BorderRadius.circular(10.0),
                      ),
                      child: SizedBox(
                        height: 300,
                        width:double.infinity,
                        child: Padding(
                            padding: const EdgeInsets.all(5.0),
                            child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  // const Text("Career Path",style: TextStyle(fontSize: 20.0,fontWeight:FontWeight.bold,color: Colors.black),),
                                  //   const SizedBox(height: 20,),
                                  Column(
                                      children: <Widget>[
                                        Padding(
                                          padding:
                                          const EdgeInsets.only(left: 3.0,right: 3.0),
                                          child: Image.network(adverts.AdvertImage4),
                                        ),
                                      ]
                                  )
                                ]
                            )
                        ),
                      ),
                    );
                  }
              );
            },
            child: Container(
              margin: const EdgeInsets.all(6.0),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8.0),
                image: DecorationImage(
                  image: NetworkImage(adverts.AdvertImage4),
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),

          //5th Image of Slider
          InkWell(
            onTap: (){
              showDialog(
                  context: context,
                  builder: (context) {
                    return Dialog(
                      shape: RoundedRectangleBorder(
                        borderRadius:
                        BorderRadius.circular(10.0),
                      ),
                      child: SizedBox(
                        height: 300,
                        width:double.infinity,
                        child: Padding(
                            padding: const EdgeInsets.all(5.0),
                            child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  // const Text("Career Path",style: TextStyle(fontSize: 20.0,fontWeight:FontWeight.bold,color: Colors.black),),
                                  //   const SizedBox(height: 20,),
                                  Column(
                                      children: <Widget>[
                                        Padding(
                                          padding:
                                          const EdgeInsets.only(left: 3.0,right: 3.0),
                                          child: Image.network(adverts.AdvertImage5),
                                        ),
                                      ]
                                  )
                                ]
                            )
                        ),
                      ),
                    );
                  }
              );
            },
            child: Container(
              margin: const EdgeInsets.all(6.0),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8.0),
                image: DecorationImage(
                  image: NetworkImage(adverts.AdvertImage5),
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
        ],

        //Slider Container properties
        options: CarouselOptions(
          height: 180.0,
          enlargeCenterPage: true,
          autoPlay: true,
          aspectRatio: 16 / 9,
          autoPlayCurve: Curves.fastOutSlowIn,
          enableInfiniteScroll: true,
          autoPlayAnimationDuration: const Duration(milliseconds: 800),
          viewportFraction: 0.8,
        ),
      );
  }
}


//Future is n object representing a delayed computation.
Future<List<Adverts>> downloadJSON() async {
  var jsonEndpoint = Uri.parse("https://api.jsoneditoronline.org/v1/docs/0d3fbbff654c46539038fe593383bf35/data");
  // var url = Uri.parse('https://example.com');
  final response = await get(jsonEndpoint);

  if (response.statusCode == 200) {
    List adverts = json.decode(response.body);
    return adverts
        .map((advert) => Adverts.fromJson(advert))
        .toList();
  } else {
    throw Exception('We were not able to successfully download the json data.');
  }
}

class AdvertsTitle extends StatelessWidget {
  const AdvertsTitle({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(left: 10, right: 10, top: 5, bottom: 0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: <Widget>[
          // const Text(
          //   "Adverts",
          //   style: TextStyle(
          //       fontSize: 18,
          //       color: Color(0xFF3a3a3b),
          //       fontWeight: FontWeight.w300),
          // ),
          // InkWell(
          //     child: const Text(
          //       "",
          //       style: TextStyle(
          //           fontSize: 13, color: Colors.blue, fontWeight: FontWeight.w100),
          //     ),
          //   onTap: (){Navigator.push(context, ScaleRoute(page: FoodDetailsPage()));},
          // ),

        ],
      ),
    );
  }
}
