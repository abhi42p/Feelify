import 'package:feelify/common/helpers/is_dark_mode.dart';
import 'package:flutter/material.dart';

class BasicAppBar extends StatelessWidget implements PreferredSizeWidget {
  final Widget? title;
  final Widget? action;
  final Color? backgroundColor;
  final bool hideBackButton;

  const BasicAppBar({
    super.key,
    this.hideBackButton = false,
    this.title,
    this.action,
    this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: backgroundColor ?? Colors.transparent,
      elevation: 0,
      centerTitle: true,
      title: title ?? const Text(""),
      actions: [action ?? Container()],
      leading: hideBackButton
          ? null
          : IconButton(
              onPressed: () => Navigator.pop(context),
              icon: Container(
                decoration: BoxDecoration(shape: BoxShape.circle),
                child: Icon(
                  Icons.arrow_back_ios_new,
                  color: context.isDarkMode ? Colors.white : Colors.black,
                ),
              ),
            ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
