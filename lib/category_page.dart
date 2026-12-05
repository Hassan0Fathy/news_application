import 'package:flutter/material.dart';
import 'package:news_application/home_page.dart';
import 'package:news_application/news_details.dart';
import 'package:news_application/providers/news_provider.dart';
import 'package:provider/provider.dart';

class CategoryPage extends StatelessWidget {
  const CategoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(title: Text('News Categories'), centerTitle: true),
        body: Column(
          children: [
            Row(
              children: [
                InkWell(
                  child: Card(child: Text('Sports')),
                  onTap: () {
                    context.read<NewsProvider>().model = null;

                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>
                            HomePage(category: 'Sports'.toLowerCase()),
                      ),
                    );
                  },
                ),
                SizedBox(width: 10),
                InkWell(
                  child: Card(child: Text('Politics')),
                  onTap: () {
                    context.read<NewsProvider>().model = null;

                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => HomePage(category: 'Politics'),
                      ),
                    );
                  },
                ),
              ],
            ),
            SizedBox(height: 20),
            Row(
              children: [
                InkWell(
                  child: Card(child: Text('Science')),
                  onTap: () {
                    context.read<NewsProvider>().model = null;

                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => HomePage(category: 'Science'),
                      ),
                    );
                  },
                ),
                InkWell(
                  child: Card(child: Text('Business')),
                  onTap: () {
                    context.read<NewsProvider>().model = null;

                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => HomePage(category: 'Business'),
                      ),
                    );
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
