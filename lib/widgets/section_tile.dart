import 'package:flutter/material.dart';

class SectionTileWidget extends StatelessWidget {
  const SectionTileWidget({
    super.key,
    required this.label,
    required this.onTap,
  });

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Padding(
      padding: const .all(16),
      child: Row(
        mainAxisAlignment: .spaceBetween,
        children: [
          Text(
            label,
            // style: TextStyle(fontSize: 24, fontWeight: .w500),
            style: textTheme.titleLarge?.copyWith(
              fontWeight: .w500,
              color: Colors.red,
            ),
          ),
          GestureDetector(onTap: onTap, child: Text('See All')),
        ],
      ),
    );
  }
}
