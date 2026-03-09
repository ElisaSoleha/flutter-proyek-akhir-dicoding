import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../data/api_service.dart';
import '../provider/search_provider.dart';
import '../provider/restaurant_provider.dart';
import 'detail_page.dart';

class SearchPage extends StatelessWidget {
  const SearchPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => SearchProvider(apiService: ApiService()),
      child: Scaffold(
        appBar: AppBar(title: const Text('Search Restaurant')),
        body: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(12),
              child: Consumer<SearchProvider>(
                builder: (context, provider, _) {
                  return TextField(
                    decoration: const InputDecoration(
                      hintText: 'Cari restoran...',
                      border: OutlineInputBorder(),
                    ),
                    onSubmitted: (value) {
                      provider.search(value);
                    },
                  );
                },
              ),
            ),
            Expanded(
              child: Consumer<SearchProvider>(
                builder: (context, provider, _) {
                  if (provider.state == ResultState.loading) {
                    return const Center(child: CircularProgressIndicator());
                  } else if (provider.state == ResultState.hasData) {
                    return ListView.builder(
                      itemCount: provider.result.restaurants.length,
                      itemBuilder: (context, index) {
                        final resto = provider.result.restaurants[index];
                        return ListTile(
                          title: Text(resto.name),
                          subtitle: Text(resto.city),
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => DetailPage(id: resto.id),
                              ),
                            );
                          },
                        );
                      },
                    );
                  } else {
                    return Center(child: Text(provider.message));
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
