import 'package:flutter/material.dart';
import 'package:news_app/data/api/api_client.dart';
import 'package:news_app/data/model/articles_response.dart';
import 'package:news_app/data/model/category_dm.dart';
import 'package:news_app/data/model/sources_response.dart';

class NewsViewModel extends ChangeNotifier{
  ApiClient apiClient= ApiClient.instance;
  List<Sources> sources =[];
   int selectedIndex =0;
String? errorMessage;
Future<void> loadSources(CategoryDm category)async{
try{
var response =  await apiClient.getSources(category.id);
if (response.message!= null){
  errorMessage = response.message;
}else{
  sources = response.sources?? [];
  if (sources.isNotEmpty){
    getArticles(sources.first);
  }
}
}catch(e){
errorMessage= e.toString();

}finally{
  notifyListeners();
}
}
  List<Articles> articles=[];
String? articleErrorMessage;
Future<void> getArticles(Sources source)async{
try{
var articlesResponse= await apiClient.getArticles(source.id ?? "");
if (articlesResponse.message != null ){
  errorMessage =articlesResponse.message;
}else{
  articles =articlesResponse.articles??[];
}
}catch(e){
articleErrorMessage = e.toString();

}finally{
  notifyListeners();
}


}

}