
import 'package:careerpathtemplate/animation/ScaleRoute.dart';
import 'package:careerpathtemplate/pages/ProgramsPage.dart';
import 'package:careerpathtemplate/widgets/AdvertsWidget.dart';
import 'package:careerpathtemplate/widgets/AdvertsxWidget.dart';
import 'package:careerpathtemplate/widgets/InstitutionsOfferingProgram.dart';
import 'package:flutter/material.dart';


class InstProgramsPage extends StatefulWidget {
  String InstID;
  String InstitutionName;
  InstProgramsPage(this.InstID,this.InstitutionName,{Key? key}) : super(key: key);

  @override
  _ProgramsPageState createState() => _ProgramsPageState();
}
class _ProgramsPageState extends State<InstProgramsPage> {

  void handleTap(String id) {
    // Navigate to the next page and pass the ID
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ProgramsPage(widget.InstID,widget.InstitutionName,courses: [],ProgramID: id),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFFFAFAFA),
        elevation: 0,
        title: const Text(
          "Programs",
          style: TextStyle(
              color: Color(0xFF3a3737),
              fontSize: 16,
              fontWeight: FontWeight.w500),
        ),

      ),
      body: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            // AdvertsWidget(),
            // AdvertsCarousel(),
            Text(
              widget.InstitutionName,
              style: TextStyle(
                  fontSize: 22,
                  color: Color(0xFFa9a9a9),
                  fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 5,),
            const Divider(color: Colors.grey, height: 1,),
            const SizedBox(height: 20,),
            InkWell(
              onTap: () => handleTap('1'),
              // onTap: () {
              //   Navigator.push(
              //       context,
              //       ScaleRoute(
              //         page: ProgramsPage(widget.InstID, widget.InstitutionName,)
              //           // page: InstProgramsPage(widget.value.Inst_Id, widget.value.Inst_Name,)
              //       )
              //   );
              // },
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
                    'Short Courses',
                    style: TextStyle(
                        fontSize: 18.0,
                        color: Colors.black54,
                        fontWeight: FontWeight.w400),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20,),
            InkWell(
              onTap: () => handleTap('2'),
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

            const SizedBox(height: 20,),

            InkWell(
              onTap: () => handleTap('3'),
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
                    'Diplomas',
                    style: TextStyle(
                        fontSize: 18.0,
                        color: Colors.black54,
                        fontWeight: FontWeight.w400),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20,),

            InkWell(
              onTap: () => handleTap('4'),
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
                    'Post Graduate Diploma',
                    style: TextStyle(
                        fontSize: 18.0,
                        color: Colors.black54,
                        fontWeight: FontWeight.w400),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20,),

            InkWell(
              onTap: () => handleTap('5'),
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
                    'Bachelor’s Degree',
                    style: TextStyle(
                        fontSize: 18.0,
                        color: Colors.black54,
                        fontWeight: FontWeight.w400),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20,),
        InkWell(
          onTap: () => handleTap('6'),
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
            const SizedBox(height: 20,),
        InkWell(
          onTap: () => handleTap('7'),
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
                'PHDs',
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
      //bottomNavigationBar: BottomNavBarWidget(),
    );
  }
}