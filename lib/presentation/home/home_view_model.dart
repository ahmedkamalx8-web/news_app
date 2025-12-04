import 'package:flutter/material.dart';
import 'package:news_app/data/model/category_dm.dart';
import 'package:news_app/presentation/models/home_pages_types.dart';

class HomeViewModel extends ChangeNotifier{
List<CategoryDm> categories= CategoryDm.categories;
CategoryDm? categoryDm;
String appbarTitle ="Home";
HomePagesTypes homePagesTypes = HomePagesTypes.categories;

void changePage(HomePagesTypes pageType , {CategoryDm? category}) {
homePagesTypes = pageType;
categoryDm =category;
appbarTitle = switch (pageType){
 HomePagesTypes.categories =>"home",
 HomePagesTypes.news =>category?.name??"",
};
notifyListeners();

}
}