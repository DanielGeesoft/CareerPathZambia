import 'package:careerpathtemplate/Services/NetworkHelper.dart';
import 'package:careerpathtemplate/models/Courses.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:internet_file/internet_file.dart';
import 'package:pdfx/pdfx.dart';

class PDFViewWidget extends StatefulWidget {
  // String instName;
  String InstID;
  // String CourseFile;
  PDFViewWidget(this.InstID,{Key? key}) : super(key: key);
  //const PDFViewWidget({super.key});

  @override
  State<PDFViewWidget> createState() => _PDFViewWidgetState();
}


class _PDFViewWidgetState extends State<PDFViewWidget> {

  List<Courses> _users = <Courses>[];
  List<Courses> _usersDisplay = <Courses>[];

  bool _isLoading = true;

  NetworkService get service => GetIt.instance<NetworkService>();

  // @override
  // void initState() {
  //   super.initState();
  //   service.downloadJSONInstitutionPDF(widget.InstID).then((value) {
  //     setState(() {
  //       _isLoading = false;
  //       _users.addAll(value as Iterable<Courses>);
  //       _usersDisplay = _users;
  //       print(_usersDisplay.length);
  //     });
  //   });
  // }

  static const int _initialPage = 1;
  late PdfController _pdfController;

  @override
  void initState() {
    super.initState();
    _pdfController = PdfController(
      document: PdfDocument.openData(
          // InternetFile.get(widget.CourseFile)),
          InternetFile.get('https://careerpathzm.com/pdf/FEE%20STRUCTURE%20SUMMARY%20(487631171).pdf')),
      initialPage: _initialPage,
    );
  }

  @override
  void dispose() {
    _pdfController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFFFAFAFA),
        //title: const Text('Flutter PDF Example'),
        actions: <Widget>[
          IconButton(
            icon: const Icon(Icons.navigate_before),
            color: const Color(0xFF3a3737),
            onPressed: () {
              _pdfController.previousPage(
                curve: Curves.ease,
                duration: const Duration(milliseconds: 100),
              );
            },
          ),
          PdfPageNumber(
            controller: _pdfController,
            builder: (_, loadingState, page, pagesCount) => Container(
              alignment: Alignment.center,
              child: Text(
                '$page/${pagesCount ?? 0}',
                style: const TextStyle(fontSize: 22,color: Color(0xFF3a3737)),
              ),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.navigate_next),
            color: const Color(0xFF3a3737),
            onPressed: () {
              _pdfController.nextPage(
                curve: Curves.ease,
                duration: const Duration(milliseconds: 100),
              );
            },
          ),
        ],
      ),
      body: PdfView(
        builders: PdfViewBuilders<DefaultBuilderOptions>(
          options: const DefaultBuilderOptions(),
          documentLoaderBuilder: (_) =>
          const Center(child: CircularProgressIndicator()),
          pageLoaderBuilder: (_) =>
          const Center(child: CircularProgressIndicator()),
        ),
        controller: _pdfController,
      ),
    );
  }
}