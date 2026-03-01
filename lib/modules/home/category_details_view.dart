import 'package:flutter/material.dart';
import 'package:news_app/core/extensions/padding_ext.dart';
import 'package:news_app/modules/home/view_model/home_view.dart';
import 'package:news_app/modules/home/widgets/article_widget.dart';
import 'package:provider/provider.dart';

class CategoryDetailsView extends StatefulWidget {
  const CategoryDetailsView({super.key});

  @override
  State<CategoryDetailsView> createState() => _CategoryDetailsViewState();
}

class _CategoryDetailsViewState extends State<CategoryDetailsView> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() =>
        Provider.of<HomeViewModel>(context, listen: false).getAllSources());
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<HomeViewModel>(
      builder: (context, provider, child) {
        if (provider.sourcesList.isEmpty) {
          return const Center(child: CircularProgressIndicator());
        }
        return Column(
          children: [
            DefaultTabController(
              length: provider.sourcesList.length,
              child: TabBar(
                onTap: provider.setCurrentSelectedIndex,
                isScrollable: true,
                tabAlignment: TabAlignment.start,
                tabs: provider.sourcesList
                    .map((e) => Tab(text: e.name ?? ""))
                    .toList(),
              ),
            ),
            Expanded(
              child: provider.articlesList.isEmpty
                  ? const Center(child: CircularProgressIndicator())
                  : ListView.separated(
                padding: const EdgeInsets.symmetric(vertical: 10),
                itemBuilder: (context, index) =>
                    ArticleWidget(article: provider.articlesList[index]),
                separatorBuilder: (context, index) =>
                const SizedBox(height: 10),
                itemCount: provider.articlesList.length,
              ),
            )
          ],
        ).setHorizontalAndVerticalPadding(context, 0.05, 0.02);
      },
    );
  }
}
