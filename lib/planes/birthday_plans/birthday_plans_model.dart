import '/drawer/nav_menu/nav_menu_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/planes/plan_cumple1/plan_cumple1_widget.dart';
import '/index.dart';
import 'birthday_plans_widget.dart' show BirthdayPlansWidget;
import 'package:flutter/material.dart';

class BirthdayPlansModel extends FlutterFlowModel<BirthdayPlansWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for PlanCard.
  late PlanCumple1Model planCardModel1;
  // Model for PlanCard.
  late PlanCumple1Model planCardModel2;
  // Model for NavMenu component.
  late NavMenuModel navMenuModel;

  @override
  void initState(BuildContext context) {
    planCardModel1 = createModel(context, () => PlanCumple1Model());
    planCardModel2 = createModel(context, () => PlanCumple1Model());
    navMenuModel = createModel(context, () => NavMenuModel());
  }

  @override
  void dispose() {
    planCardModel1.dispose();
    planCardModel2.dispose();
    navMenuModel.dispose();
  }
}
