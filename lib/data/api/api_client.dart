import 'package:dio/dio.dart';
import 'package:news_app/data/model/articles_response.dart';
import 'package:news_app/data/model/sources_response.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import 'package:retrofit/retrofit.dart';
part 'api_client.g.dart';


@RestApi(baseUrl: "https://newsapi.org")
abstract class ApiClient{
// factory ApiClient._(Dio dio )= _ApiClient;
static ApiClient? _instance;
static get instance{
return _instance ??= _ApiClient(buildDioObject());
}
@GET("/v2/top-headlines/sources")
Future<SourcesResponse> getSources(@Query("category") String category);
@GET("/v2/everything")
Future<ArticlesResponse> getArticles(@Query("sources") String source);
}
Dio buildDioObject(){
  Dio dio= Dio();
  dio.options=BaseOptions(
      baseUrl: "https://newsapi.org",
      connectTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 30),
      headers: {"Authorization": "d317a0dfc30847b2b5aeb86dae731395"}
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
