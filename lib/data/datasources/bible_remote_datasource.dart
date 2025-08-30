import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import '../../core/constants/app_constants.dart';
import '../models/bible_model.dart';

part 'bible_remote_datasource.g.dart';

@RestApi(baseUrl: AppConstants.baseUrl)
abstract class BibleRemoteDataSource {
  factory BibleRemoteDataSource(Dio dio, {String baseUrl}) = _BibleRemoteDataSource;

  @GET('/ar_svd.json')
  Future<BibleModel> getArabicBible();
}
