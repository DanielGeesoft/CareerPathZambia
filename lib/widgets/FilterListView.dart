import 'package:flutter/material.dart';

class FilterListView extends StatefulWidget {
  @override
  _FilterListViewState createState() => _FilterListViewState();
}

class _FilterListViewState extends State<FilterListView> {
  TextEditingController searchController = TextEditingController();
  List<String> allItems = [
    'Apple',
    'Banana',
    'Cherry',
    'Date',
    'Elderberry',
    'Fig',
    'Grape',
    'Honeydew',
  ];
  List<String> filteredItems = [];

  @override
  void initState() {
    super.initState();
    filteredItems.addAll(allItems);
  }

  void filterSearch(String query) {
    List<String> dummyList = [];
    if (query.isNotEmpty) {
      allItems.forEach((item) {
        if (item.toLowerCase().contains(query.toLowerCase())) {
          dummyList.add(item);
        }
      });
      setState(() {
        filteredItems.clear();
        filteredItems.addAll(dummyList);
      });
    } else {
      setState(() {
        filteredItems.clear();
        filteredItems.addAll(allItems);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('ListView Filter'),
      ),
      body: Column(
        children: <Widget>[
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              controller: searchController,
              onChanged: (value) {
                filterSearch(value);
              },
              decoration: InputDecoration(
                labelText: "Search",
                hintText: "Search item",
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(25.0)),
                ),
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: filteredItems.length,
              itemBuilder: (context, index) {
                return ListTile(
                  title: Text(filteredItems[index]),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}