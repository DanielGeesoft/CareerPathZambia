

// ignore_for_file: file_names, non_constant_identifier_names

class OtpMessage{

  String message;
  String OTPCode;
  String ReceiverPhoneNo;

  OtpMessage(this.message,this.OTPCode,this.ReceiverPhoneNo);
  factory OtpMessage.fromJson(Map<String, dynamic> json) {
    return OtpMessage(
      json['message'],
      json['OTPCode'],
      json['ReceiverPhoneNo'],

    );
  }
  Map<String, dynamic> toJson() =>{
    "OTPCode": message,
    "OTPCode": OTPCode,
    "ReceiverPhoneNo": ReceiverPhoneNo,
  };

}