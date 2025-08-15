
import 'dart:convert';
import 'dart:io';
import 'package:careerpathtemplate/models/Courses.dart';
import 'package:careerpathtemplate/models/Institutions.dart';
import 'package:careerpathtemplate/models/IntPrograms.dart';
import 'package:careerpathtemplate/models/Locations.dart';
import 'package:careerpathtemplate/models/LoginResult.dart';
import 'package:careerpathtemplate/models/OTPVerify.dart';
import 'package:careerpathtemplate/models/Otpmessage.dart';
import 'package:http/http.dart';
import 'package:http/http.dart';
import 'dart:developer';
import 'dart:convert' as convert;
import 'package:http/http.dart' as http;
import 'package:mime/mime.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http_parser/http_parser.dart';




class NetworkService{
  late String gvUserID;
  // late String gvProjectID;
  // late String gvSectionsID;
  // late String gvTradesID;
  // late String gvResourcePerTradeID;
  // late String gvAllResourcesID;
  late String gvLoggedinuser;
  late String gvotp;
  late String gvotpRevceiverPhoneNo;
  late String otpReceiverPhoneNo;
  late String loginValue='1';

  // static String gvURLopt = "https://careerpathzm.com/DBHelper/Functions.php?";
  static String gvURL = "http://www.careerpathzm.com/DBHelper/Functions.php?";
  // static String gvURLMaps = "http://192.168.8.104:8080/RoomScout/Maplist_Servlet?";

  Future<OtpMessage> GenerateOTPCode(String lvPhoneNumber, bool testMode)async{
    OtpMessage _OTpResult;
    if (!testMode) {
      String _url = gvURL + "generateOTP"+
          "&phoneNumber="+lvPhoneNumber;
      var jsonEndpoint = Uri.parse(_url);
      var response = await http.get(
          jsonEndpoint ,
          headers: {
            "Accept": "application/json"
          });
      if (response.statusCode == 200){
        // If server returned 200 OK response, then parse the JSON.
        if (!response.body.contains("{}")) {
          log(response.body);
          _OTpResult = OtpMessage.fromJson(json.decode(response.body));
          SharedPreferences appPrefs = await SharedPreferences.getInstance();
          gvotp = _OTpResult.OTPCode;
          gvotpRevceiverPhoneNo = _OTpResult.ReceiverPhoneNo;
          appPrefs.setString("message", _OTpResult.message);
        } else {
          _OTpResult = OtpMessage("this.message", "this.otp","this.Number");
        }
        return _OTpResult;
      } else {
        log("Error with http");
        // If the server did not return a 200 OK response, then throw an exception.
        throw Exception('Failed to get user details');
      }
    } else {
      _OTpResult =  OtpMessage( "N/A", "N/A", "N/A");
      return _OTpResult;
    }
  }

  //===========================ReGenerate otp number=========================================================
  Future<OtpMessage> RegenerateOTPCode(bool testMode)async{
    OtpMessage _OTpResult;
    if (!testMode) {
      String _url = gvURL + "generateOTP"+
          "&phoneNumber="+gvotpRevceiverPhoneNo;
      var jsonEndpoint = Uri.parse(_url);

      var response = await http.get(
          jsonEndpoint ,
          headers: {
            "Accept": "application/json"
          });
      if (response.statusCode == 200){
        // If server returned 200 OK response, then parse the JSON.
        if (!response.body.contains("{}")) {
          log(response.body);
          _OTpResult = OtpMessage.fromJson(json.decode(response.body));
          SharedPreferences appPrefs = await SharedPreferences.getInstance();
          gvotp = _OTpResult.OTPCode;
          appPrefs.setString("message", _OTpResult.message);
        } else {
          _OTpResult = OtpMessage("this.message", "this.otp","this.Number");
        }
        return _OTpResult;
      } else {
        log("Error with http");
        // If the server did not return a 200 OK response, then throw an exception.
        throw Exception('Failed to get user details');
      }
    } else {
      _OTpResult =  OtpMessage( "N/A", "N/A", "N/A");
      return _OTpResult;
    }
  }

