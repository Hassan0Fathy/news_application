import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class SearchPage extends StatelessWidget {
  const SearchPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Column(children: [SearchBar(
          leading: Icon(Icons.search),
                hintText: "Search",
                onChanged: (value){


                },

        ), SizedBox(height: 30) , ]),
      ),
    );
  }
}
