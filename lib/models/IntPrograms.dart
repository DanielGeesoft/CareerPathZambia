class IntPrograms {
  String ID;
  String programID;
  String InstitutionID;
  String Inst_Name;
  String C_Duration;
  String CourseName;

  IntPrograms({
    //Key? key,
    required this.ID,
    required this.programID	,
    required this.InstitutionID	,
    required this.Inst_Name,
    required this.C_Duration,
    required this.CourseName,
  });
  //: super(key: key);

  factory IntPrograms.fromJson(Map<String, dynamic> jsonData) {
    return IntPrograms(
      ID: jsonData['ID'],
      programID	: jsonData['programID'],
      InstitutionID	: jsonData['InstitutionID'],
      Inst_Name: jsonData['Inst_Name'],
      C_Duration: jsonData['C_Duration'],
      CourseName: jsonData['CourseName'],
    );
  }
}