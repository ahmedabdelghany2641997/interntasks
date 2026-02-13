import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:interntasks/core/networking/dio_helper.dart';
import 'package:interntasks/features/gold/data/models/gold_model.dart';

import '../../../../core/networking/api_constants.dart';
import '../models/silver_model.dart';

class SilverRepo {
  Future<Either<String,SilverModel>>getSilverRepo()async{
    try{
      final res = await DioHelper.getdata(endPoint:ApiConstants.silverEndPoint );
      return right(SilverModel.fromJson(res.data) );
    }catch(e){
      return left(e.toString());

    }
  }

}