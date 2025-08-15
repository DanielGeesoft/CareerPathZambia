import 'dart:convert';
import 'package:careerpathtemplate/models/Courses.dart';
import 'package:flutter/services.dart';
import 'package:http/http.dart' show get;
import 'package:flutter/material.dart';


class InstitutionCoursesListWidget extends StatefulWidget {
  String instName;
  String InstID;
  InstitutionCoursesListWidget(this.InstID,this.instName,{Key? key}) : super(key: key);

  @override
  _InstitutionCoursesListWidgetState createState() => _InstitutionCoursesListWidgetState();

  late final List<Courses> institutions;


}

class _InstitutionCoursesListWidgetState extends State<InstitutionCoursesListWidget> {
  String id="";

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    id =widget.InstID;
  }
  //Future is n object representing a delayed computation.
  Future<List<Courses>> downloadJSON() async {

    var jsonEndpoint = Uri.parse("http://www.careerpathzm.com/DBHelper/Functions.php?getInstitutionCourse&Inst_ID=${widget.InstID}");
    // var url = Uri.parse('https://example.com');
    final response = await get(jsonEndpoint);

    if (response.statusCode == 200) {
      List institutions = json.decode(response.body);
      return institutions
          .map((institution) => Courses.fromJson(institution))
          .toList();
    } else {
      throw Exception('We were not able to successfully download the json data.');
    }
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 660,
      width: double.infinity,
            child: FutureBuilder<List<Courses>>(
              future: downloadJSON(),
              //we pass a BuildContext and an AsyncSnapshot object which is an
              //Immutable representation of the most recent interaction with
              //an asynchronous computation.
              builder: (context, snapshot) {
                if (snapshot.hasData) {
                  List<Courses>? institutions = snapshot.data;
                  return InstitutionsTiles(institutions!);
                } else if (snapshot.hasError) {
                  return Text('${snapshot.error}');
                }
                //return  a circular progress indicator.
                return const CircularProgressIndicator();
              },
            ),
    );
  }
}

// class Announcements extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: EdgeInsets.only(left: 10, right: 10, top: 0, bottom: 10),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: <Widget>[
//           InkWell(
//             onTap: () {
//               //Navigator.push(context, ScaleRoute(page: PdfViewerPage()));
//               Navigator.push(context, MaterialPageRoute(builder: (context) => PDFPage(wi,widget.value.Inst_Name,widget.value.course_file)),);
//             },
//             child: Container(
//               width: 350.0,
//               height: 45.0,
//               decoration: BoxDecoration(
//                 color: Colors.white54,
//                 border: Border.all(color: Colors.black12, width: 2.0),
//                 borderRadius: BorderRadius.circular(10.0),
//               ),
//               child: const Center(
//                 child: Text(
//                   'View in PDF',
//                   style: TextStyle(
//                       fontSize: 18.0,
//                       color: Colors.black54,
//                       fontWeight: FontWeight.w400),
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }


class InstitutionsTiles extends StatelessWidget {

  final List<Courses> institutions;
  const InstitutionsTiles(this.institutions, {super.key});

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


  Widget createViewItem(Courses institutions, BuildContext context) {
    return Container(
      child: Column(
        children: [
      // InkWell(
      //   onTap: () {
      //     //Navigator.push(context, ScaleRoute(page: PdfViewerPage()));
      //     Navigator.push(context, MaterialPageRoute(builder: (context) => PDFPage(institutions.course_file,)),);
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
      //         'View in PDF',
      //         style: TextStyle(
      //             fontSize: 18.0,
      //             color: Colors.black54,
      //             fontWeight: FontWeight.w400),
      //       ),
      //     ),
      //   ),
      // ),
      ListTile(
      title: Card(
      elevation: 5.0,
        child: Container(
          decoration: BoxDecoration(border: Border.all(color: Colors.grey)),
          padding: const EdgeInsets.all(8.0),
          margin: const EdgeInsets.all(10.0),
          child: Row(
            children: <Widget>[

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
                  ],
                ),
              )

            //   Column(children: <Widget>[
            //     Padding(
            //         padding: const EdgeInsets.only(left: 20,bottom: 5),
            // child: Flexible(
            //               child: Text(institutions.CourseName,textAlign: TextAlign.left,
            //                   maxLines: 3,
            //                  // overflow: TextOverflow.clip,
            //                   softWrap: true,
            //                   style: TextStyle(
            //                       color: Color(0xFF6e6e71),
            //                       fontSize: 18,
            //                       fontWeight: FontWeight.bold)),
            //             ),
            //     ),
            //     // const Text(" | "),
            //     // Padding(
            //     //     padding: const EdgeInsets.only(left: 20),
            //     //     child: Text(
            //     //       spacecraft.propellant,
            //     //       style: const TextStyle(fontStyle: FontStyle.italic),
            //     //       textAlign: TextAlign.right,
            //     //     )),
            //   ]),
            ],
          ),
        ),
      ),
      onTap: () {
        var route = MaterialPageRoute(
          builder: (BuildContext context) =>
              InstitutionsDetailsPage(value: institutions),
        );
        Navigator.of(context).push(route);
      },
    ),
        ],
      ),
    );

    // return InkWell(
    //   onTap: () {
    //     var route = MaterialPageRoute(
    //       builder: (BuildContext context) =>
    //           InstitutionsDetailsPage(value: institutions),
    //     );
    //     Navigator.of(context).push(route);
    //   },
    //   child: Row(
    //     children: <Widget>[
    //       // Container(
    //       //    height: 80,
    //       //   padding: EdgeInsets.only(left: 10, right: 5, top: 5, bottom: 5),
    //       //   decoration: BoxDecoration(boxShadow: [
    //       //   ]),
    //       // ),
    //   Flexible(
    //     child: Row(
    //         crossAxisAlignment: CrossAxisAlignment.start,
    //         children: <Widget>[
    //           Flexible(
    //             child: Text(institutions.CourseName,textAlign: TextAlign.left,
    //                 maxLines: 3,
    //                // overflow: TextOverflow.clip,
    //                 softWrap: true,
    //                 style: TextStyle(
    //                     color: Color(0xFF6e6e71),
    //                     fontSize: 18,
    //                     fontWeight: FontWeight.bold)),
    //           ),
    //           Visibility(
    //             visible: false,
    //             child: Text(
    //               '${institutions.course_file}',
    //               style: TextStyle(
    //                   fontSize: 16,
    //                   color: Color(0xFFa9a9a9),
    //                   fontWeight: FontWeight.w400),
    //             ),
    //           ),
    //         ],
    //     ),
    //   ),
    //
    //     ],
    //   ),
    // );
  }
}



class InstitutionsDetailsPage extends StatefulWidget {

  final Courses value;

  const InstitutionsDetailsPage({Key? key, required this.value}) : super(key: key);

  @override
  _InstitutionsDetailsPageState createState() => _InstitutionsDetailsPageState();
}

class _InstitutionsDetailsPageState extends State<InstitutionsDetailsPage> {
  @override
  Widget build(BuildContext context) {
      return Scaffold(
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
      InkWell(
        onTap: () {
          //Navigator.push(context, ScaleRoute(page: PdfViewerPage()));
          // Navigator.push(context, MaterialPageRoute(builder: (context) => PDFPage(widget.value.course_file)),);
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
              'View in PDF',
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

