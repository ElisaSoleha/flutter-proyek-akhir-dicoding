import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../provider/restaurant_provider.dart';
import '../provider/theme_provider.dart';
import 'detail_page.dart';
import 'search_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<RestaurantProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Restaurant App'),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const SearchPage()),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.dark_mode),
            onPressed: () {
              context.read<ThemeProvider>().toggleTheme();
            },
          ),
        ],
      ),
      body: Builder(
        builder: (_) {
          if (provider.state == ResultState.loading) {
            return const Center(child: CircularProgressIndicator());
          } else if (provider.state == ResultState.hasData) {
            return ListView.builder(
              itemCount: provider.result.restaurants.length,
              itemBuilder: (context, index) {
                final restaurant = provider.result.restaurants[index];
                return Card(
                  child: ListTile(
                    leading: Hero(
                      tag: restaurant.id,
                      child: Image.network(
                        'https://restaurant-api.dicoding.dev/images/small/${restaurant.pictureId}',
                        width: 60,
                        fit: BoxFit.cover,
                      ),
                    ),
                    title: Text(restaurant.name),
                    subtitle: Text(
                      '${restaurant.city} • ⭐ ${restaurant.rating}',
                    ),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => DetailPage(id: restaurant.id),
                        ),
                      );
                    },
                  ),
                );
              },
            );
          } else if (provider.state == ResultState.noData) {
            return Center(child: Text(provider.message));
          } else {
            return Center(child: Text(provider.message));
          }
        },
      ),
    );
  }
}
