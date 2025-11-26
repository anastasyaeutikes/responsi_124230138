import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models/news_item.dart';

class DetailScreen extends StatelessWidget {
  final NewsItem item;

  const DetailScreen({Key? key, required this.item}) : super(key: key);

  Future<void> _launchUrl() async {
    final Uri url = Uri.parse(item.url);
    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      throw Exception('Could not launch $url');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Detail Page")), 
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.network(
              item.imageUrl, 
              width: double.infinity, 
              height: 250, 
              fit: BoxFit.cover,
               errorBuilder: (ctx, _, __) => Container(height: 250, color: Colors.grey),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(item.title, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)), 
                  SizedBox(height: 8),
                  Text(item.publishedAt, style: TextStyle(color: Colors.grey)), 
                  SizedBox(height: 16),
                  Text(item.summary, style: TextStyle(fontSize: 16)), 
                  SizedBox(height: 20),
                  Text("News Site: ${item.newsSite}", style: TextStyle(fontStyle: FontStyle.italic)),
                ],
              ),
            ),
          ],
        ),
      ),
    
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _launchUrl,
        label: Text("Read more..."),
        icon: Icon(Icons.open_in_browser),
      ),
    );
  }
}