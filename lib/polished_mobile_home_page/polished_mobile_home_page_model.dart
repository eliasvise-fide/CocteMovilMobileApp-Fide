import '/components/cocktail_card_widget.dart';
import '/components/event_card_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'polished_mobile_home_page_widget.dart'
    show PolishedMobileHomePageWidget;
import 'package:flutter/material.dart';

class PolishedMobileHomePageModel
    extends FlutterFlowModel<PolishedMobileHomePageWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for EventCardBoda.
  late EventCardModel eventCardBodaModel;
  // Model for EventCardCumpleannos.
  late EventCardModel eventCardCumpleannosModel;
  // Model for EventCardFamiliares.
  late EventCardModel eventCardFamiliaresModel;
  // Model for CocktailCard.
  late CocktailCardModel cocktailCardModel1;
  // Model for CocktailCard.
  late CocktailCardModel cocktailCardModel2;
  // Model for CocktailCard.
  late CocktailCardModel cocktailCardModel3;

  @override
  void initState(BuildContext context) {
    eventCardBodaModel = createModel(context, () => EventCardModel());
    eventCardCumpleannosModel = createModel(context, () => EventCardModel());
    eventCardFamiliaresModel = createModel(context, () => EventCardModel());
    cocktailCardModel1 = createModel(context, () => CocktailCardModel());
    cocktailCardModel2 = createModel(context, () => CocktailCardModel());
    cocktailCardModel3 = createModel(context, () => CocktailCardModel());
  }

  @override
  void dispose() {
    eventCardBodaModel.dispose();
    eventCardCumpleannosModel.dispose();
    eventCardFamiliaresModel.dispose();
    cocktailCardModel1.dispose();
    cocktailCardModel2.dispose();
    cocktailCardModel3.dispose();
  }
}
