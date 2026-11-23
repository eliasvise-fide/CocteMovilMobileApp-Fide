import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'cocktail_item_model.dart';
export 'cocktail_item_model.dart';

class CocktailItemWidget extends StatefulWidget {
  const CocktailItemWidget({
    super.key,
    String? name,
  }) : this.name = name ?? 'Michelada';

  final String name;

  @override
  State<CocktailItemWidget> createState() => _CocktailItemWidgetState();
}

class _CocktailItemWidgetState extends State<CocktailItemWidget> {
  late CocktailItemModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => CocktailItemModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Icon(
          Icons.local_bar_rounded,
          color: Color(0xFFE0D23E),
          size: 14.0,
        ),
        Text(
          valueOrDefault<String>(
            widget.name,
            'Michelada',
          ),
          maxLines: 1,
          style: FlutterFlowTheme.of(context).bodySmall.override(
                font: GoogleFonts.inter(
                  fontWeight: FlutterFlowTheme.of(context).bodySmall.fontWeight,
                  fontStyle: FlutterFlowTheme.of(context).bodySmall.fontStyle,
                ),
                color: Color(0xFF1D1D1F),
                letterSpacing: 0.0,
                fontWeight: FlutterFlowTheme.of(context).bodySmall.fontWeight,
                fontStyle: FlutterFlowTheme.of(context).bodySmall.fontStyle,
                lineHeight: 1.4,
              ),
          overflow: TextOverflow.ellipsis,
        ),
      ].divide(SizedBox(width: 4.0)),
    );
  }
}
