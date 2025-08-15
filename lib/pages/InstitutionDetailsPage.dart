import 'package:careerpathtemplate/Services/NetworkHelper.dart';
import 'package:careerpathtemplate/models/Institutions.dart';
import 'package:careerpathtemplate/pages/InstProgramsPage.dart';
import 'package:careerpathtemplate/pages/PDFPage.dart';
import 'package:careerpathtemplate/pages/ProgramsPage.dart';
import 'package:flutter/material.dart';
import 'package:careerpathtemplate/animation/ScaleRoute.dart';
import 'package:careerpathtemplate/pages/PaymentPage_Apply.dart';

// import 'package:careerpathtemplate/widgets/FoodDetailsSlider.dart';
import 'package:flutter/services.dart';
import 'package:get_it/get_it.dart';

class InstitutionDetailsPage extends StatefulWidget {
  final Institutions value;
  // final String UserID;
  // String Fullname;
  // String Phonenumner;
  // String Email;
  // String Gender;
  InstitutionDetailsPage({Key? key, required this.value,}) : super(key: key);

  // InstitutionDetailsPage({Key? key, required this.value,}) : super(key: key);

  @override
  _InstitutionDetailsPageState createState() => _InstitutionDetailsPageState();
}
NetworkService get service => GetIt.instance<NetworkService>();

class _InstitutionDetailsPageState extends State<InstitutionDetailsPage> {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 1,
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Color(0xFFFAFAFA),
          elevation: 0,
          leading: IconButton(
            icon: Icon(
              Icons.arrow_back_ios,
              color: Color(0xFF3a3737),
            ),
            onPressed: () => Navigator.of(context).pop(),
          ),
          // actions: <Widget>[
          //   IconButton(
          //       icon: Icon(
          //         Icons.business_center,
          //         color: Color(0xFF3a3737),
          //       ),
          //       onPressed: () {
          //         Navigator.push(context, ScaleRoute(page: FoodOrderPage()));
          //       })
          // ], systemOverlayStyle: SystemUiOverlayStyle.dark,
        ),
        body: SingleChildScrollView(
          padding: EdgeInsets.only(
            left: 15,
            right: 15,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: <Widget>[
              Card(
                semanticContainer: true,
                clipBehavior: Clip.antiAliasWithSaveLayer,
                child: Image.network(
                  widget.value.imageurl,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(3.0),
                ),
                elevation: 1,
                margin: EdgeInsets.all(5),
              ),
              Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: <Widget>[
                  Text(
                    widget.value.Inst_Name,
                    style: TextStyle(
                        fontSize: 20,
                        color: Color(0xFF3a3a3b),
                        fontWeight: FontWeight.w500),
                  ),
                ],
              ),
              PreferredSize(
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
                      text: 'Institution Details',
                    ),
                    // Tab(
                    //   text: 'Food Reviews',
                    // ),
                  ], // list of tabs
                ),
              ),
              Container(
                height: 150,
                child: TabBarView(
                  children: [
                    SingleChildScrollView(
                      child: Container(
                          color: Colors.white24,
                          child: Column(
                            children: <Widget>[
                              Column(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: <Widget>[
                                    Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: <Widget>[
                                        Text(
                                          '${widget.value.Inst_Address}',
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
                                    Text(
                                      'Phone: ${widget.value.Inst_Phonenumber}',
                                      style: const TextStyle(
                                          fontSize: 16,
                                          color: Color(0xFFa9a9a9),
                                          fontWeight: FontWeight.w400),
                                    ),
                                    const SizedBox(
                                      height: 5,
                                    ),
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
                                  ]),
                            ],
                          )),
                    ),
                    // Container(
                    //   color: Colors.white24,
                    //   child: DetailContentMenu(),
                    // ), // class name
                  ],
                ),
              ),
              Container(
                width: double.infinity,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: <Widget>[
                    InkWell(
                        onTap: () => {
                          Navigator.push(
                              context,
                              ScaleRoute(
                                   // page: ProgramsPage(widget.value.Inst_Id, widget.value.Inst_Name,)
                                  page: InstProgramsPage(widget.value.Inst_Id, widget.value.Inst_Name,)
                              )
                          )
                        },
                      child: Column(
                        children: <Widget>[
                          Icon(
                            Icons.school,
                            color: Color(0xFF23c58a),
                            size: 35,
                          ),
                          SizedBox(
                            height: 15,
                          ),
                          Text(
                            "Programs",
                            style: TextStyle(
                                fontSize: 14,
                                color: Color(0xFFa9a9a9),
                                fontWeight: FontWeight.w300),
                          )
                        ],
                      ),),

                    Column(
                      children: <Widget>[
                        Icon(
                          Icons.calendar_month,
                          color: Color(0xFF23c58a),
                          size: 35,
                        ),
                        SizedBox(
                          height: 15,
                        ),
                        Text(
                          "Calender",
                          style: TextStyle(
                              fontSize: 14,
                              color: Color(0xFFa9a9a9),
                              fontWeight: FontWeight.w300),
                        )
                      ],
                    ),


                    // InkWell(
                    //     onTap: () => {
                    //           Navigator.push(
                    //               context,
                    //               ScaleRoute(
                    //                   page: PDFPage(widget.value.Inst_Id,
                    //                       widget.value.Inst_Name)))
                    //         },
                    //     child: Column(
                    //       children: <Widget>[
                    //         Icon(
                    //           Icons.list_alt,
                    //           color: Color(0xFF23c58a),
                    //           size: 35,
                    //         ),
                    //         SizedBox(
                    //           height: 15,
                    //         ),
                    //         Text(
                    //           "Brochure",
                    //           style: TextStyle(
                    //               fontSize: 14,
                    //               color: Color(0xFFa9a9a9),
                    //               fontWeight: FontWeight.w300),
                    //         )
                    //       ],
                    //     )
                    // ),

                  ],
                ),
              )
              // BottomMenu(),
            ],
          ),
        ),
      ),
    );
  }
}

class BottomMenu extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: <Widget>[
          Column(
            children: <Widget>[
              Icon(
                Icons.app_registration,
                color: Color(0xFF404aff),
                size: 35,
              ),
              SizedBox(
                height: 15,
              ),
              Text(
                "Apply",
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
                Icons.school,
                color: Color(0xFF23c58a),
                size: 35,
              ),
              SizedBox(
                height: 15,
              ),
              Text(
                "Programs",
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
                Icons.list_alt,
                color: Color(0xFFff0654),
                size: 35,
              ),
              SizedBox(
                height: 15,
              ),
              Text(
                "Brochure",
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
                Icons.call,
                color: Color(0xFFe95959),
                size: 35,
              ),
              SizedBox(
                height: 15,
              ),
              Text(
                "Call",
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

class AddToCartMenu extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.remove),
            color: Colors.black,
            iconSize: 30,
          ),
          InkWell(
            onTap: () {
              // Navigator.push(context, ScaleRoute(page: PaymentPage_Apply()));
            },
            child: Container(
              width: 200.0,
              height: 45.0,
              decoration: new BoxDecoration(
                color: Color(0xFFfd2c2c),
                border: Border.all(color: Colors.white, width: 2.0),
                borderRadius: BorderRadius.circular(10.0),
              ),
              child: Center(
                child: Text(
                  'Add To Bag',
                  style: new TextStyle(
                      fontSize: 18.0,
                      color: Colors.white,
                      fontWeight: FontWeight.w400),
                ),
              ),
            ),
          ),
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.add),
            color: Color(0xFFfd2c2c),
            iconSize: 30,
          ),
        ],
      ),
    );
  }
}

class DetailContentMenu extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      child: Text(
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
