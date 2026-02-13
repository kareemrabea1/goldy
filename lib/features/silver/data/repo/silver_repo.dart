import 'package:dartz/dartz.dart';
import 'package:goldey/core/network/api_constnts.dart';
import 'package:goldey/core/network/dio_helper.dart';
import 'package:goldey/features/gold/data/model/gold_model.dart';
import 'package:goldey/features/silver/data/model/silver_model.dart';

class SilverRepo {
  Future<Either<String, SilverModel>> getSilver() async {
    try {
      final res = await DioHelper.getData(endPoint: ApiConstnts.silverEndPoint);
      return right(SilverModel.fromJson(res.data));
    } catch (e) {
      return left(e.toString());
    }
  }
}
