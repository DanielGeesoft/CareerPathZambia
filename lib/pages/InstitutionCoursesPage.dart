import 'dart:convert';
import 'package:careerpathtemplate/Services/NetworkHelper.dart';
import 'package:careerpathtemplate/models/Courses.dart';
import 'package:careerpathtemplate/pages/InstitutionDetailsPage.dart';
import 'package:careerpathtemplate/pages/ProgramsPage.dart';
import 'package:careerpathtemplate/widgets/loading_widget.dart';
import 'package:flutter/services.dart';
import 'package:get_it/get_it.dart';
import 'package:http/http.dart' show get;
import 'package:flutter/material.dart';

class CoursesListWidget extends StatefulWidget {
  String InstID;
  String InstName;
  CoursesListWidget( this.InstID, this.InstName,{super.key, required this.courses});


  @override
  _CoursesListWidgetState createState() => _CoursesListWidgetState();

  final List<Courses> courses;
}

class _CoursesListWidgetState extends State<CoursesListWidget> {

  NetworkService get service => GetIt.instance<NetworkService>();

  @override
  Widget build(BuildContext context) {
    return Expanded(
      // height: 765,
      // width: double.infinity,

      //Announcements(),
        child: FutureBuilder<List<Courses>>(
          // future: downloadJSON(),
          future: service.downloadJSONSchoolCourses(widget.InstID,''),
          //we pass a BuildContext and an AsyncSnapshot object which is an
          //Immutable representation of the most recent interaction with
          //an asynchronous computation.
          builder: (context, snapshot) {
            if (snapshot.hasData) {
              List<Courses>? courses = snapshot.data;
              return CoursesTiles(courses!, widget.InstID,);
            } else if (snapshot.hasError) {
              return Text('${snapshot.error}');
            }
            //return  a circular progress indicator.
            return LoadingView();
          },
        )
    );
  }
}

class CoursesTiles extends StatelessWidget {

  late final List<Courses> courses;
  late String InstID;
  CoursesTiles(this.courses, this.InstID, {super.key});

  @override
  Widget build(context) {
    return Container(
      margin: const EdgeInsets.only(top: 0),
      child: ListView.builder(
        itemCount: courses.length,
        itemBuilder: (context, int currentIndex) {
          return createViewItem(courses[currentIndex], context);
        },
      ),
    );

  }

  Widget createViewItem(Courses courses, BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
            context,
            // MaterialPageRoute(builder: (context) => FoodDetailsPage(value: allLodges)),
            MaterialPageRoute(builder: (context) => CourseDetailsPage(value: courses,''))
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
              // child: Card(
              //   semanticContainer: true,
              //   clipBehavior: Clip.antiAliasWithSaveLayer,
              //   shape: RoundedRectangleBorder(
              //     borderRadius: BorderRadius.circular(10.0),
              //   ),
              //   elevation: 1,
              //   margin: const EdgeInsets.all(5),
              //   child: Image.network(institutions.imageurl,fit:BoxFit.fill, width: 60),
              // ),
            ),
            Flexible(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  MergeSemantics(
                    child: Row(
                      children: <Widget>[
                        Flexible(
                          child: Text(courses.CourseName,textAlign: TextAlign.left,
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
            ),

          ],
        ),
      ),
    );
  }
}
