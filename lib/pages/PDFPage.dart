
import 'package:careerpathtemplate/Services/NetworkHelper.dart';
import 'package:careerpathtemplate/models/Courses.dart';
import 'package:careerpathtemplate/widgets/PDFViewWidget.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';


class PDFPage extends StatefulWidget {
  String InstID;
  String InstName;
  PDFPage(this.InstID, this.InstName,{Key? key}) : super(key: key);

  @override
  _PDFPageState createState() => _PDFPageState();
}
class _PDFPageState extends State<PDFPage> {

  List<Courses> _users = <Courses>[];
  List<Courses> _usersDisplay = <Courses>[];

  bool _isLoading = true;

  NetworkService get service => GetIt.instance<NetworkService>();

  @override
  void initState() {
    super.initState();
    service.downloadJSONInstitutionPDF(widget.InstID).then((value) {
      setState(() {
        _isLoading = false;
        _users.addAll(value as Iterable<Courses>);
        _usersDisplay = _users;
        print(_usersDisplay.length);
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFFFAFAFA),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(
            Icons.cancel,
            color: Color(0xFF3a3737),
          ),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text(
          "Brouchure",textAlign: TextAlign.center,
          style: TextStyle(
              color: Color(0xFF3a3737),
              fontSize: 16,
              fontWeight: FontWeight.w500),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: <Widget>[
            const Divider(color: Colors.grey, height: 1,),
            const SizedBox(height: 5,),
          SizedBox(
              height: 550,
             // width: 100,
              child: PDFViewWidget(widget.InstID),
          ),

          ],
        ),
      ),
      //bottomNavigationBar: BottomNavBarWidget(),
    );
  }
}