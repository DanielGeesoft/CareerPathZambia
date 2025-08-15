

import 'package:careerpathtemplate/widgets/AdvertsxWidget.dart';
import 'package:careerpathtemplate/widgets/InstitutionsOfferingProgram.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';


class ProgramsPageFiller extends StatefulWidget {
  const ProgramsPageFiller({super.key,});

  @override
  _ProgramsPageState createState() => _ProgramsPageState();
}
class _ProgramsPageState extends State<ProgramsPageFiller> {

  String Program = '';
  String ProgramID = '';

  String courseCount = 'Loading...';
  String courseCount2 = 'Loading...';
  String courseCount3 = 'Loading...';
  String courseCount4 = 'Loading...';
  String courseCount5 = 'Loading...';
  String courseCount6 = 'Loading...';
  String courseCount7 = 'Loading...';

  @override
  void initState() {
    super.initState();
    fetchCourseCount1();
    fetchCourseCount2();
    fetchCourseCount3();
    fetchCourseCount4();
    fetchCourseCount5();
    fetchCourseCount6();
    fetchCourseCount7();
  }
  Future<void> fetchCourseCount1() async {
    final url = Uri.parse('https://careerpathzm.com/DBHelper/Functions.php?getSCourseCount&ProgramID=1');

    try {
      final response = await http.get(url);
      if (response.statusCode == 200) {
        final data = json.decode(response.body);

        // Extract a specific item based on the JSON structure
        if (data is List && data.isNotEmpty) {
          setState(() {
            courseCount = data[0]['programCount'].toString(); // Extract CourseCount
          });
        } else {
          setState(() {
            courseCount = 'No data found';
          });
        }
      } else {
        setState(() {
          courseCount = 'Error: ${response.statusCode}';
        });
      }
    } catch (e) {
      setState(() {
        courseCount = 'Failed to load';
      });
    }
  }
  Future<void> fetchCourseCount2() async {
    final url = Uri.parse('https://careerpathzm.com/DBHelper/Functions.php?getSCourseCount&ProgramID=2');

    try {
      final response = await http.get(url);
      if (response.statusCode == 200) {
        final data = json.decode(response.body);

        // Extract a specific item based on the JSON structure
        if (data is List && data.isNotEmpty) {
          setState(() {
            courseCount2 = data[0]['programCount'].toString(); // Extract CourseCount
          });
        } else {
          setState(() {
            courseCount2 = 'No data found';
          });
        }
      } else {
        setState(() {
          courseCount2 = 'Error: ${response.statusCode}';
        });
      }
    } catch (e) {
      setState(() {
        courseCount2 = 'Failed to load';
      });
    }
  }
  Future<void> fetchCourseCount3() async {
    final url = Uri.parse('https://careerpathzm.com/DBHelper/Functions.php?getSCourseCount&ProgramID=3');

    try {
      final response = await http.get(url);
      if (response.statusCode == 200) {
        final data = json.decode(response.body);

        // Extract a specific item based on the JSON structure
        if (data is List && data.isNotEmpty) {
          setState(() {
            courseCount3 = data[0]['programCount'].toString(); // Extract CourseCount
          });
        } else {
          setState(() {
            courseCount3 = 'No data found';
          });
        }
      } else {
        setState(() {
          courseCount3 = 'Error: ${response.statusCode}';
        });
      }
    } catch (e) {
      setState(() {
        courseCount3 = 'Failed to load';
      });
    }
  }
  Future<void> fetchCourseCount4() async {
    final url = Uri.parse('https://careerpathzm.com/DBHelper/Functions.php?getSCourseCount&ProgramID=4');

    try {
      final response = await http.get(url);
      if (response.statusCode == 200) {
        final data = json.decode(response.body);

        // Extract a specific item based on the JSON structure
        if (data is List && data.isNotEmpty) {
          setState(() {
            courseCount4 = data[0]['programCount'].toString(); // Extract CourseCount
          });
        } else {
          setState(() {
            courseCount4 = 'No data found';
          });
        }
      } else {
        setState(() {
          courseCount4 = 'Error: ${response.statusCode}';
        });
      }
    } catch (e) {
      setState(() {
        courseCount4 = 'Failed to load';
      });
    }
  }
  Future<void> fetchCourseCount5() async {
    final url = Uri.parse('https://careerpathzm.com/DBHelper/Functions.php?getSCourseCount&ProgramID=5');

    try {
      final response = await http.get(url);
      if (response.statusCode == 200) {
        final data = json.decode(response.body);

        // Extract a specific item based on the JSON structure
        if (data is List && data.isNotEmpty) {
          setState(() {
            courseCount5 = data[0]['programCount'].toString(); // Extract CourseCount
          });
        } else {
          setState(() {
            courseCount5 = 'No data found';
          });
        }
      } else {
        setState(() {
          courseCount5 = 'Error: ${response.statusCode}';
        });
      }
    } catch (e) {
      setState(() {
        courseCount5 = 'Failed to load';
      });
    }
  }
  Future<void> fetchCourseCount6() async {
    final url = Uri.parse('https://careerpathzm.com/DBHelper/Functions.php?getSCourseCount&ProgramID=6');

    try {
      final response = await http.get(url);
      if (response.statusCode == 200) {
        final data = json.decode(response.body);

        // Extract a specific item based on the JSON structure
        if (data is List && data.isNotEmpty) {
          setState(() {
            courseCount6 = data[0]['programCount'].toString(); // Extract CourseCount
          });
        } else {
          setState(() {
            courseCount6 = 'No data found';
          });
        }
      } else {
        setState(() {
          courseCount6 = 'Error: ${response.statusCode}';
        });
      }
    } catch (e) {
      setState(() {
        courseCount6 = 'Failed to load';
      });
    }
  }
  Future<void> fetchCourseCount7() async {
    final url = Uri.parse('https://careerpathzm.com/DBHelper/Functions.php?getSCourseCount&ProgramID=7');

    try {
      final response = await http.get(url);
      if (response.statusCode == 200) {
        final data = json.decode(response.body);

        // Extract a specific item based on the JSON structure
        if (data is List && data.isNotEmpty) {
          setState(() {
            courseCount7 = data[0]['programCount'].toString(); // Extract CourseCount
          });
        } else {
          setState(() {
            courseCount7 = 'No data found';
          });
        }
      } else {
        setState(() {
          courseCount7 = 'Error: ${response.statusCode}';
        });
      }
    } catch (e) {
      setState(() {
        courseCount7 = 'Failed to load';
      });
    }
  }

