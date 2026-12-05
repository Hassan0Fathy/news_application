import 'package:flutter/material.dart';
import 'package:news_application/news_details.dart';
import 'package:news_application/providers/news_provider.dart';
import 'package:provider/provider.dart';
////kgrrjal;d
class HomePage extends StatelessWidget {
  String category;
  HomePage({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(title: Text('HomePage'), centerTitle: true),
        body: Consumer<NewsProvider>(
          builder: (context, value, child) {
            final newss = value.model?.articles;
            if (newss == null || newss.isEmpty) {
              value.getAll(category);
              return Center(child: CircularProgressIndicator());
            }
            return ListView.builder(
              itemCount: newss.length,
              itemBuilder: (context, index) {
                return InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => NewsDetails(article: newss[index]),
                      ),
                    );
                  },
                  child: SizedBox(
                    width: double.infinity,
                    child: Column(
                      children: [
                        Image.network(
                          newss[index].urtToImage,
                          fit: BoxFit.cover,
                          width: double.infinity,
                          height: 100,
                          errorBuilder: (context, error, stackTrace) =>
                              Icon(Icons.photo_sharp),
                        ),
                        SizedBox(height: 10),
                        Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                newss[index].title,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontSize: 19,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xff172b3d),
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                newss[index].description,
                                maxLines: 3,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  height: 1.45,
                                  color: Colors.blueGrey.shade700,
                                ),
                              ),
                              const SizedBox(height: 12),
                              const Row(
                                children: [
                                  Icon(
                                    Icons.arrow_forward,
                                    size: 17,
                                    color: Color(0xff123B63),
                                  ),
                                  SizedBox(width: 6),
                                  Text(
                                    "Read story",
                                    style: TextStyle(
                                      color: Color(0xff123B63),
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
