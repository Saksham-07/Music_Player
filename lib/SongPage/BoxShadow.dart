import 'package:flutter/material.dart';
import 'package:music/theme/theme_provider.dart';
import 'package:provider/provider.dart';

class ShadowBox extends StatelessWidget {
  final Widget child;
  const ShadowBox({super.key, required this.child});


  @override
  Widget build(BuildContext context) {
    bool isDark = Provider.of<ThemeProvider>(context).isDark;
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        boxShadow:  [
          BoxShadow(
              color: isDark ? Colors.black: Colors.grey.shade500,
            offset: Offset(4, 4),
            blurRadius: 15,
          ),
          BoxShadow(
            color: isDark ? Colors.grey.shade800 : Colors.white,
            offset: Offset(-4, -4),
            blurRadius: 15,
          ),
        ],
          borderRadius: BorderRadius.circular(12),
      ),
    padding: EdgeInsets.all(12),
      child: child,
    );
  }
}
