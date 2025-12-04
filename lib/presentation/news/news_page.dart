import 'package:flutter/material.dart';
import 'package:news_app/data/api/api_client.dart';
import 'package:news_app/data/model/articles_response.dart';
import 'package:news_app/data/model/category_dm.dart';
import 'package:news_app/data/model/sources_response.dart';
import 'package:provider/provider.dart';

import '../home/widgets/article_card.dart';
import 'news_view_model.dart';

class NewsPage extends StatefulWidget {
  final CategoryDm categoryDm;
  const NewsPage({super.key, required this.categoryDm});

  @override
  State<NewsPage> createState() => _NewsPageState();
}

class _NewsPageState extends State<NewsPage> {
@override
  void initState() {
    // TODO: implement initState
    super.initState();
    viewModel.loadSources(widget.categoryDm);
  }
  NewsViewModel viewModel = NewsViewModel();
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider.value(
      value: viewModel,
      child: Column(
        children: [
      Consumer<NewsViewModel>(builder: (context , vm ,child){

        if(viewModel.errorMessage!= null){
          return Text(vm.errorMessage??'');
        }
        else if (viewModel.sources.isEmpty){
          return LinearProgressIndicator();
        }else {
          return DefaultTabController(
            initialIndex: viewModel.selectedIndex ,
            length: viewModel.sources.length ?? 0,
            child: TabBar(
              isScrollable: true,
              padding: EdgeInsets.all(16),
              tabAlignment: TabAlignment.start,
              dividerColor: Colors.transparent,
              onTap: (index){
viewModel.getArticles(viewModel.sources[index]);
              },
              tabs:
              (viewModel.sources)
                  .map(
                    (e) => Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(e.name ?? ''),
                ),
              )
                  .toList(),
            ),
          );

        }

      }),
Expanded(child: Consumer<NewsViewModel>(builder: (context, newsViewModel , child){
  if (viewModel.articleErrorMessage != null){
            return Center(child: Text(viewModel.articleErrorMessage!));
  }else if (viewModel.articles.isEmpty){
            return Center(child: CircularProgressIndicator());

  }else {  return ListView.separated(
              padding: EdgeInsets.all(16),
              itemBuilder: (_, index)=> ArticleCard(articles: viewModel.articles[index]),
              separatorBuilder:  (_, _)=>SizedBox(height: 16,),
              itemCount: viewModel.articles.length,
            );}
},),),
          // Expanded(
          //   child: LayoutBuilder(
          //     builder: (context, builder) {
          //       if (errorMessage == null && articlesResponse == null) {
          //         return Center(child: CircularProgressIndicator());
          //       } else if (errorMessage != null) {
          //         return Center(child: Text(errorMessage!));
          //       } else {
          //         var data= articlesResponse?.articles??[];
          //
          //       }
          //     },
          //   ),
          // ),
        ],
      ),
    );
  }


}
