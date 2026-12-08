import '/drawer/nav_menu/nav_menu_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/planes/wedding_plan_card2/wedding_plan_card2_widget.dart';
import '/index.dart';
import 'wedding_plans_widget.dart' show WeddingPlansWidget;
import 'package:flutter/material.dart';

class WeddingPlansModel extends FlutterFlowModel<WeddingPlansWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for WeddingPlanCard.
  late WeddingPlanCard2Model weddingPlanCardModel1;
  // Model for WeddingPlanCard.
  late WeddingPlanCard2Model weddingPlanCardModel2;
  // Model for NavMenu component.
  late NavMenuModel navMenuModel;

  @override
  void initState(BuildContext context) {
    weddingPlanCardModel1 = createModel(context, () => WeddingPlanCard2Model());
    weddingPlanCardModel2 = createModel(context, () => WeddingPlanCard2Model());
    navMenuModel = createModel(context, () => NavMenuModel());
  }

  @override
  void dispose() {
    weddingPlanCardModel1.dispose();
    weddingPlanCardModel2.dispose();
    navMenuModel.dispose();
  }
}
