import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:goldey/features/silver/data/repo/silver_repo.dart';
import 'package:goldey/features/silver/persention/cubit/silver_state.dart';

class SilverCubit extends Cubit<SilverState> {
  final SilverRepo silverRepo;

  SilverCubit(this.silverRepo) : super(SilverInitialState());

  Future<void> getSilver() async {
    emit(SilverLoadingState());

    final res = await silverRepo.getSilver();

    res.fold(
      (error) {
        emit(SilverErrorState(errMsg: error));
      },
      (silverModel) {
        emit(SilverSuccessState(silverModel: silverModel));
      },
    );
  }
}
