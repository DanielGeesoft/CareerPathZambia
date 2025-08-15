class OtpVerify{
  String ID;
  String ReceiverPhoneNo;
  String OTPCode;
  String Date;


  OtpVerify(this.ID,this.ReceiverPhoneNo,this.OTPCode,this.Date);
  factory OtpVerify.fromJson(Map<String, dynamic> json) {
    return OtpVerify(
      json['ID'],
      json['ReceiverPhoneNo'],
      json['OTPCode'],
      json['Date'],

    );
  }
  Map<String, dynamic> toJson() =>{
    "ID": ID,
    "ReceiverPhoneNo": ReceiverPhoneNo,
    "OTPCode": OTPCode,
    "Date": Date,
  };

}