import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/product_controller.dart';
import '../../controllers/cart_controller.dart';
import '../../core/routes/app_routes.dart';
import '../widgets/custom_button.dart';
import '../widgets/product_card.dart';

class ProductDetailView extends StatelessWidget {
  const ProductDetailView({super.key});

  @override
  Widget build(BuildContext context) {
    final pc = Get.find<ProductController>();
    final cc = Get.find<CartController>();
    final product = pc.selectedProduct.value;

    if (product == null) {
      return const Scaffold(body: Center(child: Text('No product selected')));
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(product.name),
        actions: [
          Obx(() => IconButton(
                icon: Icon(
                  pc.favoriteProductIds.contains(product.id)
                      ? Icons.favorite
                      : Icons.favorite_border,
                  color: Colors.red,
                ),
                onPressed: () => pc.toggleFavorite(product.id),
              ))
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Big Image
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.network(
                product.imageUrl,
                height: 250,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 16),

            // Name and Rating
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                    child: Text(product.name,
                        style: const TextStyle(
                            fontSize: 22, fontWeight: FontWeight.bold))),
                Row(
                  children: [
                    const Icon(Icons.star, color: Colors.amber),
                    const SizedBox(width: 4),
                    Text(product.rating.toString(),
                        style: const TextStyle(
                            fontSize: 16, fontWeight: FontWeight.bold)),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 8),

            // Price & Stock
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '\$' + product.price.toStringAsFixed(2),
                  style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF6366F1)),
                ),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color:
                        product.stock > 0 ? Colors.green[50] : Colors.red[50],
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    product.stock > 0
                        ? 'In Stock (' + product.stock.toString() + ')'
                        : 'Out of Stock',
                    style: TextStyle(
                        color: product.stock > 0 ? Colors.green : Colors.red,
                        fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
            const Divider(height: 32),

            // Description
            const Text('Description',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text(product.description,
                style: TextStyle(color: Colors.grey[600], height: 1.5)),

            const SizedBox(height: 24),

            // Quantity selector
            Row(
              children: [
                const Text('Quantity',
                    style:
                        TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                const Spacer(),
                Container(
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey[300]!),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.remove),
                        onPressed: () {
                          if (pc.selectedProductQuantity.value > 1) {
                            pc.selectedProductQuantity.value--;
                          }
                        },
                      ),
                      Obx(() => Text(
                            pc.selectedProductQuantity.value.toString(),
                            style: const TextStyle(
                                fontSize: 16, fontWeight: FontWeight.bold),
                          )),
                      IconButton(
                        icon: const Icon(Icons.add),
                        onPressed: () => pc.selectedProductQuantity.value++,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 32),

            // Buttons Add to Cart / Buy Now
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12)),
                      minimumSize: const Size(0, 50),
                    ),
                    onPressed: () {
                      cc.addToCart(product,
                          quantity: pc.selectedProductQuantity.value);
                    },
                    child: const Text('Add To Cart',
                        style: TextStyle(
                            fontSize: 16, fontWeight: FontWeight.bold)),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: CustomButton(
                    text: 'Buy Now',
                    onPressed: () {
                      cc.addToCart(product,
                          quantity: pc.selectedProductQuantity.value);
                      Get.toNamed(AppRoutes.CHECKOUT);
                    },
                  ),
                ),
              ],
            ),

            const SizedBox(height: 32),

            // Similar Products
            const Text('Similar Products',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            SizedBox(
              height: 230,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: pc.getSimilarProducts(product).length,
                separatorBuilder: (_, __) => const SizedBox(width: 12),
                itemBuilder: (context, index) {
                  return SizedBox(
                    width: 150,
                    child: ProductCard(
                        product: pc.getSimilarProducts(product)[index]),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
