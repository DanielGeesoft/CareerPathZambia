class Adverts {
  int InstitutionID;
  String AdvertImage;
  String AdvertImage2;
  String AdvertImage3;
  String AdvertImage4;
  String AdvertImage5;

  Adverts({
    //Key? key,
    required this.InstitutionID,
    required this.AdvertImage,
    required this.AdvertImage2,
    required this.AdvertImage3,
    required this.AdvertImage4,
    required this.AdvertImage5,
  });
  //: super(key: key);

  factory Adverts.fromJson(Map<String, dynamic> jsonData) {
    return Adverts(
      InstitutionID: jsonData['InstitutionID'],
      AdvertImage: jsonData['AdvertImage'],
      AdvertImage2: jsonData['AdvertImage2'],
      AdvertImage3: jsonData['AdvertImage3'],
      AdvertImage4: jsonData['AdvertImage4'],
      AdvertImage5: jsonData['AdvertImage5'],
    );
  }
}