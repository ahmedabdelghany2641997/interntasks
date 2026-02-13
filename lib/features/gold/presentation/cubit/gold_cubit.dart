import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:interntasks/features/gold/data/models/gold_model.dart';
import 'package:interntasks/features/gold/data/repo/gold_repo.dart';
import 'package:interntasks/features/gold/presentation/cubit/gold_state.dart';

class GoldCubit extends Cubit<GoldState>{
  final GoldRepo goldRepo;
  GoldCubit(this.goldRepo) : super(GoldInitialState());

  Future<void>getGold()async{
    emit(GoldLadingState());
    final res = await goldRepo.getRepo();
    res.fold((e){
      emit(GoldErrorState(e.toString()));

    }, (GoldModel){

      emit(GoldSuccessState(GoldModel));
    });

  }
 }