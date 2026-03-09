import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../data/api_service.dart';
import '../provider/detail_provider.dart';
import '../provider/restaurant_provider.dart';

class DetailPage extends StatelessWidget {
  final String id;

  const DetailPage({super.key, required this.id});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => DetailProvider(apiService: ApiService(), id: id),
      child: Scaffold(
        appBar: AppBar(title: const Text('Detail Restaurant')),
        body: Consumer<DetailProvider>(
          builder: (context, state, _) {
            if (state.state == ResultState.loading) {
              return const Center(child: CircularProgressIndicator());
            } else if (state.state == ResultState.hasData) {
              final resto = state.result.restaurant;

              return SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Hero(
                      tag: resto.id,
                      child: Image.network(
                        'https://restaurant-api.dicoding.dev/images/medium/${resto.pictureId}',
                        width: double.infinity,
                        height: 220,
                        fit: BoxFit.cover,
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            resto.name,
                            style: Theme.of(context).textTheme.titleLarge,
                          ),

                          const SizedBox(height: 8),

                          Text('⭐ ${resto.rating}'),

                          const SizedBox(height: 8),

                          Text('${resto.city} • ${resto.address}'),

                          const SizedBox(height: 12),

                          const Text(
                            'Categories',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(height: 4),
                          ...resto.categories.map((e) => Text('- ${e.name}')),

                          const SizedBox(height: 16),

                          Text(resto.description),

                          const SizedBox(height: 16),

                          const Text(
                            'Foods',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          ...resto.menus.foods.map(
                            (e) => ListTile(title: Text(e.name)),
                          ),

                          const SizedBox(height: 8),

                          const Text(
                            'Drinks',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          ...resto.menus.drinks.map(
                            (e) => ListTile(title: Text(e.name)),
                          ),

                          const SizedBox(height: 16),

                          const Text(
                            'Customer Reviews',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          ...resto.customerReviews.map(
                            (e) => ListTile(
                              title: Text(e.name),
                              subtitle: Text(e.review),
                              trailing: Text(e.date),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            } else {
              return Center(child: Text(state.message));
            }
          },
        ),
      ),
    );
  }
}