  //===========================Verify otp number=========================================================
  Future<OtpVerify> VerifyOTP(String lvOTPNumber, bool testMode)async{
    OtpVerify _otpverification;
    if (!testMode) {
      String _url = gvURL + "VerifyingOTP=VerifyingOTP"+
          "&OTPNo="+lvOTPNumber;
      var jsonEndpoint = Uri.parse(_url);

      var response = await http.get(
          jsonEndpoint ,
          headers: {
            "Accept": "application/json"
          });
      if (response.statusCode == 200){
        // If server returned 200 OK response, then parse the JSON.
        if (!response.body.contains("{}")) {
          log(response.body);
          _otpverification = OtpVerify.fromJson(json.decode(response.body));
          SharedPreferences appPrefs = await SharedPreferences.getInstance();
          gvotp = _otpverification.OTPCode;
          otpReceiverPhoneNo = _otpverification.ReceiverPhoneNo;
          appPrefs.setString("ReceiverNumber", _otpverification.ReceiverPhoneNo);
        } else {
          _otpverification = OtpVerify("this.ID", "this.ReceiverPhoneNo","this.otp","Date");
        }
        return _otpverification;
      } else {
        log("Error with http");
        // If the server did not return a 200 OK response, then throw an exception.
        throw Exception('Failed to get user details');
      }
    } else {
      _otpverification =  OtpVerify( "N/A", "N/A","N/A", "N/A");
      return _otpverification;
    }
  }

//===========================User login=========================================================
  Future<LoginResult> doLogin(String lvUserName, String lvPassword, bool testMode)async{
    LoginResult loginResult;
    if (!testMode) {
      String url = gvURL + "StudentLogin"+
          "&username="+lvUserName+
          "&password="+lvPassword;
      var jsonEndpoint = Uri.parse(url);
      var response = await http.get(
          jsonEndpoint ,
          headers: {
            "Accept": "application/json"
          });
      if (response.statusCode == 200){
        // If server returned 200 OK response, then parse the JSON.
        if (!response.body.contains("{}")){
          log(response.body);
          loginResult = LoginResult.fromJson(json.decode(response.body));
          SharedPreferences appPrefs = await SharedPreferences.getInstance();
          gvUserID = loginResult.ID.toString();
          // gvactive = _loginResult.Active;
          gvLoggedinuser =loginResult.Fullname.toString() + loginResult.PhoneNo;
          // gvLoggedinuserGender = _loginResult.Sex.toString();
          appPrefs.setString("userid", loginResult.ID.toString());

        }
        else{
          loginResult = LoginResult("this.ID", "this.Fullname",  "this.Email","this.PhoneNo", "this.Gender", "this.locactionID", "this.Username","this.Password","this.CreationDate");
        }
        return loginResult;
      }else{
        log("Error with http");
        // If the server did not return a 200 OK response, then throw an exception.
        throw Exception('Failed to get user details');
      }
    }else{
      loginResult =  LoginResult( "N/A", "N/A",  "N/A","N/A","N/A","N/A","N/A","N/A","N/A");
      return loginResult;
    }
  }

  // GETTING A LIST OF INSTITUTIONS
  Future<List<Institutions>> downloadJSONInstituionsList() async {
    var jsonEndpoint = Uri.parse(gvURL + "getinstitutions");
    // var jsonEndpoint = Uri.parse("http://www.careerpathzm.com/DBHelper/Functions.php?getinstitutions");
    final response = await get(jsonEndpoint);

    if (response.statusCode == 200) {
      List spacecrafts = json.decode(response.body);
      // gvProjectID = spacecrafts[0]["ID"].toString();
      // print (gvProjectID);
      return spacecrafts
          .map((spacecraft) => Institutions.fromJson(spacecraft))
          .toList();
    } else {
      throw Exception('We were not able to successfully download the json data.');
    }
  }

  // GETTING A LIST OF LOCATIONS
  Future<List<Locations>> downloadJSONLocationsList() async {
    var jsonEndpoint = Uri.parse(gvURL + "getlocation");
    // var jsonEndpoint = Uri.parse("http://www.careerpathzm.com/DBHelper/Functions.php?getinstitutions");
    final response = await get(jsonEndpoint);

    if (response.statusCode == 200) {
      List spacecrafts = json.decode(response.body);
      // gvProjectID = spacecrafts[0]["ID"].toString();
      // print (gvProjectID);
      return spacecrafts
          .map((spacecraft) => Locations.fromJson(spacecraft))
          .toList();
    } else {
      throw Exception('We were not able to successfully download the json data.');
    }
  }

