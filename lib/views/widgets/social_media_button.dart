import 'package:flutter/material.dart';

import '../../utilies/app_colors.dart';

class SocialMediaButton extends StatefulWidget {
  final String text;
  final IconData icon;
  final VoidCallback onTap;

  const SocialMediaButton({
    super.key,
    required this.text,
    required this.icon,
    required this.onTap,
  });

  @override
  State<SocialMediaButton> createState() => _SocialMediaButtonState();
}

class _SocialMediaButtonState extends State<SocialMediaButton> {
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: widget.onTap,
      child: DecoratedBox(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16.0),
          border: Border.all(color: AppColors.grey2),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [Icon(widget.icon), const SizedBox(width: 16.0), Text(widget.text)],
          ),
        ),
      ),
    );
  }
}
