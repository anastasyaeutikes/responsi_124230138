import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import '../providers/news_provider.dart';
import '../models/news_item.dart';
import 'detail_screen.dart';

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _selectedCategory = 'articles'; // Default

  @override
  void initState() {
    super.initState();
    // Fetch data awal
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<NewsProvider>(
        context,
        listen: false,
      ).fetchNews(_selectedCategory);
      Provider.of<NewsProvider>(context, listen: false).loadFavorites();
    });
  }

  void _onCategoryChanged(String category) {
    setState(() {
      _selectedCategory = category;
    });
    Provider.of<NewsProvider>(context, listen: false).fetchNews(category);
  }

  @override
  Widget build(BuildContext context) {
    final username = Provider.of<AuthProvider>(context).username;
    final newsProvider = Provider.of<NewsProvider>(context);

    return Scaffold(
      appBar: AppBar(title: Text('Welcome, $username')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildCategoryButton('Articles', 'articles'),
                _buildCategoryButton('Blogs', 'blogs'),
                _buildCategoryButton('Reports', 'reports'),
              ],
            ),
          ),

          Expanded(
            child: newsProvider.isLoading
                ? Center(child: CircularProgressIndicator())
                : ListView.builder(
                    itemCount: newsProvider.articles.length,
                    itemBuilder: (context, index) {
                      final item = newsProvider.articles[index];
                      return _buildNewsCard(context, item, newsProvider);
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryButton(String label, String value) {
    final isSelected = _selectedCategory == value;
    return ElevatedButton(
      onPressed: () => _onCategoryChanged(value),
      style: ElevatedButton.styleFrom(
        backgroundColor: isSelected ? Colors.blue : Colors.grey[300],
        foregroundColor: isSelected ? Colors.white : Colors.black,
      ),
      child: Text(label),
    );
  }

  Widget _buildNewsCard(
    BuildContext context,
    NewsItem item,
    NewsProvider provider,
  ) {
    final isFav = provider.isFavorite(item.id);

    return Card(
      margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: ListTile(
        leading: Image.network(
          item.imageUrl,
          width: 80,
          fit: BoxFit.cover,
          errorBuilder: (ctx, _, __) => Icon(Icons.broken_image),
        ),
        title: Text(item.title, maxLines: 2, overflow: TextOverflow.ellipsis),
        subtitle: Text(item.publishedAt.substring(0, 10)),
        trailing: IconButton(
          icon: Icon(
            isFav ? Icons.favorite : Icons.favorite_border,
            color: Colors.red,
          ),
          onPressed: () {
            provider.toggleFavorite(item);
          },
        ),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => DetailScreen(item: item)),
          );
        },
      ),
    );
  }
}
