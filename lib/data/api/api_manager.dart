import 'package:dio/dio.dart';
import 'package:news_app/data/model/articles_response.dart';
import 'package:news_app/data/model/sources_response.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

@Deprecated("this code no longer used in this project we have migrated to api client user retrofit")
class ApiManager{
late Dio dio=buildDioObject();




Dio buildDioObject(){
Dio dio= Dio();
dio.options=BaseOptions(
  baseUrl: "https://newsapi.org",
  connectTimeout: const Duration(seconds: 30),
  receiveTimeout: const Duration(seconds: 30),
  headers: {"Authorization": apiKey}
);
dio.interceptors.add(PrettyDioLogger(
  requestHeader: true,
  request: true,
  requestBody: true,
  responseBody: true,
  responseHeader: true,
));
return dio;
}
final String baseUrl="newsapi.org";
final String apiKey="d317a0dfc30847b2b5aeb86dae731395";


Future<SourcesResponse> getSource(String category) async{
var url= Uri.https(baseUrl, "v2/top-headlines/sources", {
  "category": category,

});
var response = await dio.getUri(url,
);return SourcesResponse.fromJson(response.data);
}
Future<ArticlesResponse?>getArticles(String source)async{
  var url= Uri.https(baseUrl,"v2/everything",{"sources": source});
  var response = await dio.getUri(url );
  return ArticlesResponse.fromJson(response.data);
}
}