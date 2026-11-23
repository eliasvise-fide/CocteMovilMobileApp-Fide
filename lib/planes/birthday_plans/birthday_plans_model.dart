import '/flutter_flow/flutter_flow_util.dart';
import '/planes/plan_card5/plan_card5_widget.dart';
import 'birthday_plans_widget.dart' show BirthdayPlansWidget;
import 'package:flutter/material.dart';

class BirthdayPlansModel extends FlutterFlowModel<BirthdayPlansWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for PlanCard.
  late PlanCard5Model planCardModel1;
  // Model for PlanCard.
  late PlanCard5Model planCardModel2;

  @override
  void initState(BuildContext context) {
    planCardModel1 = createModel(context, () => PlanCard5Model());
    planCardModel2 = createModel(context, () => PlanCard5Model());
  }

  @override
  void dispose() {
    planCardModel1.dispose();
    planCardModel2.dispose();
  }
}
