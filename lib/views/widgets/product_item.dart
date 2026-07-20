import 'package:flutter/material.dart';

import '../../models/product_item_model.dart';
import 'package:cached_network_image/cached_network_image.dart';

import '../../utilies/app_colors.dart';


class ProductItem extends StatelessWidget {
  final ProductItemModel productItem;

  const ProductItem({super.key, required this.productItem});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Stack(
          children: [
            Container(
              height: 100,
              width: 200,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16.0),
                color: AppColors.grey2,
              ),
              child: Padding(

                padding: const EdgeInsets.all(8.0),
                child: CachedNetworkImage(
                  imageUrl: productItem.imgUrl,
                  placeholder: (context, url) => CircularProgressIndicator(),
                  errorWidget: (context, url, error) => Icon(Icons.error,color: Colors.red),
                ),
              ),
            ),
            Positioned(
              top: 6.0,

              right: 6.0,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white.withOpacity(0.54),
                ),
                child: IconButton(
                  onPressed: () {},
                  icon: Icon(Icons.favorite_border, color: Colors.red),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8.0),
        Text(
          productItem.name,
          style: Theme.of(
            context,
          ).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600),
        ),
        Text(
          productItem.category,
          style: Theme.of(
            context,
          ).textTheme.labelSmall?.copyWith(color: Colors.grey[600]),
        ),
        Text(
          "\$${productItem.price}",
          style: Theme.of(context).textTheme.titleSmall?.copyWith(
            color: Theme.of(context).primaryColor,
          ),
        ),
      ],
    );
  }
}
