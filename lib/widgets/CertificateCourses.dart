import 'dart:convert';
import 'package:careerpathtemplate/Services/NetworkHelper.dart';
import 'package:careerpathtemplate/models/Courses.dart';
import 'package:careerpathtemplate/models/Institutions.dart';
import 'package:careerpathtemplate/models/IntPrograms.dart';
import 'package:careerpathtemplate/pages/InstitutionDetailsPage.dart';
import 'package:careerpathtemplate/widgets/AdvertsxWidget.dart';
import 'package:careerpathtemplate/widgets/loading_widget.dart';
import 'package:flutter/services.dart';
import 'package:get_it/get_it.dart';
import 'package:http/http.dart' show get;
import 'package:flutter/material.dart';

class CertificateCourses extends StatefulWidget {
  String ShortCourses;
  CertificateCourses(this.ShortCourses, {super.key, required this.intprograms});

  @override
  _InstitutionsOfferingProgramState createState() => _InstitutionsOfferingProgramState();

  final List<IntPrograms> intprograms;
}

class _InstitutionsOfferingProgramState extends State<CertificateCourses> {
  NetworkService get service => GetIt.instance<NetworkService>();

  TextEditingController searchController = TextEditingController();
  List<IntPrograms> filteredInstitutions = [];

  @override
  void initState() {
    super.initState();
    searchController.addListener(_filterInstitutions);
  }

  void _filterInstitutions() {
    String query = searchController.text.toLowerCase();
    setState(() {
      filteredInstitutions = widget.intprograms.where((intprograms) {
        return intprograms.Inst_Name.toLowerCase().contains(query) || intprograms.CourseName.toLowerCase().contains(query);
      }).toList();
    });
  }

    @override
    Widget build(BuildContext context) {
      return MaterialApp(
        home: Scaffold(
          appBar: AppBar(
            title: Text('Certificate Courses'),
            leading: IconButton(
              icon: const Icon(
                Icons.arrow_back_ios,
                color: Color(0xFF3a3737),
              ),
              onPressed: () => Navigator.of(context).pop(),
            ),
          ),
          body: Column(
              children: [
                SizedBox(height: 20),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: TextField(
                    autofocus: false,
                    controller: searchController,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(),
                      labelText: 'Search Course / Institution',
                      isDense: true,                      // Added this
                      contentPadding: EdgeInsets.all(8),
                      prefixIcon: Icon(
                        Icons.search,
                        color: Color(0xff41b1f7),
                      ),// Added this
                    ),
                  ),
                ),
                SizedBox(height: 10),
                // AdvertsCarousel(),
                Expanded(
                  child: FutureBuilder<List<IntPrograms>>(
                    future: service.downloadJSONCertificateList(),
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return LoadingView(); // Show loading while waiting for data
                      }

                      if (snapshot.hasData) {
                        List<IntPrograms>? institutions = snapshot.data;

                        if (institutions != null && institutions.isNotEmpty) {
                          // Initialize filteredInstitutions after data is loaded
                          filteredInstitutions = searchController.text.isEmpty
                              ? institutions
                              : institutions.where((institution) {
                            return institution.Inst_Name
                                .toLowerCase()
                                .contains(searchController.text.toLowerCase()) ||
                                institution.CourseName
                                    .toLowerCase()
                                    .contains(searchController.text.toLowerCase());
                          }).toList();

                          return InstitutionsTiles(filteredInstitutions);
                        } else {
                          return Center(child: Text("No courses available"));
                        }
                      } else if (snapshot.hasError) {
                        return Center(child: Text('${snapshot.error}'));
                      }

                      return Center(child: Text("No data available")); // Default case
                    },
                  ),
                ),
              ]
          )
        ),
      );
    }
  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }
    /*
    return Column(
      children: [
        SizedBox(height: 50),
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: TextField(
            autofocus: false,
            controller: searchController,
            decoration: InputDecoration(
              border: OutlineInputBorder(),
              labelText: 'Search Course / Institution',
              isDense: true,                      // Added this
              contentPadding: EdgeInsets.all(8),
              prefixIcon: Icon(
                Icons.search,
                color: Color(0xff41b1f7),
              ),// Added this
            ),
          ),
        ),
        SizedBox(height: 10),
        AdvertsCarousel(),
        Expanded(
          child: FutureBuilder<List<IntPrograms>>(
            future: service.downloadJSONShortCousesList(),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return LoadingView(); // Show loading while waiting for data
              }

              if (snapshot.hasData) {
                List<IntPrograms>? institutions = snapshot.data;

                if (institutions != null && institutions.isNotEmpty) {
                  // Initialize filteredInstitutions after data is loaded
                  filteredInstitutions = searchController.text.isEmpty
                      ? institutions
                      : institutions.where((institution) {
                    return institution.Inst_Name
                        .toLowerCase()
                        .contains(searchController.text.toLowerCase()) ||
                        institution.CourseName
                            .toLowerCase()
                            .contains(searchController.text.toLowerCase());
                  }).toList();

                  return InstitutionsTiles(filteredInstitutions, widget.UserID);
                } else {
                  return Center(child: Text("No institutions available"));
                }
              } else if (snapshot.hasError) {
                return Center(child: Text('${snapshot.error}'));
              }

              return Center(child: Text("No data available")); // Default case
            },
          ),
        ),
      ],
    );

  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

     */
}