  void handleTap(String id) {
    // Navigate to the next page and pass the ID
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => InstitutionsOfferingProgram(intprograms: [],'',ProgramID: id),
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
            AdvertsCarousel(),
            const Divider(color: Colors.grey, height: 1,),
            const SizedBox(height: 8,),
            InkWell(
              onTap: () => handleTap('1'), // Replace with your function
              child: Container(
                width: 350.0,
                height: 60.0,
                decoration: BoxDecoration(
                  color: Colors.white54,
                  border: Border.all(color: Colors.black12, width: 2.0),
                  borderRadius: BorderRadius.circular(10.0),
                ),
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        'Short Courses',
                        style: TextStyle(
                          fontSize: 18.0,
                          color: Colors.black54,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      Text(
                        'Courses: '+courseCount, // Display extracted value
                        style: const TextStyle(
                          fontSize: 16.0,
                          color: Colors.black45,
                          fontWeight: FontWeight.w300,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
           /*
            InkWell(
              onTap: () => handleTap('1'),
              child: Container(
                width: 350.0,
                height: 45.0,
                decoration: BoxDecoration(
                  color: Colors.white54,
                  border: Border.all(color: Colors.black12, width: 2.0),
                  borderRadius: BorderRadius.circular(10.0),
                ),
                child: const Center(
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Short Courses',
                          style: TextStyle(
                            fontSize: 18.0,
                            color: Colors.black54,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        Text(
                          'Another Text',  // Replace with your desired text
                          style: TextStyle(
                            fontSize: 16.0,
                            color: Colors.black45,
                            fontWeight: FontWeight.w300,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
*/
            const SizedBox(height: 20,),
            InkWell(
              onTap: () => handleTap('2'), // Replace with your function
              child: Container(
                width: 350.0,
                height: 60.0,
                decoration: BoxDecoration(
                  color: Colors.white54,
                  border: Border.all(color: Colors.black12, width: 2.0),
                  borderRadius: BorderRadius.circular(10.0),
                ),
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        'Certificates',
                        style: TextStyle(
                          fontSize: 18.0,
                          color: Colors.black54,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      Text(
                        'Courses: '+courseCount2, // Display extracted value
                        style: const TextStyle(
                          fontSize: 16.0,
                          color: Colors.black45,
                          fontWeight: FontWeight.w300,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20,),

            InkWell(
              onTap: () => handleTap('3'), // Replace with your function
              child: Container(
                width: 350.0,
                height: 60.0,
                decoration: BoxDecoration(
                  color: Colors.white54,
                  border: Border.all(color: Colors.black12, width: 2.0),
                  borderRadius: BorderRadius.circular(10.0),
                ),
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        'Diploams',
                        style: TextStyle(
                          fontSize: 18.0,
                          color: Colors.black54,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      Text(
                        'Courses: '+courseCount3, // Display extracted value
                        style: const TextStyle(
                          fontSize: 16.0,
                          color: Colors.black45,
                          fontWeight: FontWeight.w300,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20,),

            InkWell(
              onTap: () => handleTap('4'), // Replace with your function
              child: Container(
                width: 350.0,
                height: 60.0,
                decoration: BoxDecoration(
                  color: Colors.white54,
                  border: Border.all(color: Colors.black12, width: 2.0),
                  borderRadius: BorderRadius.circular(10.0),
                ),
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        'Post Graduate Diploma',
                        style: TextStyle(
                          fontSize: 18.0,
                          color: Colors.black54,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      Text(
                        'Courses: '+courseCount4, // Display extracted value
                        style: const TextStyle(
                          fontSize: 16.0,
                          color: Colors.black45,
                          fontWeight: FontWeight.w300,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20,),

            InkWell(
              onTap: () => handleTap('5'), // Replace with your function
              child: Container(
                width: 350.0,
                height: 60.0,
                decoration: BoxDecoration(
                  color: Colors.white54,
                  border: Border.all(color: Colors.black12, width: 2.0),
                  borderRadius: BorderRadius.circular(10.0),
                ),
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        'Bachelor’s Degree',
                        style: TextStyle(
                          fontSize: 18.0,
                          color: Colors.black54,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      Text(
                        'Courses: '+courseCount5, // Display extracted value
                        style: const TextStyle(
                          fontSize: 16.0,
                          color: Colors.black45,
                          fontWeight: FontWeight.w300,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20,),
            InkWell(
              onTap: () => handleTap('6'), // Replace with your function
              child: Container(
                width: 350.0,
                height: 60.0,
                decoration: BoxDecoration(
                  color: Colors.white54,
                  border: Border.all(color: Colors.black12, width: 2.0),
                  borderRadius: BorderRadius.circular(10.0),
                ),
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        'Masters Degree',
                        style: TextStyle(
                          fontSize: 18.0,
                          color: Colors.black54,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      Text(
                        'Courses: '+courseCount7, // Display extracted value
                        style: const TextStyle(
                          fontSize: 16.0,
                          color: Colors.black45,
                          fontWeight: FontWeight.w300,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20,),
            InkWell(
              onTap: () => handleTap('7'), // Replace with your function
              child: Container(
                width: 350.0,
                height: 60.0,
                decoration: BoxDecoration(
                  color: Colors.white54,
                  border: Border.all(color: Colors.black12, width: 2.0),
                  borderRadius: BorderRadius.circular(10.0),
                ),
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        'PHDs',
                        style: TextStyle(
                          fontSize: 18.0,
                          color: Colors.black54,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      Text(
                        'Courses: '+courseCount7, // Display extracted value
                        style: const TextStyle(
                          fontSize: 16.0,
                          color: Colors.black45,
                          fontWeight: FontWeight.w300,
                        ),
                      ),
                    ],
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