class Courses {
  String ID;
  String ProgramID;
  String ProgramName;
  String Inst_ID;
  String Inst_Name;
  String C_Duration;
  String CourseName;
  // String course_file;

  Courses({
    //Key? key,
    required this.ID,
    required this.ProgramID,
    required this.ProgramName,
    required this.Inst_ID,
    required this.Inst_Name,
    required this.C_Duration,
    required this.CourseName,
    // required this.course_file,
  });
  //: super(key: key);

  factory Courses.fromJson(Map<String, dynamic> jsonData) {
    return Courses(
      ID: jsonData['ID'],
      ProgramID	: jsonData['ProgramID'],
      ProgramName		: jsonData['ProgramName'],
      Inst_ID: jsonData['Inst_ID'],
      Inst_Name: jsonData['Inst_Name'],
      C_Duration: jsonData['C_Duration'],
      CourseName: jsonData['CourseName'],
      // course_file: jsonData['CourseFileUrl'],
    );
  }
}