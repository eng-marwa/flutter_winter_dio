import 'package:dio/dio.dart';
import 'package:flutter_winter_dio/model/quotes.dart';
import 'package:flutter_winter_dio/network/api_constants.dart';
import 'package:flutter_winter_dio/network/api_exception.dart';
import 'package:flutter_winter_dio/network/api_result.dart';
import 'package:flutter_winter_dio/network/dio_config.dart';

class ApiServices {
  ApiServices._();

  static final ApiServices instance = ApiServices._();

  Future<ApiResult<Quotes>> fetchQuotes() async {
    try {
      Dio dio = DioConfig.getDio();
      Response response = await dio.get(ApiConstants.allQuotesEndPoint);
      if (response.statusCode == 200) {
        //get Data
        return Success(Quotes.fromJson(response.data));
      } else {
        //throw
        //  throw Exception('Something went wrong,${response.statusMessage}');
        return Failure(
          ApiException(
            message: 'Something went wrong, ${response.statusMessage}',
          ),
        );
      }
    } on DioException catch (e) {
      //throw
      // throw Exception(e.message);
      return Failure(handleError(e));
    } catch (e) {
      //throw
      //  throw Exception(e.toString());
      return Failure(ApiException(message: e.toString()));
    }
  }
}

/*
1- dartz  Either(left, right)
  Future<Either<Quotes, ApiException>> fetchQuotes()
  
2- abstract class ApiResult (success , failure) or sealed class or use freezed

3- Record ()
 */
