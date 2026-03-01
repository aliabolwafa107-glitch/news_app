import 'package:flutter/material.dart';
import 'package:news_app/models/category_model.dart';
import 'package:news_app/modules/home/view_model/theme_view_model.dart';
import 'package:provider/provider.dart';

class CategoryCardWidget extends StatelessWidget {
  final int index;
  final CategoryModel categoryModel;
  final void Function(CategoryModel) onCategoryClicked;

  const CategoryCardWidget({
    super.key,
    required this.index,
    required this.categoryModel,
    required this.onCategoryClicked,
  });

  @override
  Widget build(BuildContext context) {
    var themeProvider = Provider.of<ThemeViewModel>(context);
    bool isDark = themeProvider.themeMode == ThemeMode.dark;
    bool isEven = index % 2 == 0;

    String imagePath = categoryModel.imagePath;
    if (isDark) {
      imagePath = imagePath.replaceFirst(".png", "_dark.png");
    }

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: InkWell(
        onTap: () => onCategoryClicked(categoryModel),
        borderRadius: BorderRadius.circular(25),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(25),
          child: SizedBox(
            height: 180,
            width: double.infinity,
            child: Stack(
              fit: StackFit.expand,
              children: [
                Image.asset(
                  imagePath,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Image.asset(categoryModel.imagePath, fit: BoxFit.cover);
                  },
                ),
                Container(
                  color: Colors.black.withOpacity(0.4),
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    crossAxisAlignment: isEven ? CrossAxisAlignment.start : CrossAxisAlignment.end,
                    children: [
                      Text(
                        categoryModel.title,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        decoration: BoxDecoration(
                          color: isDark ? const Color(0xFF303030) : Colors.white70,
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            if (!isEven) ...[
                              Icon(Icons.arrow_back, color: isDark ? Colors.white : Colors.black, size: 18),
                              const SizedBox(width: 8),
                            ],
                            Text(
                              "View All",
                              style: TextStyle(color: isDark ? Colors.white : Colors.black, fontSize: 14),
                            ),
                            if (isEven) ...[
                              const SizedBox(width: 8),
                              Icon(Icons.arrow_forward, color: isDark ? Colors.white : Colors.black, size: 18),
                            ],
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
