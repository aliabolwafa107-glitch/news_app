import 'package:flutter/material.dart';
import 'package:news_app/core/extensions/padding_ext.dart';
import 'package:news_app/modules/home/category_details_view.dart';
import 'package:news_app/modules/home/view_model/home_view.dart';
import 'package:news_app/modules/home/widgets/category_card_widget.dart';
import 'package:news_app/modules/home/widgets/home_drawer.dart';
import 'package:provider/provider.dart';

class CategoryHomeView extends StatelessWidget {
  static const String routeName = "home";
  const CategoryHomeView({super.key});

  @override
  Widget build(BuildContext context) {
    var theme = Theme.of(context);

    return Consumer<HomeViewModel>(
      builder: (BuildContext context, provider, Widget? child) {
        return Scaffold(
          appBar: AppBar(
            title: Text(
              provider.selectedCategoryModel == null
                  ? "Home"
                  : provider.selectedCategoryModel!.title,
              style: theme.textTheme.titleLarge
                  ?.copyWith(fontWeight: FontWeight.w500),
            ),
            actions: [
              const Icon(
                Icons.search,
                size: 28,
              ).setHorizontalPadding(context, 0.06)
            ],
          ),
          drawer: HomeDrawer(
            onHomeClicked: () {
              provider.goToHome();
              Navigator.pop(context);
            },
          ),
          body: provider.selectedCategoryModel == null
              ? SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Good Morning \nHere is Some News For You",
                  style: theme.textTheme.headlineSmall,
                ),
                ListView.separated(
                  shrinkWrap: true,
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  physics: const NeverScrollableScrollPhysics(),
                  itemBuilder: (context, index) {
                    return CategoryCardWidget(
                      index: index,
                      categoryModel: provider.categoriesList[index],
                      onCategoryClicked: provider.setSelectedCategory,
                    );
                  },
                  separatorBuilder: (context, index) => const SizedBox(
                    height: 10,
                  ),
                  itemCount: provider.categoriesList.length,
                ),
              ],
            ).setHorizontalAndVerticalPadding(context, 0.05, 0.02),
          )
              : const CategoryDetailsView(),
        );
      },
    );
  }
}
