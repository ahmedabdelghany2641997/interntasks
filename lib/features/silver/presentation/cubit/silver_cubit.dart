import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:interntasks/features/gold/data/models/gold_model.dart';
import 'package:interntasks/features/gold/data/repo/gold_repo.dart';
import 'package:interntasks/features/gold/presentation/cubit/gold_state.dart';
import 'package:interntasks/features/silver/data/repo/silver_repo.dart';
import 'package:interntasks/features/silver/presentation/cubit/silver_state.dart';

class SilverCubit extends Cubit<SilverState> {
  final SilverRepo silverRepo;

  SilverCubit(this.silverRepo) : super(SilverInitialState());

  Future<void> getSilver() async {
    emit(SilverLoadingState());

    final res = await silverRepo.getSilverRepo();

    res.fold(
          (error) {
        emit(SilverErrorState(error.toString()));
      },
          (silverModel) {
        emit(SilverSuccessState(silverModel: silverModel));
      },
    );
  }
}