class InstitutionsTiles extends StatelessWidget {

  final List<IntPrograms> institutions;
  // String UserID;
  InstitutionsTiles(this.institutions,{super.key});

  @override
  Widget build(context) {
    return Container(
      margin: const EdgeInsets.only(top: 0),
      child: ListView.builder(
        itemCount: institutions.length,
        itemBuilder: (context, int currentIndex) {
          return createViewItem(institutions[currentIndex], context);
        },
      ),
    );

  }

  Widget createViewItem(IntPrograms institutions, BuildContext context) {
    // return InkWell(
    //   onTap: () {
    //     var route = MaterialPageRoute(
    //       builder: (BuildContext context) =>
    //           InstitutionDetailsPage(value: institutions),
    //     );
    //     Navigator.of(context).push(route);
    //   },
    //   child: Row(
    //     children: <Widget>[
    //       Container(
    //          height: 80,
    //         padding: const EdgeInsets.only(left: 10, right: 5, top: 5, bottom: 5),
    //         decoration: const BoxDecoration(boxShadow: [
    //         ]),
    //         child: Card(
    //           semanticContainer: true,
    //           clipBehavior: Clip.antiAliasWithSaveLayer,
    //           shape: RoundedRectangleBorder(
    //             borderRadius: BorderRadius.circular(10.0),
    //           ),
    //           elevation: 1,
    //           margin: const EdgeInsets.all(5),
    //           child: Image.network(institutions.imageurl,fit:BoxFit.fill, width: 60),
    //         ),
    //       ),
    //   Flexible(
    //     child: Column(
    //         crossAxisAlignment: CrossAxisAlignment.start,
    //         children: <Widget>[
    //       MergeSemantics(
    //     child: Row(
    //         children: <Widget>[
    //           Flexible(
    //             child: Text(institutions.Inst_Name,textAlign: TextAlign.left,
    //                 maxLines: 3,
    //                // overflow: TextOverflow.clip,
    //                 softWrap: true,
    //                 style: const TextStyle(
    //                     color: Color(0xFF6e6e71),
    //                     fontSize: 15,
    //                     fontWeight: FontWeight.bold)),
    //           )
    //         ],
    //     ),
    //       ),
    //         ],
    //     ),
    //   ),
    //
    //     ],
    //   ),
    // );
    return GestureDetector(
      onTap: () {
        // Navigator.push(
        //     context,
        //     // MaterialPageRoute(builder: (context) => FoodDetailsPage(value: allLodges)),
        //     MaterialPageRoute(builder: (context) => InstitutionDetailsPage(value: institutions,))
        // );
      },
      child: Card(
        color: Colors.white,
        elevation: 1,
        shape: RoundedRectangleBorder(
          borderRadius: const BorderRadius.all(
            Radius.circular(5.0),
          ),
        ),
        // onTap: () {
        //   var route = MaterialPageRoute(
        //     builder: (BuildContext context) =>
        //         InstitutionDetailsPage(value: institutions),
        //   );
        //   Navigator.of(context).push(route);
        // },
        child: Row(
          children: <Widget>[
            Container(
              height: 80,
              padding: const EdgeInsets.only(left: 10, right: 5, top: 5, bottom: 5),
              decoration: const BoxDecoration(boxShadow: [
              ]),
              child: Card(
                semanticContainer: true,
                clipBehavior: Clip.antiAliasWithSaveLayer,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10.0),
                ),
                elevation: 1,
                margin: const EdgeInsets.all(5),
                child: Image.asset(
                "assets/images/bestfood/cpzlogo.png",
              ),
              ),
            ),
            Flexible(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  MergeSemantics(
                    child: Row(
                      children: <Widget>[
                        Flexible(
                          child: Text(institutions.CourseName,textAlign: TextAlign.left,
                              maxLines: 3,
                              // overflow: TextOverflow.clip,
                              softWrap: true,
                              style: const TextStyle(
                                  color: Color(0xFF6e6e71),
                                  fontSize: 15,
                                  fontWeight: FontWeight.bold)),
                        )
                      ],
                    ),
                  ),
                  SizedBox(height: 10,),
                  MergeSemantics(
                    child: Row(
                      children: <Widget>[
                        Flexible(
                          child: Text(institutions.C_Duration,textAlign: TextAlign.left,
                              maxLines: 3,
                              // overflow: TextOverflow.clip,
                              softWrap: true,
                              style: const TextStyle(
                                  color: Color(0xFF6e6e71),
                                  fontSize: 13,
                                  fontWeight: FontWeight.normal)),
                        )
                      ],
                    ),
                  ),
                  SizedBox(height: 10,),
                  MergeSemantics(
                    child: Row(
                      children: <Widget>[
                        Flexible(
                          child: Text(institutions.Inst_Name,textAlign: TextAlign.left,
                              maxLines: 3,
                              // overflow: TextOverflow.clip,
                              softWrap: true,
                              style: const TextStyle(
                                  color: Color(0xFF6e6e71),
                                  fontSize: 13,
                                  fontWeight: FontWeight.normal)),
                        )
                      ],
                    ),
                  ),
                ],
              ),
            ),

          ],
        ),
      ),
    );
  }
}