  // GETTING A LIST OF INSTITUTIONS PDF FILES
  Future<List<Courses>> downloadJSONInstitutionPDF(String lvInstID) async {
    var jsonEndpoint = Uri.parse(gvURL + "getInstitutionCourse&Inst_ID="+lvInstID+"");
    // var jsonEndpoint = Uri.parse("https://www.careerpathzm.com/DBHelper/Functions.php?getInstitutionCourse&Inst_ID=1");
    final response = await get(jsonEndpoint);

    if (response.statusCode == 200) {
      List spacecrafts = json.decode(response.body);
      // gvProjectID = spacecrafts[0]["ID"].toString();
      // print (gvProjectID);
      return spacecrafts
          .map((spacecraft) => Courses.fromJson(spacecraft))
          .toList();
    } else {
      throw Exception('We were not able to successfully download the json data.');
    }
  }

  // GETTING A LIST OF PROGRAMS PER SCHOOL SELECTION
  Future<List<Courses>> downloadJSONSchoolCourses(lvInstID,lvProgID) async {
    // var jsonEndpoint = Uri.parse("https://careerpathzm.com/DBHelper/Functions.php?spGetInstCourseByProgram&Institute_Id=13&Program_ID=3");
    var jsonEndpoint = Uri.parse(gvURL + "spGetInstCourseByProgram&Institute_Id="+lvInstID+"&Program_ID="+lvProgID+"");
    // var jsonEndpoint = Uri.parse(gvURL + "getInstitutionCourse&Inst_Id="+lvInstID+"");
    final response = await get(jsonEndpoint);

    if (response.statusCode == 200) {
      List spacecrafts = json.decode(response.body);
      // gvProjectID = spacecrafts[0]["ID"].toString();
      // print (gvProjectID);
      return spacecrafts
          .map((spacecraft) => Courses.fromJson(spacecraft))
          .toList();
    } else {
      throw Exception('We were not able to successfully download the json data.');
    }
  }
  //====================GET SHORT COURSES=============================================
  // GETTING A LIST OF INSTITUTIONS
  Future<List<IntPrograms>> downloadJSONShortCousesList(lvProgID) async {
    // var jsonEndpoint = Uri.parse(gvURL + "getProgramCourses&ID=1");
    var jsonEndpoint = Uri.parse(gvURL + "getProgramCourses&ID="+lvProgID+"");
    final response = await get(jsonEndpoint);

    if (response.statusCode == 200) {
      List spacecrafts = json.decode(response.body);
      // gvProjectID = spacecrafts[0]["ID"].toString();
      // print (gvProjectID);
      return spacecrafts
          .map((spacecraft) => IntPrograms.fromJson(spacecraft))
          .toList();
    } else {
      throw Exception('We were not able to successfully download the json data.');
    }
  }
  Future<List<IntPrograms>> downloadJSONCertificateList() async {
    var jsonEndpoint = Uri.parse(gvURL + "getProgramCourses&ID=2");
    // var jsonEndpoint = Uri.parse("http://www.careerpathzm.com/DBHelper/Functions.php?getinstitutions");
    final response = await get(jsonEndpoint);

    if (response.statusCode == 200) {
      List spacecrafts = json.decode(response.body);
      // gvProjectID = spacecrafts[0]["ID"].toString();
      // print (gvProjectID);
      return spacecrafts
          .map((spacecraft) => IntPrograms.fromJson(spacecraft))
          .toList();
    } else {
      throw Exception('We were not able to successfully download the json data.');
    }
  }
  Future<List<IntPrograms>> downloadJSONDiplomaList() async {
    var jsonEndpoint = Uri.parse(gvURL + "getProgramCourses&ID=3");
    // var jsonEndpoint = Uri.parse("http://www.careerpathzm.com/DBHelper/Functions.php?getinstitutions");
    final response = await get(jsonEndpoint);

    if (response.statusCode == 200) {
      List spacecrafts = json.decode(response.body);
      // gvProjectID = spacecrafts[0]["ID"].toString();
      // print (gvProjectID);
      return spacecrafts
          .map((spacecraft) => IntPrograms.fromJson(spacecraft))
          .toList();
    } else {
      throw Exception('We were not able to successfully download the json data.');
    }
  }
  Future<List<IntPrograms>> downloadJSONPostGraduateDiplomaList() async {
    var jsonEndpoint = Uri.parse(gvURL + "getProgramCourses&ID=4");
    // var jsonEndpoint = Uri.parse("http://www.careerpathzm.com/DBHelper/Functions.php?getinstitutions");
    final response = await get(jsonEndpoint);

    if (response.statusCode == 200) {
      List spacecrafts = json.decode(response.body);
      // gvProjectID = spacecrafts[0]["ID"].toString();
      // print (gvProjectID);
      return spacecrafts
          .map((spacecraft) => IntPrograms.fromJson(spacecraft))
          .toList();
    } else {
      throw Exception('We were not able to successfully download the json data.');
    }
  }
  Future<List<IntPrograms>> downloadJSONBachelorsDegreeList() async {
    var jsonEndpoint = Uri.parse(gvURL + "getProgramCourses&ID=5");
    // var jsonEndpoint = Uri.parse("http://www.careerpathzm.com/DBHelper/Functions.php?getinstitutions");
    final response = await get(jsonEndpoint);

    if (response.statusCode == 200) {
      List spacecrafts = json.decode(response.body);
      // gvProjectID = spacecrafts[0]["ID"].toString();
      // print (gvProjectID);
      return spacecrafts
          .map((spacecraft) => IntPrograms.fromJson(spacecraft))
          .toList();
    } else {
      throw Exception('We were not able to successfully download the json data.');
    }
  }
  Future<List<IntPrograms>> downloadJSONMasterDegreeList() async {
    var jsonEndpoint = Uri.parse(gvURL + "getProgramCourses&ID=6");
    // var jsonEndpoint = Uri.parse("http://www.careerpathzm.com/DBHelper/Functions.php?getinstitutions");
    final response = await get(jsonEndpoint);

    if (response.statusCode == 200) {
      List spacecrafts = json.decode(response.body);
      // gvProjectID = spacecrafts[0]["ID"].toString();
      // print (gvProjectID);
      return spacecrafts
          .map((spacecraft) => IntPrograms.fromJson(spacecraft))
          .toList();
    } else {
      throw Exception('We were not able to successfully download the json data.');
    }
  }
  Future<List<IntPrograms>> downloadJSONPhDsList() async {
    var jsonEndpoint = Uri.parse(gvURL + "getProgramCourses&ID=7");
    // var jsonEndpoint = Uri.parse("http://www.careerpathzm.com/DBHelper/Functions.php?getinstitutions");
    final response = await get(jsonEndpoint);

    if (response.statusCode == 200) {
      List spacecrafts = json.decode(response.body);
      // gvProjectID = spacecrafts[0]["ID"].toString();
      // print (gvProjectID);
      return spacecrafts
          .map((spacecraft) => IntPrograms.fromJson(spacecraft))
          .toList();
    } else {
      throw Exception('We were not able to successfully download the json data.');
    }
  }
  //====================STUDENT REGISTRATION==========================================
  Future<Map<String, dynamic>?> StudentRegistration(String lvFullName,String lvPhoneNumber,String lvEmail,String lvGender,String lvLocation,String lvUserName, String lvPassword)async{
    String _url = gvURL;
    var jsonEndpoint = Uri.parse(_url);
    final imageUploadRequest = http.MultipartRequest('POST', jsonEndpoint);
    imageUploadRequest.fields['action'] = "StudentRegistration2";
    imageUploadRequest.fields['fullnames'] = lvFullName;
    imageUploadRequest.fields['phonenumber'] = lvPhoneNumber;
    imageUploadRequest.fields['email'] = lvEmail;
    imageUploadRequest.fields['gender'] = lvGender;
    imageUploadRequest.fields['Location'] = lvLocation;
    imageUploadRequest.fields['username'] = lvUserName;
    imageUploadRequest.fields['password'] = lvPassword;
    try {
      final streamedResponse = await imageUploadRequest.send();
      final response = await http.Response.fromStream(streamedResponse);
      if (response.statusCode != 200) {
        print(response.body);
        return null;
      }
      final Map<String, dynamic> responseData = json.decode(response.body);
      //_resetState();
      return responseData;
    } catch (e) {
      print(e);
      return null;
    }
  }
  //====================INSERT MOBILE USER==========================================
  Future<Map<String, dynamic>?> StudentProfileUpdate( String Fullname, String Phonenumber, String Email,String Gender,String Location, String DOB,
      String Nationality, String IdentificationID,String Guardianname,String Guardianphone,String Address,File NRC,File Grade12Results, String StudentID, String PreviousSchool) async {
    String _url = gvURL;
    var jsonEndpoint = Uri.parse(_url);
    // Intilize the multipart request
    final mimeTypeData = lookupMimeType(NRC.path, headerBytes: [0xFF, 0xD8])?.split('/');
    final mimeTypeDataResults = lookupMimeType(Grade12Results.path, headerBytes: [0xFF, 0xD8])?.split('/');

    // Intilize the multipart request
    final imageUploadRequest = http.MultipartRequest('POST', jsonEndpoint);
    // Attach the file in the request
    final fileNRC = await http.MultipartFile.fromPath(
        'nrcimage', NRC.path, contentType: MediaType(mimeTypeData![0], mimeTypeData[1]));
    imageUploadRequest.files.add(fileNRC);

    final fileResults = await http.MultipartFile.fromPath(
        'grade12results', Grade12Results.path, contentType: MediaType(mimeTypeData![0], mimeTypeData[1]));
    imageUploadRequest.files.add(fileResults);

    imageUploadRequest.fields['action'] = "studentupdateRecord";
    imageUploadRequest.fields['fullnames'] = Fullname;
    imageUploadRequest.fields['phonenumber'] = Phonenumber;
    imageUploadRequest.fields['email'] = Email;
    imageUploadRequest.fields['gender'] = Gender;
    imageUploadRequest.fields['Location'] = Location;
    imageUploadRequest.fields['dob'] = DOB;
    imageUploadRequest.fields['nationality'] = Nationality;
    imageUploadRequest.fields['identificationID'] = IdentificationID;
    imageUploadRequest.fields['guardianName'] = Guardianname;
    imageUploadRequest.fields['guardianPhoneNo'] = Guardianphone;
    imageUploadRequest.fields['permanentAddress'] = Address;
    imageUploadRequest.fields['studentID'] = StudentID;
    imageUploadRequest.fields['previousSchool'] = PreviousSchool;
    // imageUploadRequest.fields['form_active'] = "0";
    // try{
    //   deviceId = await _mobileDeviceIdentifierPlugin.getDeviceId() ??
    //       'Unknown platform version';
    // }on PlatformException{
    //   deviceId = 'Failed to get platform version.';
    // }
    // _deviceId = deviceId;
    // String encodedDeviceID = md5.convert(utf8.encode(_deviceId)).toString();
    // print("deviceID in Md5: "+encodedDeviceID);
    // imageUploadRequest.fields['MobileDeviceID'] = encodedDeviceID;
    try {
      final streamedResponse = await imageUploadRequest.send();
      final response = await http.Response.fromStream(streamedResponse);
      if (response.statusCode != 200) {
        return null;
      }
      final Map<String, dynamic> responseData = json.decode(response.body);
      //_resetState();
      return responseData;
    } catch (e) {
      print(e);
      return null;
    }
  }

  //====================APPLYING FOR A COURSE==========================================
  Future<Map<String, dynamic>?> courseApplication(String lvStudentID,String lvInstitutionID,String lvCourseID)async{
    String _url = gvURL;
    var jsonEndpoint = Uri.parse(_url);
    final imageUploadRequest = http.MultipartRequest('POST', jsonEndpoint);
    imageUploadRequest.fields['action'] = "studentapply";
    imageUploadRequest.fields['StudentID'] = lvStudentID;
    imageUploadRequest.fields['institutionID'] = lvInstitutionID;
    imageUploadRequest.fields['couserID'] = lvCourseID;
    try {
      final streamedResponse = await imageUploadRequest.send();
      final response = await http.Response.fromStream(streamedResponse);
      if (response.statusCode != 200) {
        print(response.body);
        return null;
      }
      final Map<String, dynamic> responseData = json.decode(response.body);
      //_resetState();
      return responseData;
    } catch (e) {
      print(e);
      return null;
    }
  }

}