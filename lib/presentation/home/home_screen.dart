import 'package:flutter/material.dart';
import 'package:news_app/core/theme/app_assets.dart';
import 'package:news_app/core/theme/app_colors.dart';
import 'package:news_app/presentation/home/home_view_model.dart';
import 'package:news_app/presentation/news/news_page.dart';
import 'package:news_app/presentation/models/home_pages_types.dart';
import 'package:provider/provider.dart';

import 'pages/categories_page.dart';

class HomeScreen extends StatelessWidget {
  static const String routeName = '/home';
  const HomeScreen({super.key,  });


  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context)=>HomeViewModel(),
      child: Consumer<HomeViewModel>(
        builder:(context, viewModel , child)=> Scaffold(
          drawer: Drawer(
            child: Column(
              children: [
                Container(
                  width: double.infinity,
                  height: 200,
                  color: AppColors.white,
                  child: Center(child: Text('News App' ,style: Theme.of(context).textTheme.titleLarge,),),
                ),
                SizedBox(height: 16,),
                ListTile(
                  onTap: (){
                    viewModel.changePage(HomePagesTypes.categories, category: null);
                  },
                  leading: Image.asset(AppAssets.home) ,
                  title: Text("Go To Home"),
                )
              ],
            ),
          ),
          appBar: AppBar(
            foregroundColor: AppColors.white,
            title:  Text(viewModel.appbarTitle),
            centerTitle: true,
            actions: [
              IconButton(onPressed: (){}, icon: Icon(Icons.search))
            ],
          ),
          body:switch (viewModel.homePagesTypes)
          {HomePagesTypes.categories=> CategoriesPage(),
            HomePagesTypes.news=> NewsPage(categoryDm: viewModel.categoryDm!)
          },

        ),
      ),
    );
  }
}
