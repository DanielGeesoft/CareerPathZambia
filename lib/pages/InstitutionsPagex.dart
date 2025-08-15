import 'package:careerpathtemplate/Models/Institutions.dart';
import 'package:careerpathtemplate/Services/NetworkHelper.dart';
import 'package:careerpathtemplate/widgets/AllPropertiesTilesWidget.dart';
import 'package:careerpathtemplate/widgets/loading_widget.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';

class InstitutionsPagex extends StatefulWidget {
  @override
  _HomeState createState() => _HomeState();
}

class _HomeState extends State<InstitutionsPagex> {
  // List<Property> properties = getPropertyList();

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
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => InstitutionsPagex()),
          );
        },
        child: Icon(Icons.refresh),
        tooltip: '', // Set tooltip to empty string or omit it
        mini: true,
      ),
      backgroundColor: Colors.white,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 20,),
          Padding(
            padding: EdgeInsets.only(left: 24, right: 24, top: 48, bottom: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Image.asset(
                  "assets/images/bestfood/cpzlogo.png",
                  scale: 4.0,
                ),
                // GestureDetector(
                //   onTap: () {
                //     // Navigator.pop(context);
                //     _showBottomSheetMenu();
                //   },
                //   child: Icon(
                //     Icons.menu,
                //     color: Colors.black,
                //     size: 28,
                //   ),
                // ),
              ],
            ),
          ),
          Divider(),
          Padding(
            padding: EdgeInsets.only(top: 16, left: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _searchBar(),
                // GestureDetector(
                //   onTap: () {
                //     _showBottomSheetProvinces();
                //   },
                //   child: Padding(
                //     padding: EdgeInsets.only(left: 16, right: 0),
                //     child: Text(
                //       "Select by Province",
                //       style: TextStyle(
                //         fontSize: 14,
                //         fontWeight: FontWeight.bold,
                //       ),
                //     ),
                //   ),
                // ),
                // GestureDetector(
                //   onTap: () {
                //     _showBottomSheetProvinces();
                //   },
                //   child: Icon(
                //     Icons.arrow_drop_down,
                //     color: Colors.black,
                //     size: 28,
                //   ),
                // ),

              ],
            ),
          ),
          Padding(
            padding: EdgeInsets.only(right: 24, left: 24, top: 10, bottom: 12),
          ),
          Flexible(
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 24),
              child: ListView.builder(
                itemBuilder: (context, index) {
                  if (!_isLoading) {
                    if (index == 0) {
                      return _searchBar();
                    } else {
                      return AllPropertiesTilesWidget(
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
            ),
          ),
        ],
      ),
    );
  }

  Widget buildFilter(String filterName) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12),
      margin: EdgeInsets.only(right: 12),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.all(
            Radius.circular(5),
          ),
          border: Border.all(
            color: Colors.white70,
            width: 1,
          )),
      child: Center(
        child: Text(
          filterName,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  // List<Widget> buildProperties() {
  //   List<Widget> list = [];
  //   for (var i = 0; i < properties.length; i++) {
  //     list.add(Hero(
  //         tag: properties[i].frontImage,
  //         child: buildProperty(properties[i], i)));
  //   }
  //   return list;
  // }

  Widget buildProperty(int index, {required Institutions institutions}) {
    return GestureDetector(
      onTap: () {
        // Navigator.push(
        //   context,
        //   MaterialPageRoute(builder: (context) => Detail(value: allLodges)),
        // );
      },
      child: Card(
        margin: EdgeInsets.only(bottom: 24),
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(
            Radius.circular(15),
          ),
        ),
        child: Container(
          height: 210,
          decoration: BoxDecoration(
            image: DecorationImage(
              image: NetworkImage(institutions.imageurl),
              fit: BoxFit.cover,
            ),
          ),
          child: Container(
            padding: EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.transparent,
                  Colors.black.withOpacity(0.7),
                ],
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  decoration: BoxDecoration(
                    color: Colors.yellow[700],
                    borderRadius: BorderRadius.all(
                      Radius.circular(5),
                    ),
                  ),
                  width: 80,
                  padding: EdgeInsets.symmetric(
                    vertical: 4,
                  ),
                  child: Center(
                    child: Text(
                      institutions.Inst_Name,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: Container(),
                ),
                Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          institutions.Location,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        // Text(
                        //   r"$" + property.price,
                        //   style: TextStyle(
                        //     color: Colors.white,
                        //     fontSize: 18,
                        //     fontWeight: FontWeight.bold,
                        //   ),
                        // ),
                      ],
                    ),
                    SizedBox(
                      height: 4,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Icon(
                              Icons.location_on,
                              color: Colors.white,
                              size: 14,
                            ),
                            SizedBox(
                              width: 4,
                            ),
                            Text(
                              institutions.Location,
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 14,
                              ),
                            ),
                            SizedBox(
                              width: 8,
                            ),
                            // Icon(
                            //   Icons.zoom_out_map,
                            //   color: Colors.white,
                            //   size: 16,
                            // ),
                            // SizedBox(
                            //   width: 4,
                            // ),
                            // Text(
                            //   " | " + property.sqm  ,
                            //   style: TextStyle(
                            //     color: Colors.white,
                            //     fontSize: 14,
                            //   ),
                            // ),
                          ],
                        ),
                        Row(
                          children: [
                            Icon(
                              Icons.emoji_emotions,
                              color: Colors.yellow[700],
                              size: 14,
                            ),
                            SizedBox(
                              width: 4,
                            ),
                            Text(
                              // property.review + " Reviews",
                              "Visit us",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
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
              decoration: InputDecoration(
                hintText: '',
                hintStyle: TextStyle(
                  fontSize: 15,
                  color: Colors.grey[400],
                ),
                enabledBorder: UnderlineInputBorder(
                  borderSide: BorderSide(color: Colors.white70),
                ),
                focusedBorder: UnderlineInputBorder(
                  borderSide: BorderSide(color: Colors.white70),
                ),
                border: UnderlineInputBorder(
                  borderSide: BorderSide(color: Colors.white70),
                ),
                suffixIcon: Padding(
                  padding: EdgeInsets.only(left: 16),
                  // child: Icon(
                  //   Icons.search,
                  //   color: Colors.grey[400],
                  //   size: 20,
                  // ),
                ),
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

  // void _showBottomSheetProvinces() {
  //   showModalBottomSheet(
  //       context: context,
  //       isScrollControlled: true,
  //       shape: RoundedRectangleBorder(
  //         borderRadius: BorderRadius.only(
  //           topLeft: Radius.circular(30),
  //           topRight: Radius.circular(30),
  //         ),
  //       ),
  //       builder: (BuildContext context) {
  //         return Wrap(children: [
  //           FutureBuilder<List<Provinces>>(
  //             future: service.downloadJSONAllProvincesList(),
  //             builder: (context, snapshot) {
  //               if (snapshot.hasData) {
  //                 List<Provinces>? projects = snapshot.data;
  //                 return FilterProvinces(
  //                   projects!,
  //                 );
  //               } else if (snapshot.hasError) {
  //                 return Text('${snapshot.error}');
  //               }
  //               //return  a circular progress indicator.
  //               return LoadingView();
  //             },
  //           ),
  //         ]);
  //       });
  // }

  // void _showBottomSheetMenu() {
  //   showModalBottomSheet(
  //       context: context,
  //       isScrollControlled: true,
  //       shape: RoundedRectangleBorder(
  //         borderRadius: BorderRadius.only(
  //           topLeft: Radius.circular(30),
  //           topRight: Radius.circular(30),
  //         ),
  //       ),
  //       builder: (BuildContext context) {
  //         return Wrap(
  //           children: [
  //             FilterMenu(),
  //           ],
  //         );
  //       });
  // }

  // void _showBottomSheet() {
  //   showModalBottomSheet(
  //       context: context,
  //       isScrollControlled: true,
  //       shape: RoundedRectangleBorder(
  //         borderRadius: BorderRadius.only(
  //           topLeft: Radius.circular(30),
  //           topRight: Radius.circular(30),
  //         ),
  //       ),
  //       builder: (BuildContext context) {
  //         return Wrap(
  //           children: [
  //             Filter(),
  //           ],
  //         );
  //       });
  // }
}

