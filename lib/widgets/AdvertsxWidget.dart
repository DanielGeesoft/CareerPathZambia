import 'dart:convert'; // For JSON decoding
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:carousel_slider/carousel_slider.dart';
//
// void main() => runApp(MyApp());
//
// class MyApp extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       home: CarouselDemo(),
//     );
//   }
// }

class AdvertsCarousel extends StatefulWidget {
  @override
  _AdvertsCarouselState createState() => _AdvertsCarouselState();
}

class _AdvertsCarouselState extends State<AdvertsCarousel> {
  List<String> imageUrls = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchData();
  }

  // Function to fetch data from the API
  Future<void> fetchData() async {
    final url = 'https://careerpathzm.com/DBHelper/Functions.php?getadvertforinstitutions&instID=0'; // Replace with your JSON URL
    try {
      final response = await http.get(Uri.parse(url));
      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);

        setState(() {
          // Assuming the JSON contains a list of image URLs
          imageUrls = data.map((item) => item['Imagepath'].toString()).toList();
          isLoading = false;
        });
      } else {
        throw Exception('Failed to load images');
      }
    } catch (e) {
      print(e);
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 180,
      width: double.infinity,
      child: Column(
        children: <Widget>[
          Expanded(
              child: isLoading
                  ? Center(child: CircularProgressIndicator())
                  : CarouselSlider(
                options: CarouselOptions(height: 400.0, autoPlay: true),
                items: imageUrls.map((url) {
                  return Builder(
                    builder: (BuildContext context) {
                      return Container(
                        width: MediaQuery.of(context).size.width,
                        margin: EdgeInsets.symmetric(horizontal: 5.0),
                        decoration: BoxDecoration(color: Colors.amber),
                        child: Image.network(url, fit: BoxFit.cover),
                      );
                    },
                  );
                }).toList(),
              ),
            /*
            child: FutureBuilder<List<Adverts>>(
              future: downloadJSON(),
              //we pass a BuildContext and an AsyncSnapshot object which is an
              //Immutable representation of the most recent interaction with
              //an asynchronous computation.
              builder: (context, snapshot) {
                if (snapshot.hasData) {
                  List<Adverts>? adverts = snapshot.data;
                  return AdvertsTiles(adverts!);
                } else if (snapshot.hasError) {
                  return Text('${snapshot.error}');
                }
                //return  a circular progress indicator.
                return const CircularProgressIndicator();
              },
            ),
            */
          )
        ],
      ),
    );
    // return Scaffold(
    //   appBar: AppBar(
    //     title: Text('Carousel from JSON'),
    //   ),
    //   body: isLoading
    //       ? Center(child: CircularProgressIndicator())
    //       : CarouselSlider(
    //     options: CarouselOptions(height: 400.0, autoPlay: true),
    //     items: imageUrls.map((url) {
    //       return Builder(
    //         builder: (BuildContext context) {
    //           return Container(
    //             width: MediaQuery.of(context).size.width,
    //             margin: EdgeInsets.symmetric(horizontal: 5.0),
    //             decoration: BoxDecoration(color: Colors.amber),
    //             child: Image.network(url, fit: BoxFit.cover),
    //           );
    //         },
    //       );
    //     }).toList(),
    //   ),
    // );
  }
}
