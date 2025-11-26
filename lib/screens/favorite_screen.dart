import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/news_provider.dart';
import 'detail_screen.dart';

class FavoriteScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final newsProvider = Provider.of<NewsProvider>(context);
    final favorites = newsProvider.favorites;

    return Scaffold(
      appBar: AppBar(title: Text("Favorite Page")), 
      body: favorites.isEmpty
          ? Center(child: Text("Belum ada favorite"))
          : ListView.builder(
              itemCount: favorites.length,
              itemBuilder: (context, index) {
                final item = favorites[index];
                
                return Dismissible(
                  key: Key(item.id.toString()),
                  direction: DismissDirection.endToStart,
                  background: Container(
                    color: Colors.red,
                    alignment: Alignment.centerRight,
                    padding: EdgeInsets.symmetric(horizontal: 20),
                    child: Icon(Icons.delete, color: Colors.white),
                  ),
                  onDismissed: (direction) {
                
                    newsProvider.removeFavorite(item.id);
                    
                  
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('${item.title} dihapus dari favorite')),
                    );
                  },
                  child: Card(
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
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => DetailScreen(item: item),
                          ),
                        );
                      },
                    ),
                  ),
                );
              },
            ),
    );
  }
}