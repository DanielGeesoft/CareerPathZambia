
import 'dart:ffi';

import 'package:careerpathtemplate/Services/NetworkHelper.dart';
import 'package:careerpathtemplate/models/Institutions.dart';
import 'package:careerpathtemplate/pages/InstitutionDetailsPage.dart';
import 'package:careerpathtemplate/widgets/AdvertsWidget.dart';
import 'package:careerpathtemplate/widgets/AdvertsxWidget.dart';
import 'package:careerpathtemplate/widgets/FilterListView.dart';
import 'package:careerpathtemplate/widgets/InstitutionsListWidget.dart';
import 'package:careerpathtemplate/widgets/InstitutionsListWidgetx.dart';
// import 'package:careerpathtemplate/widgets/InstitutionsListWidget.dart';
import 'package:careerpathtemplate/widgets/SearchWidget.dart';
import 'package:careerpathtemplate/widgets/loading_widget.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';


class InstitutionsPage extends StatefulWidget {
  String UserID;
  String Fullname;
  String Phonenumner;
  String Email;
  String Gender;
  InstitutionsPage(this.UserID,this.Fullname,this.Phonenumner,this.Email,this.Gender,{Key? key}) : super(key: key);
  @override
  _InstitutionsPageState createState() => _InstitutionsPageState();
}
class _InstitutionsPageState extends State<InstitutionsPage> {

  List<Institutions> _users = <Institutions>[];
  List<Institutions> _usersDisplay = <Institutions>[];

  bool _isLoading = true;

  NetworkService get service => GetIt.instance<NetworkService>();
/*
  @override
  void initState() {
    super.initState();
    service.downloadJSONInstituionsList().then((value) {
      setState(() {
        _isLoading = false;
        _users.addAll(value);
        _usersDisplay = _users;
        print(_usersDisplay.length);
      });
    });
  }
  */
  @override
  void initState() {
    super.initState();
    service.downloadJSONInstituionsList().then((value) {
      setState(() {
        _isLoading = false;
        if (value != null) {
          _users.addAll(value);
          _usersDisplay = _users;
          print(_usersDisplay.length);
        } else {
          print('Failed to load data');
        }
      });
    }).catchError((error) {
      setState(() {
        _isLoading = false;
      });
      print('Error loading institutions: $error');
    });
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => InstitutionsPage(widget.UserID,widget.Fullname,widget.Phonenumner,widget.Email,widget.Gender)),
            );
          },
          child: Icon(Icons.refresh),
          tooltip: '', // Set tooltip to empty string or omit it
          mini: true,
        ),
        appBar: AppBar(
          backgroundColor: const Color(0xFFFAFAFA),
          elevation: 0,
          title: const Text(
            "Institutions",
            style: TextStyle(
                color: Color(0xFF3a3737),
                fontSize: 16,
                fontWeight: FontWeight.w500),
          ),
          actions: <Widget>[
            Image.asset("assets/images/bestfood/devicon.png",)
            // IconButton(
            //     icon: Icon(
            //       Icons.notifications_none,
            //       color: Color(0xFF3a3737),
            //     ),
            //     onPressed: () {Navigator.push(context, ScaleRoute(page: SignInPage()));})
          ],
        ),
        body: Column(
          children: <Widget>[
            _searchBarTop(),
            // AdvertsWidget(),
            AdvertsCarousel(),
            SizedBox(height: 30),
            // InstitutionsListWidgetx(institutions: [],widget.UserID,),
            FilterListView(),
            /*
            Flexible(
              child: _isLoading
                  ? Center(child: CircularProgressIndicator())
                  : _usersDisplay.isEmpty
                  ? Center(child: Text('No data available'))
                  : ListView.builder(
                itemCount: _usersDisplay.length + 1,
                itemBuilder: (context, index) {
                  if (index == 0) return _searchBar();
                  return InstitutionsTilesWidget(
                    institutions: _usersDisplay[index - 1],
                  );
                },
              ),
            ),
            */
          ],
        ),
      ),
    );
  }
