import 'package:cached_network_image/cached_network_image.dart';
import 'package:e_commerce_app/views/pages/profile_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';

import '../../utilies/app_colors.dart';
import '../../view_models/cart_cubit/cart_cubit.dart';
import '../../view_models/home_cubit/home_cubit.dart';
import 'favorite_page.dart';
import 'home_page.dart';
import 'cart_page.dart';

class CustomBottomNavBar extends StatefulWidget {
  const CustomBottomNavBar({super.key});

  @override
  State<CustomBottomNavBar> createState() => _CustomBottomNavBarState();
}

class _CustomBottomNavBarState extends State<CustomBottomNavBar> {
  late final PersistentTabController _controller;
  int currentIndex = 0;

  @override
  void initState() {
    super.initState();
    _controller = PersistentTabController(initialIndex: 0);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Padding(
          padding: const EdgeInsets.all(1.0),
          child: CircleAvatar(
            radius: 40,
            backgroundImage: CachedNetworkImageProvider(
              "https://scontent-hbe1-2.xx.fbcdn.net/v/t39.30808-6/619137137_1954613812158470_299292969772478779_n.jpg?_nc_cat=107&ccb=1-7&_nc_sid=6ee11a&_nc_ohc=v8HH6eHMy5YQ7kNvwHYy6Tz&_nc_oc=AdlHlJqvLn36VANtLtv4RdaPKshtBKJVKIwajxPgiC81WttuNUVnFLVWPuo9Z27ZvHE&_nc_zt=23&_nc_ht=scontent-hbe1-2.xx&_nc_gid=bkc8awFyy43aRr9lP3cfyQ&oh=00_AfuP-Hzvq7I5cxjsonpUe-zDbu2PoUw6nijMRis0rgQ2xg&oe=698702A7",
            ),
          ),
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Hi Momen', style: Theme.of(context).textTheme.labelLarge),
            SizedBox(height: 10.0),
            Text(
              'Let\'s go shopping',
              style: Theme.of(
                context,
              ).textTheme.labelSmall?.copyWith(color: Colors.grey[600]),
            ),
          ],
        ),
        actions: [
          if (currentIndex == 0) ...[
            IconButton(icon: Icon(Icons.search), onPressed: () {}),
            IconButton(icon: Icon(Icons.notifications), onPressed: () {}),
          ] else if (currentIndex == 1) ...[
            IconButton(icon: Icon(Icons.shopping_cart), onPressed: () {}),
          ],
        ],
      ),
      body: PersistentTabView(
        onTabChanged: (index) {
          setState(() {
            currentIndex = index;
            debugPrint("Current Index: $currentIndex");
          });
        },
        stateManagement: false,
        controller: _controller,
        tabs: [
          PersistentTabConfig(
            screen: HomePage(),
            item: ItemConfig(
              icon: Icon(Icons.home),
              title: "Home",
              activeColorSecondary: Theme.of(context).primaryColor,
              inactiveBackgroundColor: AppColors.grey2,
            ),
          ),
          PersistentTabConfig(
            screen: CartPage(),
            item: ItemConfig(
              icon: Icon(Icons.shopping_cart),
              title: "Cart",
              activeColorSecondary: Theme.of(context).primaryColor,

              inactiveBackgroundColor: AppColors.grey2,
            ),
          ),
          PersistentTabConfig(
            screen: FavoritePage(),
            item: ItemConfig(
              icon: Icon(Icons.favorite),
              title: "Favorite",
              activeColorSecondary: Theme.of(context).primaryColor,
              inactiveBackgroundColor: AppColors.grey2,
            ),
          ),
          PersistentTabConfig(
            screen: ProfilePage(),
            item: ItemConfig(
              icon: Icon(Icons.person),
              title: "Profile",
              activeColorSecondary: Theme.of(context).primaryColor,
              inactiveBackgroundColor: AppColors.grey2,
            ),
          ),
        ],
        navBarBuilder: (navBarConfig) => Style6BottomNavBar(
          navBarConfig: navBarConfig,
          itemAnimationProperties: ItemAnimation(
            duration: const Duration(milliseconds: 400),
            curve: Curves.easeInOut,
          ),
          height: 60,
        ),
      ),
    );
  }
}
