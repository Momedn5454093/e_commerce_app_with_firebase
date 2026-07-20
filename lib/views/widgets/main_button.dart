import 'package:flutter/material.dart';

import '../../utilies/app_colors.dart';
import '../../utilies/app_routes.dart';

class MainButton extends StatelessWidget {
  final double height;
  final VoidCallback? onTap;
  final Color backgroundColor;
  final String? text;
  final Color foregroundColor;
  final bool isLoading;

   MainButton({
    super.key,
     this.height = 50.0,
     this.onTap,
     this.backgroundColor = AppColors.primary,
     this.text,
     this.foregroundColor = AppColors.white,  this.isLoading = false,
  })
  {
    assert(text != null || isLoading ==true);

  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: height,
      child: ElevatedButton(
        onPressed: onTap,
        style: ElevatedButton.styleFrom(
          backgroundColor: backgroundColor,
          foregroundColor:foregroundColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16.0),
          ),
        ),
        child:isLoading?Center(child: CircularProgressIndicator.adaptive()): Text(text??""),
      ),
    );
  }
}
