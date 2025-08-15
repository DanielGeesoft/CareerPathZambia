// import 'package:careerpathtemplate/pages/ProfilePage.dart';
import 'package:careerpathtemplate/Services/NetworkHelper.dart';
import 'package:careerpathtemplate/pages/ProfilePage.dart';
import 'package:careerpathtemplate/pages/HomePage.dart';
import 'package:careerpathtemplate/pages/InstitutionsPage.dart';
import 'package:careerpathtemplate/pages/InstitutionsPagex.dart';
import 'package:careerpathtemplate/pages/ProgramsPage.dart';
import 'package:careerpathtemplate/pages/ProgramsPageFiller.dart';
import 'package:careerpathtemplate/pages/ScholarshipsPage.dart';
import 'package:careerpathtemplate/widgets/FilterListView.dart';
import 'package:careerpathtemplate/widgets/InstitutionsListWidgetx.dart';
// import 'package:careerpathtemplate/pages/InstitutionsPage.dart';
// import 'package:careerpathtemplate/pages/ProgramsPage.dart';
// import 'package:careerpathtemplate/pages/ScholarshipsPage.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get_it/get_it.dart';
// import 'package:in_app_update/in_app_update.dart';

class BottomNavBarWidget_Profile extends StatefulWidget {
  String UserID;
  String Fullname;
  String Phonenumner;
  String Email;
  String Gender;
  String LocationID;
  String loginValue;
  BottomNavBarWidget_Profile(this.UserID,this.Fullname,this.Phonenumner,this.Email,this.Gender,this.LocationID,this.loginValue,{Key? key}) : super(key: key);

  @override
  _BottomNavBarWidgetState createState() => _BottomNavBarWidgetState();
}

class _BottomNavBarWidgetState extends State<BottomNavBarWidget_Profile> {

  // AppUpdateInfo? _updateInfo;


  int _selectedTabIndex = 1;

  late List<Widget> _pages;
  @override
  void initState() {
    // _checkForUpdate();
    _pages = [
      HomePage(),
      ProfilePage(widget.UserID,widget.Fullname,widget.Phonenumner,widget.Email,widget.Gender, widget.LocationID),
      // InstitutionsPage(widget.UserID,widget.Fullname,widget.Phonenumner,widget.Email,widget.Gender),
      InstitutionsListWidgetx(institutions: [],widget.UserID,),
      ProgramsPageFiller(),
      ScholarshipsPage(),
    ];
    super.initState();
  }
/*
  Future<void> _checkForUpdate() async {
    try {
      AppUpdateInfo updateInfo = await InAppUpdate.checkForUpdate();
      if (updateInfo.updateAvailability == UpdateAvailability.updateAvailable) {
        _promptUpdate(updateInfo);
      }
    } catch (e) {
      print('Error checking for updates: $e');
    }
  }
  void _promptUpdate(AppUpdateInfo updateInfo) {
    if (updateInfo.immediateUpdateAllowed) {
      InAppUpdate.performImmediateUpdate().catchError((e) {
        print('Immediate update failed: $e');
      });
    } else if (updateInfo.flexibleUpdateAllowed) {
      InAppUpdate.startFlexibleUpdate().then((_) {
        InAppUpdate.completeFlexibleUpdate().catchError((e) {
          print('Flexible update completion failed: $e');
        });
      }).catchError((e) {
        print('Flexible update failed: $e');
      });
    }
  }
  */

  // final List _pages = [
  //   HomePage(),
  //   ProfilePage(userID),
  //   InstitutionsPage(),
  //   // const ProgramsPage(),
  //   // const ScholarshipsPage(),
  // ];

  //static List<Spacecraft>? get spacecrafts => null;

  _changeIndex(int index) {
    setState(() {
      _selectedTabIndex = index;
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      /*  appBar: AppBar(
          title: Text("bottom navigation"), backgroundColor: Colors.lightBlue[900]),*/
      body: Center(child: _pages[_selectedTabIndex]),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedTabIndex,
        selectedItemColor: const Color(0xFFfd5352),
        onTap: _changeIndex,
        type: BottomNavigationBarType.fixed,
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: ('Home'),
          ),
          BottomNavigationBarItem(
            icon: Icon(FontAwesomeIcons.user),
            label: ('Profile'),
          ),
          BottomNavigationBarItem(
              icon: Icon(Icons.school), label: ('Institutions')),
          BottomNavigationBarItem(
            icon: Icon(Icons.note_alt),
            label: ('Programs'),
          ),
          BottomNavigationBarItem(
            icon: Icon(FontAwesomeIcons.schoolFlag),
            label: ('Scholarship'),
          ),

        ],
      ),
    );

//     int _selectedIndex = 0;
//     void _onItemTapped(int index) {
//       setState(() {
//         _selectedIndex = index;
// //        navigateToScreens(index);
//       });
//     }
//
//     return BottomNavigationBar(
//       type: BottomNavigationBarType.fixed,
//       items: const <BottomNavigationBarItem>[
//         BottomNavigationBarItem(
//           icon: Icon(Icons.home),
//           label:('Home'),
//           ),
//         BottomNavigationBarItem(
//           icon: Icon(Icons.school),
//           label:('Institutions')
//         ),
//         BottomNavigationBarItem(
//           icon: Icon(Icons.note_alt),
//           label:('Programs'),
//         ),
//         BottomNavigationBarItem(
//           icon: Icon(FontAwesomeIcons.user),
//           label:('Scholarship'),
//         ),
//       ],
//       currentIndex: _selectedIndex,
//       selectedItemColor: Color(0xFFfd5352),
//       onTap: _onItemTapped,
//     );
  }
}
