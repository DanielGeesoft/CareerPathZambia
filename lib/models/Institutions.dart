class Institutions {
  String Inst_Id;
  String imageurl;
  String Inst_Name;
  String Inst_Address;
  String Inst_Phonenumber;
  String Inst_Email;
  String LocationID;
  String Inst_RegisteredDate;
  String Inst_Active;
  String TypeID;
  String InstitutionType;
  String Location;

  Institutions({
    //Key? key,
    required this.Inst_Id,
    required this.imageurl,
    required this.Inst_Name,
    required this.Inst_Address,
    required this.Inst_Phonenumber,
    required this.Inst_Email,
    required this.LocationID,
    required this.Inst_RegisteredDate,
    required this.Inst_Active,
    required this.TypeID,
    required this.InstitutionType,
    required this.Location,
  });
  //: super(key: key);

  factory Institutions.fromJson(Map<String, dynamic> jsonData) {
    return Institutions(
      Inst_Id: jsonData['Inst_Id'],
      imageurl: jsonData['imageurl'],
      Inst_Name: jsonData['Inst_Name'],
      Inst_Address: jsonData['Inst_Address'],
      Inst_Phonenumber: jsonData['Inst_Phonenumber'],
      Inst_Email: jsonData['Inst_Email'],
      LocationID: jsonData['LocationID'],
      Inst_RegisteredDate: jsonData['Inst_RegisteredDate'],
      Inst_Active: jsonData['Inst_Active'],
      TypeID: jsonData['TypeID'],
      InstitutionType: jsonData['InstitutionType'],
      Location: jsonData['Location'],
    );
  }
}