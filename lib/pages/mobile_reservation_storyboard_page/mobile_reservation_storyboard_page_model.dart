import '/components/plan_card_widget.dart';
import '/components/step_indicator_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'mobile_reservation_storyboard_page_widget.dart'
    show MobileReservationStoryboardPageWidget;
import 'package:flutter/material.dart';

class MobileReservationStoryboardPageModel
    extends FlutterFlowModel<MobileReservationStoryboardPageWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for StepIndicator.
  late StepIndicatorModel stepIndicatorModel;
  // Model for PlanCard.
  late PlanCardModel planCardModel1;
  // Model for PlanCard.
  late PlanCardModel planCardModel2;
  // Model for PlanCard.
  late PlanCardModel planCardModel3;

  @override
  void initState(BuildContext context) {
    stepIndicatorModel = createModel(context, () => StepIndicatorModel());
    planCardModel1 = createModel(context, () => PlanCardModel());
    planCardModel2 = createModel(context, () => PlanCardModel());
    planCardModel3 = createModel(context, () => PlanCardModel());
  }

  @override
  void dispose() {
    stepIndicatorModel.dispose();
    planCardModel1.dispose();
    planCardModel2.dispose();
    planCardModel3.dispose();
  }
}
