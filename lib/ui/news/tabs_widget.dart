import 'package:flutter/material.dart';
import 'package:news_app/api/api_manager.dart';
import 'package:news_app/models/article_response.dart' as article_model;
import 'package:news_app/models/source_response.dart' as source_model;
import 'package:news_app/ui/news/news_item.dart';

class TabsWidget extends StatefulWidget {
  final List<source_model.Source> sources;

  const TabsWidget({super.key, required this.sources});

  @override
  State<TabsWidget> createState() => _TabsWidgetState();
}

class _TabsWidgetState extends State<TabsWidget> {
  int selectedIndex = 0;
  List<article_model.Article> articles = [];
  int currentPage = 1;
  bool isLoading = false;
  bool hasMore = true;
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _loadNews();
    _scrollController.addListener(() {
      if (_scrollController.position.pixels == _scrollController.position.maxScrollExtent && !isLoading && hasMore) {
        _loadNews(loadMore: true);
      }
    });
  }

  void _loadNews({bool loadMore = false}) async {
    if (isLoading) return;
    setState(() {
      isLoading = true;
    });

    if (!loadMore) {
      currentPage = 1;
      articles = [];
      hasMore = true;
    }

    try {
      var response = await ApiManager.getNewsBySourceId(
        sourceId: widget.sources[selectedIndex].id ?? '',
        page: currentPage,
      );
      if (response?.status == 'ok') {
        setState(() {
          articles.addAll(response?.articles ?? []);
          currentPage++;
          if ((response?.articles?.length ?? 0) < 20) {
            hasMore = false;
          }
        });
      }
    } catch (e) {
      // Handle error
    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: widget.sources.length,
      child: Column(
        children: [
          TabBar(
            isScrollable: true,
            indicatorColor: Colors.transparent,
            dividerColor: Colors.transparent,
            onTap: (index) {
              setState(() {
                selectedIndex = index;
                _loadNews();
              });
            },
            tabs: widget.sources.map((source) {
              bool isSelected = widget.sources.indexOf(source) == selectedIndex;
              return Tab(
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
                  decoration: BoxDecoration(
                    color: isSelected ? Colors.white : Colors.transparent,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.white),
                  ),
                  child: Text(
                    source.name ?? '',
                    style: TextStyle(
                      color: isSelected ? Colors.black : Colors.white,
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
          Expanded(
            child: ListView.builder(
              controller: _scrollController,
              itemBuilder: (context, index) {
                if (index < articles.length) {
                  return NewsItem(article: articles[index]);
                } else {
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 32),
                    child: Center(
                      child: hasMore ? const CircularProgressIndicator() : const Text('No more news', style: TextStyle(color: Colors.white)),
                    ),
                  );
                }
              },
              itemCount: articles.length + (isLoading || !hasMore ? 1 : 0),
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }
}
