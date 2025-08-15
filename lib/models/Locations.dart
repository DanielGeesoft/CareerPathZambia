
class Locations {
  String L_Id	;
  String L_Name	;

  Locations({
    //Key? key,
    required this.L_Id	,
    required this.L_Name	,
  });

  //: super(key: key);

  factory Locations.fromJson(Map<String, dynamic> jsonData) {
    return Locations(
      L_Id	: jsonData['L_Id'],
      L_Name	: jsonData['L_Name'],
    );
  }
}