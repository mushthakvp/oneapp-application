import 'package:flutter/material.dart';

import 'optimized_image_widget.dart';

class OptimizedProductList extends StatelessWidget {
  final List<dynamic> products;
  final int crossAxisCount;
  final double childAspectRatio;
  final Function(dynamic product, int index)? onItemTap;
  final bool shrinkWrap;
  final ScrollPhysics? physics;

  const OptimizedProductList({
    super.key,
    required this.products,
    this.crossAxisCount = 2,
    this.childAspectRatio = 0.6,
    this.onItemTap,
    this.shrinkWrap = true,
    this.physics,
  });

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount,
        mainAxisSpacing: 16,
        crossAxisSpacing: 16,
        childAspectRatio: childAspectRatio,
      ),
      physics: physics ?? const NeverScrollableScrollPhysics(),
      shrinkWrap: shrinkWrap,
      padding: EdgeInsets.zero,
      itemCount: products.length,
      itemBuilder: (context, index) {
        final product = products[index];
        return OptimizedProductCard(
          imageUrl: product.images?.isNotEmpty == true
              ? product.images![0]
              : 'https://via.placeholder.com/200',
          title: product.name ?? '',
          description: product.description ?? '',
          price: product.price?.toString() ?? '0',
          offerPrice: product.offerPrice?.toString() ?? '0',
          onTap: () => onItemTap?.call(product, index),
        );
      },
    );
  }
}

// Optimized category grid
class OptimizedCategoryGrid extends StatelessWidget {
  final List<dynamic> categories;
  final Function(dynamic category, int index)? onItemTap;

  const OptimizedCategoryGrid({
    super.key,
    required this.categories,
    this.onItemTap,
  });

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 5,
        mainAxisSpacing: 16,
        crossAxisSpacing: 16,
        childAspectRatio: 0.8,
      ),
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      padding: EdgeInsets.zero,
      itemCount: categories.length,
      itemBuilder: (context, index) {
        final category = categories[index];
        return GestureDetector(
          onTap: () => onItemTap?.call(category, index),
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Expanded(
                  child: OptimizedImageWidget(
                    imageUrl:
                        category.image ?? 'https://via.placeholder.com/100',
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(12),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    category.name ?? '',
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 12,
                    ),
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

// Optimized brand grid
class OptimizedBrandGrid extends StatelessWidget {
  final List<dynamic> brands;
  final Function(dynamic brand, int index)? onItemTap;

  const OptimizedBrandGrid({super.key, required this.brands, this.onItemTap});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 4,
        mainAxisSpacing: 16,
        crossAxisSpacing: 16,
        childAspectRatio: 0.6,
      ),
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      padding: EdgeInsets.zero,
      itemCount: brands.length,
      itemBuilder: (context, index) {
        final brand = brands[index];
        return GestureDetector(
          onTap: () => onItemTap?.call(brand, index),
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Expanded(
                  child: OptimizedImageWidget(
                    imageUrl: brand.image ?? 'https://via.placeholder.com/100',
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(12),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    brand.name ?? '',
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 12,
                    ),
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