class InstitutionsDetailsPage extends StatefulWidget {

  final Institutions value;

  const InstitutionsDetailsPage({Key? key, required this.value}) : super(key: key);

  @override
  _InstitutionsDetailsPageState createState() => _InstitutionsDetailsPageState();
}

class _InstitutionsDetailsPageState extends State<InstitutionsDetailsPage> {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 1,
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: const Color(0xFFFAFAFA),
          elevation: 0,
          leading: IconButton(
            icon: const Icon(
              Icons.arrow_back_ios,
              color: Color(0xFF3a3737),
            ),
            onPressed: () => Navigator.of(context).pop(),
          ), systemOverlayStyle: SystemUiOverlayStyle.dark,
          // actions: <Widget>[
          //   IconButton(
          //       icon: Icon(
          //         Icons.business_center,
          //         color: Color(0xFF3a3737),
          //       ),
          //       onPressed: () {
          //        // Navigator.push(context, ScaleRoute(page: FoodOrderPage()));
          //       })
          // ],
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.only(
            left: 15,
            right: 15,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: <Widget>[
              Card(
                semanticContainer: true,
                clipBehavior: Clip.antiAliasWithSaveLayer,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(3.0),
                ),
                elevation: 1,
                margin: const EdgeInsets.all(5),
                child: Image.network(widget.value.imageurl,fit:BoxFit.fill, height:300, width: 250),
              ),
              const PreferredSize(
                preferredSize: Size.fromHeight(50.0),
                child: TabBar(
                  labelColor: Color(0xFFfd3f40),
                  indicatorColor: Color(0xFFfd3f40),
                  unselectedLabelColor: Color(0xFFa4a1a1),
                  indicatorSize: TabBarIndicatorSize.label,
                  labelStyle: TextStyle(
                    fontWeight: FontWeight.w500,
                  ),
                  tabs: [
                    Tab(
                      text: 'Contact Details',
                    ),
                    Tab(
                      text: 'Apply',
                    ),
                  ], // list of tabs
                ),
              ),
              SizedBox(
                height: 200,
                child: TabBarView(
                  children: [
                SingleChildScrollView(
                  child: Container(
                    color: Colors.white24,
                    //child: DetailContentMenu(),
                    child: Column(
                      children: <Widget>[
                        Column(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: <Widget>[
                            Text(
                              widget.value.Inst_Name,textAlign: TextAlign.center,
                              style: const TextStyle(
                                  fontSize: 19,
                                  //color: Color(0xFFa9a9a9),
                                  fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                        const SizedBox(
                          height: 10,
                        ),
                        Column(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: <Widget>[
                            Text(
                              'Address:  ${widget.value.Inst_Address}',
                              style: const TextStyle(
                                  fontSize: 16,
                                  color: Color(0xFFa9a9a9),
                                  fontWeight: FontWeight.w400),
                            ),
                          ],
                        ),
                        const SizedBox(
                          height: 5,
                        ),
                        Column(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: <Widget>[
                            Text(
                              'Phone: ${widget.value.Inst_Phonenumber}',
                              style: const TextStyle(
                                  fontSize: 16,
                                  color: Color(0xFFa9a9a9),
                                  fontWeight: FontWeight.w400),
                            ),
                          ],
                        ),
                        const SizedBox(
                          height: 5,
                        ),
                        Column(
                          children: <Widget>[
                            Text(
                              'Email: ${widget.value.Inst_Email}',
                              style: const TextStyle(
                                  fontSize: 16,
                                  color: Color(0xFFa9a9a9),
                                  fontWeight: FontWeight.w400),
                            ),
                            Visibility(
                              visible: false,
                              child: Text(
                                'Inst ID:  ${widget.value.Inst_Id}',
                                style: const TextStyle(
                                    fontSize: 16,
                                    color: Color(0xFFa9a9a9),
                                    fontWeight: FontWeight.w400),
                              ),

                            ),
                          ],
                        ),
                        const SizedBox(height: 5,),
                        const Divider(color: Colors.grey,),
                        const SizedBox(height: 0,),
                        InkWell(
                          onTap: () {
                            //Navigator.push(context, ScaleRoute(page: PdfViewerPage()));
                            // Navigator.push(context, MaterialPageRoute(builder: (context) => InstitutionCoursesPage(widget.value.Inst_Name,widget.value.Inst_Id)),);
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
                                'View Courses',
                                style: TextStyle(
                                    fontSize: 18.0,
                                    color: Colors.black54,
                                    fontWeight: FontWeight.w400),
                              ),
                            ),
                          ),
                        )
                        // BottomMenu(),
                      ],
                    ),
                  ),
                ),

      // Container(
      //   color: Colors.white24,
      //   //child: DetailContentMenu(),
      //     child: ProgramsOffered()
      // ), // class name
    ],
      ),
    ),
    //BottomMenu(),
  ],
          ),
        ),
      ),
    );
  }
}

