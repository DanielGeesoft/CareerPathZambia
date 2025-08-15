import 'dart:convert';
import 'package:careerpathtemplate/Services/NetworkHelper.dart';
import 'package:careerpathtemplate/animation/ScaleRoute.dart';
import 'package:careerpathtemplate/models/Courses.dart';
import 'package:careerpathtemplate/models/Institutions.dart';
import 'package:careerpathtemplate/models/IntPrograms.dart';
import 'package:careerpathtemplate/pages/InstitutionDetailsPage.dart';
import 'package:careerpathtemplate/pages/PaymentPage_Apply.dart';
import 'package:careerpathtemplate/pages/SignInPage_Apply.dart';
import 'package:careerpathtemplate/pages/SignInPage_Apply_Programs.dart';
import 'package:careerpathtemplate/pages/SignUpPage.dart';
import 'package:careerpathtemplate/pages/SignUpPagePhoneNo.dart';
import 'package:careerpathtemplate/widgets/AdvertsxWidget.dart';
import 'package:careerpathtemplate/widgets/loading_widget.dart';
import 'package:flutter/services.dart';
import 'package:get_it/get_it.dart';
import 'package:http/http.dart' show get;
import 'package:flutter/material.dart';

class InstitutionsOfferingProgram extends StatefulWidget {
  String ShortCourses;
  final String ProgramID;
  InstitutionsOfferingProgram(this.ShortCourses,{super.key, required this.intprograms, required this.ProgramID});

  @override
  _InstitutionsOfferingProgramState createState() => _InstitutionsOfferingProgramState();

  final List<IntPrograms> intprograms;
}

