import '/components/payment_option_widget.dart';
import '/components/summary_row2_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'pago_y_revision_widget.dart' show PagoYRevisionWidget;
import 'package:flutter/material.dart';

class PagoYRevisionModel extends FlutterFlowModel<PagoYRevisionWidget> {
  ///  Local state fields for this page.

  String? selectedPayment;

  ///  State fields for stateful widgets in this page.

  // Model for SummaryRow.
  late SummaryRow2Model summaryRowModel1;
  // Model for SummaryRow.
  late SummaryRow2Model summaryRowModel2;
  // Model for SummaryRow.
  late SummaryRow2Model summaryRowModel3;
  // Model for SummaryRow.
  late SummaryRow2Model summaryRowModel4;
  // Model for SummaryRow.
  late SummaryRow2Model summaryRowModel5;
  // Model for SummaryRow.
  late SummaryRow2Model summaryRowModel6;
  // Model for PaymentOption.
  late PaymentOptionModel paymentOptionModel1;
  // Model for PaymentOption.
  late PaymentOptionModel paymentOptionModel2;

  @override
  void initState(BuildContext context) {
    summaryRowModel1 = createModel(context, () => SummaryRow2Model());
    summaryRowModel2 = createModel(context, () => SummaryRow2Model());
    summaryRowModel3 = createModel(context, () => SummaryRow2Model());
    summaryRowModel4 = createModel(context, () => SummaryRow2Model());
    summaryRowModel5 = createModel(context, () => SummaryRow2Model());
    summaryRowModel6 = createModel(context, () => SummaryRow2Model());
    paymentOptionModel1 = createModel(context, () => PaymentOptionModel());
    paymentOptionModel2 = createModel(context, () => PaymentOptionModel());
  }

  @override
  void dispose() {
    summaryRowModel1.dispose();
    summaryRowModel2.dispose();
    summaryRowModel3.dispose();
    summaryRowModel4.dispose();
    summaryRowModel5.dispose();
    summaryRowModel6.dispose();
    paymentOptionModel1.dispose();
    paymentOptionModel2.dispose();
  }
}
