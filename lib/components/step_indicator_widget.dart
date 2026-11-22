import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'step_indicator_model.dart';
export 'step_indicator_model.dart';

class StepIndicatorWidget extends StatefulWidget {
  const StepIndicatorWidget({
    super.key,
    String? current,
    String? label,
  })  : this.current = current ?? '1',
        this.label = label ?? 'Plan y fecha';

  final String current;
  final String label;

  @override
  State<StepIndicatorWidget> createState() => _StepIndicatorWidgetState();
}

class _StepIndicatorWidgetState extends State<StepIndicatorWidget> {
  late StepIndicatorModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => StepIndicatorModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          valueOrDefault<String>(
            'Paso ${widget.current} de 3 · ${widget.label}',
            'Paso 1 de 3 · Plan y fecha',
          ),
          style: FlutterFlowTheme.of(context).labelMedium.override(
                font: GoogleFonts.inter(
                  fontWeight:
                      FlutterFlowTheme.of(context).labelMedium.fontWeight,
                  fontStyle: FlutterFlowTheme.of(context).labelMedium.fontStyle,
                ),
                color: Color(0xFFE0D23E),
                letterSpacing: 0.0,
                fontWeight: FlutterFlowTheme.of(context).labelMedium.fontWeight,
                fontStyle: FlutterFlowTheme.of(context).labelMedium.fontStyle,
                lineHeight: 1.4,
              ),
        ),
        Container(
          width: 120.0,
          height: 4.0,
          decoration: BoxDecoration(
            color: Color(0xFF38383A),
            borderRadius: BorderRadius.circular(9999.0),
            shape: BoxShape.rectangle,
          ),
          child: Container(
            width: valueOrDefault<double>(
              () {
                if (valueOrDefault<String>(
                      widget.current,
                      '1',
                    ) ==
                    '1') {
                  return 40.0;
                } else if (valueOrDefault<String>(
                      widget.current,
                      '1',
                    ) ==
                    '2') {
                  return 80.0;
                } else {
                  return 120.0;
                }
              }(),
              40.0,
            ),
            height: 4.0,
            decoration: BoxDecoration(
              color: Color(0xFFE0D23E),
              borderRadius: BorderRadius.circular(9999.0),
              shape: BoxShape.rectangle,
            ),
          ),
        ),
      ].divide(SizedBox(height: 4.0)),
    );
  }
}
