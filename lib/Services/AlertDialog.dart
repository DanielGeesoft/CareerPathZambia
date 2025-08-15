// ignore_for_file: file_names
// import 'package:chillax/common/theme_helper.dart';
import 'package:flutter/material.dart';
Future<void> showAlertDialog(BuildContext context, String lvTitle, String lvText) {
  return showDialog<void>(
    context: context,
    builder: (BuildContext context) {
      return AlertDialog(
        title: Text(lvTitle),
        content:  Container(
          height: 130,
          child: Column(
            children: <Widget>[
              Text(lvText),
            ],
          ),
        ),
        actions: <Widget>[
          Container(
            // decoration: ThemeHelper().buttonBoxDecoration(context),
            child: TextButton(
              // style: ThemeHelper().buttonStyle(),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(40, 10, 40, 10),
                child: Text(
                  "OK".toUpperCase(),
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: Colors.green,
                  ),
                ),
              ),
              onPressed: () {Navigator.of(context).pop();},
            ),
          ),
          // ElevatedButton(
          //   child: Text('OK'),
          //   onPressed: () {
          //     Navigator.of(context).pop();
          //   },
          // ),
        ],
      );
    },
  );
}