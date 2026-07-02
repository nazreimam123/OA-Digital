import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/product_controller.dart';
import '../widgets/product_card.dart';
import '../widgets/empty_state_widget.dart';

class SearchView extends StatefulWidget {
  const SearchView({super.key});

  @override
  State<SearchView> createState() => _SearchViewState();
}

class _SearchViewState extends State<SearchView> {
  final searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final pc = Get.find<ProductController>();

    return Scaffold(
      appBar: AppBar(title: const Text('Search Products')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              controller: searchController,
              onChanged: (val) => pc.searchProducts(val),
              decoration: InputDecoration(
                hintText: 'Type product name...',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.clear),
                  onPressed: () {
                    searchController.clear();
                    pc.searchProducts('');
                  },
                ),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
          ),
          Expanded(
            child: Obx(() {
              if (pc.searchQuery.value.isEmpty) {
                return const EmptyStateWidget(
                  title: 'Search Anything',
                  description: 'Search for headphones, shoes, beauty serums and more!',
                  icon: Icons.search_outlined,
                );
              }

              if (pc.searchedProducts.isEmpty) {
                return const EmptyStateWidget(
                  title: 'No Products Found',
                  description: "We couldn't find any product matching your query. Try something else.",
                  icon: Icons.sentiment_dissatisfied,
                );
              }

              return GridView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: pc.searchedProducts.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.75,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                ),
                itemBuilder: (context, index) {
                  return ProductCard(product: pc.searchedProducts[index]);
                },
              );
            }),
          )
        ],
      ),
    );
  }
}