class BottomMenu extends StatelessWidget {
  const BottomMenu({super.key});

  @override
  Widget build(BuildContext context) {
    return const SizedBox(
      width: double.infinity,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: <Widget>[
          Column(
            children: <Widget>[
              Icon(
                Icons.timelapse,
                color: Color(0xFF404aff),
                size: 35,
              ),
              SizedBox(
                height: 15,
              ),
              Text(
                "12pm-3pm",
                style: TextStyle(
                    fontSize: 14,
                    color: Color(0xFFa9a9a9),
                    fontWeight: FontWeight.w300),
              )
            ],
          ),
          Column(
            children: <Widget>[
              Icon(
                Icons.directions,
                color: Color(0xFF23c58a),
                size: 35,
              ),
              SizedBox(
                height: 15,
              ),
              Text(
                "3.5 km",
                style: TextStyle(
                    fontSize: 14,
                    color: Color(0xFFa9a9a9),
                    fontWeight: FontWeight.w300),
              )
            ],
          ),
          Column(
            children: <Widget>[
              Icon(
                Icons.map,
                color: Color(0xFFff0654),
                size: 35,
              ),
              SizedBox(
                height: 15,
              ),
              Text(
                "Map View",
                style: TextStyle(
                    fontSize: 14,
                    color: Color(0xFFa9a9a9),
                    fontWeight: FontWeight.w300),
              )
            ],
          ),
          Column(
            children: <Widget>[
              Icon(
                Icons.directions_bike,
                color: Color(0xFFe95959),
                size: 35,
              ),
              SizedBox(
                height: 15,
              ),
              Text(
                "Delivery",
                style: TextStyle(
                    fontSize: 14,
                    color: Color(0xFFa9a9a9),
                    fontWeight: FontWeight.w300),
              )
            ],
          ),
        ],
      ),
    );
  }
}

class ProgramsOffered extends StatelessWidget {
  const ProgramsOffered({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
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
                  'Masters Degree',
                  style: TextStyle(
                      fontSize: 18.0,
                      color: Colors.black54,
                      fontWeight: FontWeight.w400),
                ),
              ),
            ),
          ),

          const SizedBox(height: 5,),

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
                  'Batchelors Degree',
                  style: TextStyle(
                      fontSize: 18.0,
                      color: Colors.black54,
                      fontWeight: FontWeight.w400),
                ),
              ),
            ),
          ),

          const SizedBox(height: 5,),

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
                  'Diploma',
                  style: TextStyle(
                      fontSize: 18.0,
                      color: Colors.black54,
                      fontWeight: FontWeight.w400),
                ),
              ),
            ),
          ),

          const SizedBox(height: 5,),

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
                  'Certificates',
                  style: TextStyle(
                      fontSize: 18.0,
                      color: Colors.black54,
                      fontWeight: FontWeight.w400),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class DetailContentMenu extends StatelessWidget {
  const DetailContentMenu({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      child: const Text(
        'Lorem ipsum, or lipsum as it is sometimes known, is dummy text used in laying out print, graphic or web designs. The passage is attributed to an unknown typesetter in the 15th century who is thought to have scrambled parts of Cicero\'s De Finibus Bonorum et Malorum for use in a type specimen book.',
        style: TextStyle(
            fontSize: 14.0,
            color: Colors.black87,
            fontWeight: FontWeight.w400,
            height: 1.50),
        textAlign: TextAlign.justify,
      ),
    );
  }
}
