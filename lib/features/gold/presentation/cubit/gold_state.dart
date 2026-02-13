import 'package:interntasks/features/gold/data/models/gold_model.dart';

abstract class GoldState {}
class GoldInitialState extends GoldState{}
class GoldSuccessState extends GoldState{
  final GoldModel goldModel ;

  GoldSuccessState(this.goldModel);
}
class GoldErrorState extends GoldState{

  final String e ;

  GoldErrorState(this.e);
}
class GoldLadingState extends GoldState{}