class _InstitutionsOfferingProgramState extends State<InstitutionsOfferingProgram> {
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
          debugShowCheckedModeBanner: false,
        home: Scaffold(
          appBar: AppBar(
            title: Text('Courses'),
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
                    future: service.downloadJSONShortCousesList(widget.ProgramID),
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
    return GestureDetector(
      onTap: () {
        Navigator.push(
            context,
            // MaterialPageRoute(builder: (context) => FoodDetailsPage(value: allLodges)),
            MaterialPageRoute(builder: (context) => CourseDetailsPage(value: institutions,''))
        );
      },
      child: Card(
        color: Colors.white,
        elevation: 1,
        shape: RoundedRectangleBorder(
          borderRadius: const BorderRadius.all(
            Radius.circular(5.0),
          ),
        ),
        child: Row(
          children: <Widget>[
            Container(
              height: 80,
              padding: const EdgeInsets.only(left: 10, right: 5, top: 5, bottom: 5),
              decoration: const BoxDecoration(boxShadow: [
              ]),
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
    /*
    return GestureDetector(
      onTap: () {
        Navigator.push(
            context,
            // MaterialPageRoute(builder: (context) => FoodDetailsPage(value: allLodges)),
            MaterialPageRoute(builder: (context) => CourseDetailsPage(value: institutions,''))
        );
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
    */
  }
}

class CourseDetailsPage extends StatefulWidget {

  String UserID;
  final IntPrograms value;

  CourseDetailsPage(this.UserID,{Key? key, required this.value}) : super(key: key);

  @override
  _CourseDetailsPageState createState() => _CourseDetailsPageState();
}

class _CourseDetailsPageState extends State<CourseDetailsPage> {

  String userID = ""; // Assume this is initially empty
  String loginValue = "0"; // Default value

  @override
  void initState() {
    super.initState();
    userID = widget.UserID;
  }

  @override
  Widget build(BuildContext context) {

    // Check if userID is not empty and set textValue to "1"
    if (userID.isNotEmpty) {
      loginValue = "1";
    }

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: const Color(0xFFFAFAFA),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(
            Icons.close,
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
          //  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: <Widget>[
            SizedBox(
              height: 350,
              child: Column(
                children: [
                  Container(
                    color: Colors.white24,
                    //child: DetailContentMenu(),
                    child: Column(
                      children: <Widget>[
                        const Column(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: <Widget>[
                            Text(
                              "Course Details",textAlign: TextAlign.center,
                              style: TextStyle(
                                  fontSize: 22,
                                  color: Color(0xFFfd3f40),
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
                              widget.value.CourseName,textAlign: TextAlign.center,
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
                              widget.value.C_Duration,
                              style: const TextStyle(
                                  fontSize: 16,
                                  color: Color(0xFFa9a9a9),
                                  fontWeight: FontWeight.w400),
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
                              widget.value.Inst_Name,
                              style: const TextStyle(
                                  fontSize: 16,
                                  color: Color(0xFFa9a9a9),
                                  fontWeight: FontWeight.w400),
                            ),
                          ],
                        ),
                        const SizedBox(
                          height: 10,
                        ),
                        const SizedBox(height: 5,),
                        const Divider(color: Colors.grey,),
                        const SizedBox(height: 5,),
                        Visibility(
                          visible: loginValue != "1",
                          child: InkWell(
                            onTap: () {
                              showDialog(
                                context: context,
                                builder: (BuildContext context) {
                                  return AlertDialog(
                                    title: Text('To Apply'),
                                    content: Text('Choose an option below:'),
                                    actions: <Widget>[
                                      TextButton(
                                        style: TextButton.styleFrom(
                                          primary: Colors.blue, // Set the text color here
                                        ),
                                        child: const Text('Login',),
                                        onPressed: () {
                                          Navigator.push(context, MaterialPageRoute(builder: (context) => SignInPage_Apply_Programs(intPrograms: widget.value,)));
                                        },
                                      ),
                                      TextButton(
                                        style: TextButton.styleFrom(
                                          primary: Colors.red, // Set the text color here
                                        ),
                                        child: Text('SignUp'),
                                        onPressed: () {
                                          Navigator.push(context, MaterialPageRoute(builder: (context) => SignUpPage('')));
                                        },
                                      ),
                                      TextButton(
                                        child: Text('Cancel'),
                                        onPressed: () {
                                          // Action for Button 3
                                          Navigator.of(context).pop(); // Dismiss the dialog
                                        },
                                      ),
                                    ],
                                  );
                                },
                              );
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
                                  'Apply',
                                  style: TextStyle(
                                      fontSize: 18.0,
                                      color: Colors.black54,
                                      fontWeight: FontWeight.w400),
                                ),
                              ),
                            ),
                          ),
                        ),
                        Visibility(
                          visible: loginValue != "0",
                          child: InkWell(
                            onTap: () {

                              // _showYesNoDialog(context);
                              showDialog(
                                context: context,
                                builder: (BuildContext context) {
                                  return AlertDialog(
                                    title: Text("Confirmation"),
                                    content: Text("Are you sure you want to apply for this Program?"),
                                    actions: [
                                      TextButton(
                                        style: TextButton.styleFrom(
                                          primary: Colors.red, // Set the text color here
                                        ),
                                        onPressed: () {
                                          Navigator.of(context).pop(false); // Return false
                                        },
                                        child: Text("No"),
                                      ),
                                      TextButton(
                                        style: TextButton.styleFrom(
                                          primary: Colors.blue, // Set the text color here
                                        ),
                                        // onPressed: (){Navigator.push(context, ScaleRoute(page: PaymentPage_Apply()));},

                                        onPressed: () async {

                                          final Map<String, dynamic>? response = await service.courseApplication(service.gvUserID,widget.value.InstitutionID,widget.value.ID);

                                          if (response == null) {
                                            ScaffoldMessenger.of(context).showSnackBar(
                                              SnackBar(content: const Text ('Application failed, check your Profile',
                                                style: TextStyle(
                                                  // color: Color(0xFF3a3737),
                                                    fontSize: 20,
                                                    fontWeight: FontWeight.w500),)),
                                            );

                                          } else {
                                            ScaffoldMessenger.of(context).showSnackBar(
                                              SnackBar(content: Text('Applied successfully',
                                                style: TextStyle(
                                                  // color: Color(0xFF3a3737),
                                                    fontSize: 20,
                                                    fontWeight: FontWeight.w500),)),
                                            );
                                            Navigator.of(context).pop(false);
                                            // edtFullName.clear();
                                            // edtEmail.clear();
                                            // edtUserName.clear();
                                          }
                                        },

                                        child: Text("Yes"),
                                      ),

                                    ],
                                  );
                                },
                              ).then((result) {
                                if (result != null && result) {
                                  // User selected Yes
                                  print("User selected Yes");
                                } else {
                                  // User selected No
                                  print("User selected No");
                                }
                              });

                            },
                            child: Container(
                              width: 350.0,
                              height: 45.0,
                              decoration: BoxDecoration(
                                color: Colors.white54,
                                border: Border.all(color: Colors.blue, width: 2.0),
                                borderRadius: BorderRadius.circular(10.0),
                              ),
                              child: const Center(
                                child: Text(
                                  'Apply',
                                  style: TextStyle(
                                      fontSize: 18.0,
                                      color: Colors.blue,
                                      fontWeight: FontWeight.w400),
                                ),
                              ),
                            ),
                          ),
                        ),

                      ],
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
