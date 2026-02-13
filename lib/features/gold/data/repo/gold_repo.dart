import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:interntasks/core/networking/dio_helper.dart';
import 'package:interntasks/features/gold/data/models/gold_model.dart';

import '../../../../core/networking/api_constants.dart';

class GoldRepo {
Future<Either<String,GoldModel>>getRepo()async{
try{
  final res = await DioHelper.getdata(endPoint:ApiConstants.goldEndPoint );
return right(GoldModel.fromJson(res.data) );
}catch(e){
  return left(e.toString());

}
}

}