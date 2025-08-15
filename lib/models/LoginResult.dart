

// ignore_for_file: file_names, non_constant_identifier_names

class LoginResult{

  String ID;
  String Fullname;
  String Email;
  String PhoneNo;
  String Gender;
  String locactionID;
  String Username;
  String Password;
  String CreationDate;
  LoginResult(this.ID,this.Fullname,this.Email,this.PhoneNo,this.Gender,this.locactionID,this.Username,this.Password,this.CreationDate);
  factory LoginResult.fromJson(Map<String, dynamic> json) {
    return LoginResult(
      json['ID'],
      json['Fullname'],
      json['Email'],
      json['PhoneNo'],
      json['Gender'],
      json['locactionID'],
      json['Username'],
      json['Password'],
      json['CreationDate']
    );
  }
  Map<String, dynamic> toJson() =>{
    "ID": ID,
    "Fullname": Fullname,
    "Email": Email,
    "PhoneNo": PhoneNo,
    "Gender": Gender,
    "locactionID": locactionID,
    "Username": Username,
    "Password":Password,
    "CreationDate":CreationDate,
  };

}