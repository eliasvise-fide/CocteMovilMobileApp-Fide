import '/drawer/nav_menu/nav_menu_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/planes/plan_familiar1/plan_familiar1_widget.dart';
import '/index.dart';
import 'family_plans_widget.dart' show FamilyPlansWidget;
import 'package:flutter/material.dart';

class FamilyPlansModel extends FlutterFlowModel<FamilyPlansWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for PlanCard.
  late PlanFamiliar1Model planCardModel1;
  // Model for PlanCard.
  late PlanFamiliar1Model planCardModel2;
  // Model for NavMenu component.
  late NavMenuModel navMenuModel;

  @override
  void initState(BuildContext context) {
    planCardModel1 = createModel(context, () => PlanFamiliar1Model());
    planCardModel2 = createModel(context, () => PlanFamiliar1Model());
    navMenuModel = createModel(context, () => NavMenuModel());
  }

  @override
  void dispose() {
    planCardModel1.dispose();
    planCardModel2.dispose();
    navMenuModel.dispose();
  }
}
