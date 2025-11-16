import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

/// Custom search bar widget with filter button
class SearchBarWidget extends StatelessWidget {
  final TextEditingController controller;
  final Function(String) onSearch;
  final VoidCallback? onFilter;
  final String hintText;

  const SearchBarWidget({
    super.key,
    required this.controller,
    required this.onSearch,
    this.onFilter,
    this.hintText = 'ابحث عن مشاريع، تقنيات، أو طلاب...',
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: controller,
              textDirection: TextDirection.rtl,
              decoration: InputDecoration(
                hintText: hintText,
                hintTextDirection: TextDirection.rtl,
                prefixIcon: const Icon(Icons.search),
                border: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 14,
                ),
              ),
              onSubmitted: onSearch,
            ),
          ),
          if (onFilter != null) ...[
            Container(
              width: 1,
              height: 24,
              color: AppColors.dividerLight,
            ),
            IconButton(
              icon: const Icon(Icons.tune),
              onPressed: onFilter,
              tooltip: 'تصفية',
            ),
          ],
          const SizedBox(width: 8),
        ],
      ),
    );
  }
}
