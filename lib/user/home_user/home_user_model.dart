import '/components/cocktail_card_widget.dart';
import '/components/event_card_widget.dart';
import '/drawer/nav_menu/nav_menu_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'home_user_widget.dart' show HomeUserWidget;
import 'package:flutter/material.dart';

class HomeUserModel extends FlutterFlowModel<HomeUserWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for EventCardBoda.
  late EventCardModel eventCardBodaModel;
  // Model for EventCardCumpleannos.
  late EventCardModel eventCardCumpleannosModel;
  // Model for EventCardFamiliares.
  late EventCardModel eventCardFamiliaresModel1;
  // Model for EventCardFamiliares.
  late EventCardModel eventCardFamiliaresModel2;
  // Model for CocktailCard.
  late CocktailCardModel cocktailCardModel1;
  // Model for CocktailCard.
  late CocktailCardModel cocktailCardModel2;
  // Model for CocktailCard.
  late CocktailCardModel cocktailCardModel3;
  // Model for NavMenu component.
  late NavMenuModel navMenuModel;

  @override
  void initState(BuildContext context) {
    eventCardBodaModel = createModel(context, () => EventCardModel());
    eventCardCumpleannosModel = createModel(context, () => EventCardModel());
    eventCardFamiliaresModel1 = createModel(context, () => EventCardModel());
    eventCardFamiliaresModel2 = createModel(context, () => EventCardModel());
    cocktailCardModel1 = createModel(context, () => CocktailCardModel());
    cocktailCardModel2 = createModel(context, () => CocktailCardModel());
    cocktailCardModel3 = createModel(context, () => CocktailCardModel());
    navMenuModel = createModel(context, () => NavMenuModel());
  }

  @override
  void dispose() {
    eventCardBodaModel.dispose();
    eventCardCumpleannosModel.dispose();
    eventCardFamiliaresModel1.dispose();
    eventCardFamiliaresModel2.dispose();
    cocktailCardModel1.dispose();
    cocktailCardModel2.dispose();
    cocktailCardModel3.dispose();
    navMenuModel.dispose();
  }
}
