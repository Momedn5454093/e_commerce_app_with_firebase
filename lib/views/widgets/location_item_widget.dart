import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../../models/location_item_model.dart';
import '../../utilies/app_colors.dart';

class LocationItemWidget extends StatelessWidget {
  final LocationItemModel location;
  final VoidCallback onTap;
  final Color borderColor;

  const LocationItemWidget({
    super.key,
    required this.location,
    required this.onTap,
     this.borderColor = AppColors.grey,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: DecoratedBox(
        decoration: BoxDecoration(
          border: Border.all(color: borderColor),
          borderRadius: BorderRadius.circular(16.0),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    location.city,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  Text(
                    "${location.city} ${location.country}",
                    style: Theme.of(
                      context,
                    ).textTheme.titleSmall!.copyWith(color: AppColors.grey),
                  ),
                ],
              ),
              Stack(
                alignment: Alignment.center,
                children: [
                  CircleAvatar(radius: 50, backgroundColor: borderColor),
                  CircleAvatar(
                    radius: 45,
                    backgroundImage: CachedNetworkImageProvider(
                      location.imgUrl!,
                    ),
                  ),
                ],
              ),
              // CachedNetworkImage(
              //   imageUrl: dummyLocation.imgUrl!,
              //   width: 100,
              //   height: 100,
              //   fit: BoxFit.cover,
              // ),
            ],
          ),
        ),
      ),
    );
    ;
  }
}