/*
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFFFAFAFA),
        elevation: 0,
        title: const Text(
          "Institutions",
          style: TextStyle(
              color: Color(0xFF3a3737),
              fontSize: 16,
              fontWeight: FontWeight.w500),
        ),
      ),
      body: Container(
        child: Column(
          children: <Widget>[
            _searchBarTop(),
            // SearchWidget(),
            AdvertsWidget(),
            SizedBox(height: 30,),
            // Divider(color: Colors.grey, height: 1,),
            // InstitutionsListWidget
            Flexible(
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 24),
                child: _isLoading
                    ? Center(child: CircularProgressIndicator()) // Show loading indicator
                    : _usersDisplay.isEmpty
                    ? Center(child: Text('No data available')) // Handle empty list
                    : ListView.builder(
                  itemBuilder: (context, index) {
                    if (index == 0) {
                      return _searchBar();
                    } else {
                      return InstitutionsTilesWidget(
                        institutions: _usersDisplay[index - 1],
                        widget.UserID,
                      );
                    }
                  },
                  itemCount: _usersDisplay.length + 1,
                  physics: BouncingScrollPhysics(),
                  scrollDirection: Axis.vertical,
                ),
              ),
            )
        /*
            Flexible(
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 24),
                child: ListView.builder(
                  itemBuilder: (context, index) {
                    if (!_isLoading) {
                      if (index == 0) {
                        return _searchBar();
                      } else {
                        return InstitutionsTilesWidget(
                          // institutions: this._usersDisplay[index - 1],userID: widget.UserID,
                          institutions: this._usersDisplay[index - 1], widget.UserID,
                        );
                      }
                    } else {
                      return LoadingView();
                    }
                  },
                  itemCount: _usersDisplay.length + 1,
                  physics: BouncingScrollPhysics(),
                  scrollDirection: Axis.vertical,
                ),
              ),
            ),
*/
          ],
        ),
      ),
      //bottomNavigationBar: BottomNavBarWidget(),
    );
  }
  */
  _searchBarTop() {
    return Padding(
      padding: EdgeInsets.only(left: 10,top: 5,right: 10,bottom: 5),
      child: TextField(
        autofocus: false,
        enabled: false,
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
        decoration: InputDecoration(
          border: OutlineInputBorder(),
          labelText: 'Search...',
          isDense: true,                      // Added this
          contentPadding: EdgeInsets.all(8),
          prefixIcon: Icon(
            Icons.search,
            color: Color(0xff41b1f7),
          ),// Added this
        ),
        // decoration: InputDecoration(
        //   border: OutlineInputBorder(
        //     borderRadius: BorderRadius.all(Radius.circular(5.0)),
        //     borderSide: BorderSide(
        //       width: 0,
        //       color: Color(0xff41b1f7),
        //       style: BorderStyle.none,
        //     ),
        //   ),
        //   filled: true,
        //   prefixIcon: Icon(
        //     Icons.search,
        //     color: Color(0xff41b1f7),
        //   ),
        //   fillColor: Color(0xFFFAFAFA),
        //   // suffixIcon: Icon(Icons.sort,color: Color(0xff41b1f7),),
        //   hintStyle: new TextStyle(color: Color(0xFFd0cece), fontSize: 18),
        //   hintText: "Search...",
        // ),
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
                fontSize: 15,
                height: 1,
                color: Colors.black45,
                fontWeight: FontWeight.normal,
              ),
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(5.0)),
                  borderSide: BorderSide(
                    width: 0,
                    color: Color(0xff41b1f7),
                    style: BorderStyle.none,
                  ),
                ),
                filled: true,
                prefixIcon: Icon(
                  Icons.search,
                  color: Color(0xff41b1f7),
                ),
                fillColor: Color(0xFFFAFAFA),
                // suffixIcon: Icon(Icons.sort,color: Color(0xff41b1f7),),
                hintStyle: new TextStyle(color: Color(0xFFd0cece), fontSize: 18),
                hintText: "Search...",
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
class InstitutionsTilesWidget extends StatelessWidget {
  final Institutions institutions;
  // String UserID;
  // String Fullname;
  // String Phonenumner;
  // String Email;
  // String Gender;
  InstitutionsTilesWidget({Key? key, required this.institutions}) : super(key: key);

  // InstitutionsTilesWidget({required this.institutions, this.UserID});


  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
            context,
            // MaterialPageRoute(builder: (context) => FoodDetailsPage(value: allLodges)),
            MaterialPageRoute(builder: (context) => InstitutionDetailsPage(value: institutions,))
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
                  child: Image.network(institutions.imageurl,fit:BoxFit.fill, width: 60),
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
                            child: Text(institutions.Inst_Name,textAlign: TextAlign.left,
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
                            child: Text(institutions.Location,textAlign: TextAlign.left,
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