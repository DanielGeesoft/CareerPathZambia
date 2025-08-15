import 'dart:convert';
import 'package:careerpathtemplate/Services/NetworkHelper.dart';
import 'package:careerpathtemplate/models/Institutions.dart';
import 'package:careerpathtemplate/pages/InstitutionDetailsPage.dart';
import 'package:careerpathtemplate/widgets/loading_widget.dart';
// import 'package:careerpathtemplate/pages/InstitutionCoursesPage.dart';
import 'package:flutter/services.dart';
import 'package:get_it/get_it.dart';
import 'package:http/http.dart' show get;
import 'package:flutter/material.dart';



class InstitutionsListWidget extends StatefulWidget {
  late final Institutions institutions;

  // InstitutionsListWidget({required this.institutions});
  @override
  _InstitutionsListWidgetState createState() => _InstitutionsListWidgetState();
}

class _InstitutionsListWidgetState extends State<InstitutionsListWidget> {
  List<Institutions> _users = <Institutions>[];
  List<Institutions> _usersDisplay = <Institutions>[];

  bool _isLoading = true;

  NetworkService get service => GetIt.instance<NetworkService>();

  @override
  void initState() {
    super.initState();
    service.downloadJSONInstituionsList().then((value) {
      setState(() {
        _isLoading = false;
        _users.addAll(value as Iterable<Institutions>);
        _usersDisplay = _users;
        print(_usersDisplay.length);
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 765,
      width: double.infinity,
      child: ListView.builder(
        itemBuilder: (context, index) {
          if (!_isLoading) {
            if (index == 0) {
              return _searchBar();
            } else {
              return InstitutionsTiles(
                institutions: this._usersDisplay[index - 1],
              );
            }
            // return index == 0 ? _searchBar() : AllPropertiesTilesWidget(allLodges: this._usersDisplay[index - 1]);
          } else {
            return LoadingView();
          }
        },
        itemCount: _usersDisplay.length + 1,
        physics: BouncingScrollPhysics(),
        scrollDirection: Axis.vertical,
        // children: buildProperties(),
      ),

    );
  }

  _searchBar() {
    return Expanded(
      child: Container(
        height: 0,
        child: Stack(
          children: [
            TextField(
              autofocus: false,
              onChanged: (searchText) {
                searchText = searchText.toLowerCase();
                setState(() {
                  _usersDisplay = _users.where((u) {
                    var lName = u.Inst_Name.toLowerCase();
                    var lTown = u.Location.toLowerCase();
                    // var lSuburb = u.SuburbName.toLowerCase();
                    // var lAtype = u.AccomodationType.toLowerCase();
                    return lName.contains(searchText) ||
                        lTown.contains(searchText);
                        // lSuburb.contains(searchText) ||
                        // lAtype.contains(searchText);
                  }).toList();
                });
              },
              style: TextStyle(
                fontSize: 20,
                height: 1,
                color: Colors.black45,
                fontWeight: FontWeight.bold,
              ),
            ),
            Align(
              alignment: Alignment.centerRight,
              child: Container(
                width: 28,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.centerRight,
                    end: Alignment.centerLeft,
                    colors: [],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}



class InstitutionsTiles extends StatelessWidget {

  final Institutions institutions;

  InstitutionsTiles({required this.institutions});

  @override
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          // MaterialPageRoute(builder: (context) => FoodDetailsPage(value: allLodges)),
            MaterialPageRoute(builder: (context) => InstitutionDetailsPage(value: institutions))
        );
      },
      child: Container(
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
                          child: Image.network(
                            institutions.imageurl,
                            width: 110,
                            height: 100,
                          )),
                    ),
                  ),
                  Column(
                    mainAxisSize: MainAxisSize.max,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: <Widget>[
                      SizedBox(
                        height: 5,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: <Widget>[
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              Container(
                                child: Text(
                                  institutions.Inst_Name,
                                  style: TextStyle(
                                      fontSize: 18,
                                      color: Color(0xFF3a3a3b),
                                      fontWeight: FontWeight.w400),
                                  textAlign: TextAlign.left,
                                ),
                              ),
                              SizedBox(
                                height: 5,
                              ),
                              Container(
                                child: Text(
                                  institutions.Location,
                                  style: TextStyle(
                                      fontSize: 15,
                                      color: Color(0xFF3a3a3b),
                                      fontWeight: FontWeight.w400),
                                  textAlign: TextAlign.left,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  )
                ],
              ),
            )),
      ),
    );
  }
}

