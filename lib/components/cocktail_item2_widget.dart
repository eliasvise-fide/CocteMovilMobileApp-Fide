import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'cocktail_item2_model.dart';
export 'cocktail_item2_model.dart';

class CocktailItem2Widget extends StatefulWidget {
  const CocktailItem2Widget({
    super.key,
    String? name,
  }) : this.name = name ?? 'Michelada';

  final String name;

  @override
  State<CocktailItem2Widget> createState() => _CocktailItem2WidgetState();
}

class _CocktailItem2WidgetState extends State<CocktailItem2Widget> {
  late CocktailItem2Model _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => CocktailItem2Model());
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
          style: FlutterFlowTheme.of(context).labelSmall.override(
                font: GoogleFonts.inter(
                  fontWeight:
                      FlutterFlowTheme.of(context).labelSmall.fontWeight,
                  fontStyle: FlutterFlowTheme.of(context).labelSmall.fontStyle,
                ),
                color: Colors.white,
                letterSpacing: 0.0,
                fontWeight: FlutterFlowTheme.of(context).labelSmall.fontWeight,
                fontStyle: FlutterFlowTheme.of(context).labelSmall.fontStyle,
                lineHeight: 1.4,
              ),
          overflow: TextOverflow.ellipsis,
        ),
      ].divide(SizedBox(width: 4.0)),
    );
  }
}
