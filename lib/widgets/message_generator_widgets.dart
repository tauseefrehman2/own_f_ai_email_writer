import 'package:flutter/material.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../core/constants/app_colors.dart';
import '../core/extensions/context_extensions.dart';
import 'app_widgets.dart';

class SectionSelect extends StatelessWidget {
  const SectionSelect({
    super.key,
    required this.label,
    required this.value,
    required this.items,
    required this.onChanged,
  });

  final String label;
  final String value;
  final List<String> items;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    final uniqueItems = items.toSet().toList(growable: false);
    final effectiveValue = uniqueItems.contains(value)
        ? value
        : (uniqueItems.isNotEmpty ? uniqueItems.first : null);
    return Padding(
      padding: EdgeInsets.only(bottom: 1.3.h),
      child: DropdownButtonFormField<String>(
        value: effectiveValue,
        decoration: InputDecoration(labelText: label),
        items: uniqueItems.map((item) => DropdownMenuItem(value: item, child: Text(item))).toList(),
        onChanged: (item) {
          if (item != null) onChanged(item);
        },
      ),
    );
  }
}

class SimpleCategoryGrid extends StatelessWidget {
  const SimpleCategoryGrid({
    super.key,
    required this.items,
  });

  final List<String> items;

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      itemCount: items.length,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 1.12,
        mainAxisSpacing: 2.h,
        crossAxisSpacing: 3.w,
      ),
      itemBuilder: (_, index) {
        final item = items[index];
        return AppGlassCard(
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.auto_awesome_rounded, color: AppColors.primary, size: 22.sp),
                const SizedBox(height: 10),
                Text(item, style: context.textTheme.titleMedium),
              ],
            ),
          ),
        );
      },
    );
  }
}
