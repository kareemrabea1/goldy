import 'package:dartz/dartz.dart';
import 'package:goldey/core/network/api_constnts.dart';
import 'package:goldey/core/network/dio_helper.dart';
import 'package:goldey/features/gold/data/model/gold_model.dart';

class GoldRepo {
  Future<Either<String, GoldModel>> getGold() async {
    try {
      final res = await DioHelper.getData(endPoint: ApiConstnts.goldEndPoint);
      return right(GoldModel.fromJson(res.data));
    } catch (e) {
      return left(e.toString());
    }
  }
}
