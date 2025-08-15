import 'package:careerpathtemplate/animation/ScaleRoute.dart';
import 'package:careerpathtemplate/pages/InstitutionDetailsPage.dart';
import 'package:flutter/material.dart';

class AnnouncementsWidget extends StatefulWidget {
  const AnnouncementsWidget({super.key});

  @override
  _AnnouncementsWidgetState createState() => _AnnouncementsWidgetState();
}

class _AnnouncementsWidgetState extends State<AnnouncementsWidget> {
  @override
Widget build(BuildContext context) {
  return const SizedBox(
    height: 575,
    width: double.infinity,
    child: Column(
      children: <Widget>[
        Announcements(),
        Expanded(
          child: AnnouncementsList(),
        )
      ],
    ),
  );
}
}

class Announcements extends StatelessWidget {
  const Announcements({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(left: 10, right: 10, top: 0, bottom: 10),
      child: const Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: <Widget>[
          Text(
            "Announcments",
            style: TextStyle(
                fontSize: 20,
                color: Color(0xFF3a3a3b),
                fontWeight: FontWeight.w300),
          ),
        ],
      ),
    );
  }
}

class AnnouncementsTiles extends StatelessWidget {
  String name;
  String imageUrl;
  String rating;
  String numberOfRating;
  String price;
  String slug;

  AnnouncementsTiles(
      {Key? key,
        required this.name,
        required this.imageUrl,
        required this.rating,
        required this.numberOfRating,
        required this.price,
        required this.slug})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      // onTap: () {Navigator.push(context, ScaleRoute(page: FoodDetailsPage()));},
      child: Column(
        children: <Widget>[
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              Container(
                alignment: Alignment.bottomCenter,
                padding: const EdgeInsets.only(left: 20, top: 5),
                child: Text(name,textAlign: TextAlign.center,
                    style: const TextStyle(
                        color: Color(0xFF6e6e71),
                        fontSize: 12,
                        fontWeight: FontWeight.bold)),
              ),
            ],
          ),
          Container(
            // height: 80,
            padding: const EdgeInsets.only(left: 10, right: 5, top: 5, bottom: 5),
            decoration: const BoxDecoration(boxShadow: [
              /* BoxShadow(
                color: Color(0xFFfae3e2),
                blurRadius: 15.0,
                offset: Offset(0, 0.75),
              ),*/
            ]),
            child: Card(
              semanticContainer: true,
              clipBehavior: Clip.antiAliasWithSaveLayer,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10.0),
              ),
              elevation: 1,
              margin: const EdgeInsets.all(5),
              child: Image.asset(
                'assets/images/bestfood/' + imageUrl + ".jpeg",
              ),
            ),
          ),
          const Divider(height: 10, color: Colors.grey, thickness: 1, indent : 10, endIndent : 10,),
        ],
      ),
    );
  }
}

class AnnouncementsList extends StatelessWidget {
  const AnnouncementsList({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: <Widget>[
        AnnouncementsTiles(
            name: "Rising East Training Institute Zambia - RETI",
            imageUrl: "reti",
            rating: '4.9',
            numberOfRating: '200',
            price: '15.06',
            slug: "fried_egg"),
        AnnouncementsTiles(
            name: "Limited space harry harry",
            imageUrl: "reti2",
            rating: "4.9",
            numberOfRating: "100",
            price: "17.03",
            slug: ""),
        AnnouncementsTiles(
            name: "Short courses starting this august register with us now",
            imageUrl: "reti3",
            rating: "4.0",
            numberOfRating: "50",
            price: "11.00",
            slug: ""),
        AnnouncementsTiles(
            name: "This course is designed to give a delegate with construction background",
            imageUrl: "reti4",
            rating: "4.00",
            numberOfRating: "100",
            price: "11.10",
            slug: ""),
        AnnouncementsTiles(
            name: "𝐂𝐚𝐭𝐞𝐠𝐨𝐫𝐢𝐞𝐬: Business Courses, Construction Courses, Construction Law",
            imageUrl: "reti5",
            rating: "4.6",
            numberOfRating: "150",
            price: "12.00",
            slug: ""),
        AnnouncementsTiles(
            name: "Enroll with us !",
            imageUrl: "reti6",
            rating: "4.00",
            numberOfRating: "100",
            price: "11.10",
            slug: ""),
        AnnouncementsTiles(
            name: "𝐌𝐚𝐤𝐢𝐧𝐠 𝐲𝐨𝐮 𝐫𝐞𝐚𝐝𝐲 𝐟𝐨𝐫 𝐚𝐧𝐲 𝐞𝐚𝐫𝐭𝐡 𝐦𝐨𝐯𝐢𝐧𝐠 𝐣𝐨𝐛!",
            imageUrl: "reti7",
            rating: "4.2",
            numberOfRating: "70",
            price: "23.0",
            slug: ""),
        AnnouncementsTiles(
            name: "Your participants will be provided a strong skillset",
            imageUrl: "reti8",
            rating: '4.9',
            numberOfRating: '200',
            price: '15.06',
            slug: "fried_egg"),
        AnnouncementsTiles(
            name: "National Day of Prayer and Fasting Marks Unity and Faith in Zambia",
            imageUrl: "veep",
            rating: "4.6",
            numberOfRating: "150",
            price: "12.00",
            slug: ""),
        AnnouncementsTiles(
            name: "This course is designed to give a delegate with construction background",
            imageUrl: "reti8",
            rating: "4.6",
            numberOfRating: "150",
            price: "12.00",
            slug: ""),

      ],
    );
  }
}