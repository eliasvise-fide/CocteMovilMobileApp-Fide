import '/components/form_field_widget.dart';
import '/components/summary_row_widget.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'datos_evento_model.dart';
export 'datos_evento_model.dart';

/// Genera una pantalla móvil completa para el paso 2 de una reserva de Cócte
/// Móvil.
///
/// Usa un diseño profesional, compacto y fácil de leer. Todo el texto de la
/// interfaz debe estar en español.
///
/// IMPORTANTE: La pantalla debe mostrar los cuatro campos de entrada y el
/// botón “Continuar al pago”. No entregues una pantalla incompleta. No
/// reemplaces los campos con etiquetas sueltas, líneas, tarjetas de resumen
/// ni espacios vacíos.
///
/// ESTILO
/// - Fondo negro carbón #171719.
/// - Tarjeta de resumen gris carbón #38383A.
/// - Campos de entrada gris oscuro #303033, con borde visible gris claro.
/// - Acentos y botón principal amarillo dorado #E0D23E.
/// - Texto principal blanco #FFFFFF y texto secundario gris claro #D9D9D9.
/// - Usa texto oscuro únicamente sobre el botón amarillo.
/// - Alinea el contenido a la izquierda, con márgenes consistentes.
/// - No uses texto oscuro sobre fondos negros o grises.
/// - No agregues bordes decorativos alrededor de toda la pantalla ni grandes
/// espacios vacíos.
///
/// ORDEN DE LOS ELEMENTOS
/// 1. Encabezado compacto con flecha para volver y el nombre “Cócte Móvil”.
/// 2. Indicador de progreso: “Paso 2 de 3 · Datos del evento”.
/// 3. Título: “Cuéntanos sobre tu evento”.
/// 4. Subtítulo: “Completa estos datos para continuar con tu reserva.”
/// 5. Una tarjeta compacta con dos filas:
///    - Plan seleccionado — “Pendiente de seleccionar”
///    - Fecha seleccionada — “Pendiente de seleccionar”
/// 6. Formulario con estos cuatro campos, todos visibles en la pantalla:
///
///    Nombre completo
///    [Escribe tu nombre]
///
///    Cantidad de personas
///    [Ej. 40]
///
///    Número telefónico
///    [Ej. 8888-8888]
///
///    Correo electrónico
///    [Ej. nombre@correo.com]
///
/// Cada campo debe verse como un control de entrada rectangular, de ancho
/// completo y altura cómoda. Debe tener su etiqueta arriba y el texto de
/// ejemplo dentro del recuadro. Los campos no deben verse como texto simple
/// ni como líneas subrayadas. Usa un teclado numérico para cantidad de
/// personas, un teclado telefónico para el teléfono y un teclado de correo
/// para el email.
///
/// 7. En la parte inferior, agrega un área de acciones con:
///    - Botón secundario “Volver”.
///    - Botón principal ancho, amarillo dorado, con el texto “Continuar al
/// pago”.
///
/// El botón principal debe aparecer dentro de la pantalla y ser claramente
/// visible. No lo omitas. Mantén los cuatro campos y los botones en el
/// diseño; si hace falta espacio, reduce márgenes y separaciones.
///
/// No incluyas opciones de pago en este paso. No inventes nombres de planes,
/// fechas, precios ni datos personales. No muestres etiquetas del editor como
/// “Column” o “Container”. Esta pantalla es solo un prototipo visual: no
/// agregues base de datos, API ni acciones de backend.
class DatosEventoWidget extends StatefulWidget {
  const DatosEventoWidget({super.key});

  static String routeName = 'DatosEvento';
  static String routePath = '/datosEvento';

  @override
  State<DatosEventoWidget> createState() => _DatosEventoWidgetState();
}

class _DatosEventoWidgetState extends State<DatosEventoWidget> {
  late DatosEventoModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => DatosEventoModel());
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: Color(0xFF171719),
        body: Column(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              decoration: BoxDecoration(
                shape: BoxShape.rectangle,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Padding(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(24.0, 16.0, 24.0, 16.0),
                    child: Container(
                      child: Row(
                        mainAxisSize: MainAxisSize.max,
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          FlutterFlowIconButton(
                            borderRadius: 8.0,
                            buttonSize: 40.0,
                            fillColor: Colors.transparent,
                            icon: Icon(
                              Icons.arrow_back_ios_new_rounded,
                              color: Colors.white,
                              size: 20.0,
                            ),
                            onPressed: () {
                              print('IconButton pressed ...');
                            },
                          ),
                          Text(
                            'Cócte Móvil',
                            style: FlutterFlowTheme.of(context)
                                .titleMedium
                                .override(
                                  font: GoogleFonts.interTight(
                                    fontWeight: FontWeight.bold,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .titleMedium
                                        .fontStyle,
                                  ),
                                  color: Colors.white,
                                  letterSpacing: 0.0,
                                  fontWeight: FontWeight.bold,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .titleMedium
                                      .fontStyle,
                                  lineHeight: 1.4,
                                ),
                          ),
                        ].divide(SizedBox(width: 16.0)),
                      ),
                    ),
                  ),
                  Container(
                    height: 1.0,
                    decoration: BoxDecoration(
                      color: Color(0xFF38383A),
                      shape: BoxShape.rectangle,
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              flex: 1,
              child: SingleChildScrollView(
                primary: false,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Padding(
                      padding: EdgeInsets.all(24.0),
                      child: Container(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Column(
                              mainAxisSize: MainAxisSize.min,
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Text(
                                  'Paso 2 de 3 · Datos del evento',
                                  style: FlutterFlowTheme.of(context)
                                      .labelSmall
                                      .override(
                                        font: GoogleFonts.inter(
                                          fontWeight: FontWeight.bold,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .labelSmall
                                                  .fontStyle,
                                        ),
                                        color: Color(0xFFE0D23E),
                                        letterSpacing: 0.0,
                                        fontWeight: FontWeight.bold,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .labelSmall
                                            .fontStyle,
                                        lineHeight: 1.4,
                                      ),
                                ),
                                Text(
                                  'Cuéntanos sobre tu evento',
                                  style: FlutterFlowTheme.of(context)
                                      .headlineSmall
                                      .override(
                                        font: GoogleFonts.interTight(
                                          fontWeight: FontWeight.bold,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .headlineSmall
                                                  .fontStyle,
                                        ),
                                        color: Colors.white,
                                        letterSpacing: 0.0,
                                        fontWeight: FontWeight.bold,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .headlineSmall
                                            .fontStyle,
                                      ),
                                ),
                                Text(
                                  'Completa estos datos para continuar con tu reserva.',
                                  style: FlutterFlowTheme.of(context)
                                      .bodySmall
                                      .override(
                                        font: GoogleFonts.inter(
                                          fontWeight:
                                              FlutterFlowTheme.of(context)
                                                  .bodySmall
                                                  .fontWeight,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .bodySmall
                                                  .fontStyle,
                                        ),
                                        color: Color(0xFFD9D9D9),
                                        letterSpacing: 0.0,
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .bodySmall
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .bodySmall
                                            .fontStyle,
                                        lineHeight: 1.4,
                                      ),
                                ),
                              ].divide(SizedBox(height: 4.0)),
                            ),
                            Container(
                              decoration: BoxDecoration(
                                color: Color(0xFF38383A),
                                borderRadius: BorderRadius.circular(24.0),
                                shape: BoxShape.rectangle,
                                border: Border.all(
                                  color: Color(0x33D9D9D9),
                                  width: 1.0,
                                ),
                              ),
                              child: Padding(
                                padding: EdgeInsets.all(16.0),
                                child: Container(
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment:
                                        (FFCrossAxisAlignment.center)
                                            .flutterValue,
                                    textBaseline: TextBaseline.alphabetic,
                                    children: [
                                      wrapWithModel(
                                        model: _model.summaryRowModel1,
                                        updateCallback: () =>
                                            safeSetState(() {}),
                                        child: SummaryRowWidget(
                                          icon: Icon(
                                            Icons.inventory_2_rounded,
                                            color: Color(0xFFE0D23E),
                                            size: 18.0,
                                          ),
                                          label: 'Plan seleccionado',
                                          value: 'Pendiente de seleccionar',
                                        ),
                                      ),
                                      Divider(
                                        height: 16.0,
                                        thickness: 1.0,
                                        indent: 0.0,
                                        endIndent: 0.0,
                                        color: Color(0x1AD9D9D9),
                                      ),
                                      wrapWithModel(
                                        model: _model.summaryRowModel2,
                                        updateCallback: () =>
                                            safeSetState(() {}),
                                        child: SummaryRowWidget(
                                          icon: Icon(
                                            Icons.calendar_today_rounded,
                                            color: Color(0xFFE0D23E),
                                            size: 18.0,
                                          ),
                                          label: 'Fecha seleccionada',
                                          value: 'Pendiente de seleccionar',
                                        ),
                                      ),
                                    ].divide(SizedBox(height: 16.0)),
                                  ),
                                ),
                              ),
                            ),
                            Column(
                              mainAxisSize: MainAxisSize.min,
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                wrapWithModel(
                                  model: _model.formFieldModel1,
                                  updateCallback: () => safeSetState(() {}),
                                  child: FormFieldWidget(
                                    label: 'Nombre completo',
                                    hint: 'Escribe tu nombre',
                                  ),
                                ),
                                wrapWithModel(
                                  model: _model.formFieldModel2,
                                  updateCallback: () => safeSetState(() {}),
                                  child: FormFieldWidget(
                                    label: 'Cantidad de personas',
                                    hint: 'Ej. 40',
                                  ),
                                ),
                                wrapWithModel(
                                  model: _model.formFieldModel3,
                                  updateCallback: () => safeSetState(() {}),
                                  child: FormFieldWidget(
                                    label: 'Número telefónico',
                                    hint: 'Ej. 8888-8888',
                                  ),
                                ),
                                wrapWithModel(
                                  model: _model.formFieldModel4,
                                  updateCallback: () => safeSetState(() {}),
                                  child: FormFieldWidget(
                                    label: 'Correo electrónico',
                                    hint: 'Ej. nombre@correo.com',
                                  ),
                                ),
                                Column(
                                  mainAxisSize: MainAxisSize.max,
                                  crossAxisAlignment:
                                      (FFCrossAxisAlignment.start).flutterValue,
                                  textBaseline: TextBaseline.alphabetic,
                                  children: [
                                    FFButtonWidget(
                                      onPressed: () async {
                                        context.pushNamed(
                                            PagoYRevisionWidget.routeName);
                                      },
                                      text: 'Continuar',
                                      options: FFButtonOptions(
                                        width:
                                            MediaQuery.sizeOf(context).width *
                                                0.325,
                                        height: 40.0,
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            16.0, 0.0, 16.0, 0.0),
                                        iconPadding:
                                            EdgeInsetsDirectional.fromSTEB(
                                                0.0, 0.0, 0.0, 0.0),
                                        color: Color(0xFFE0D23E),
                                        textStyle: FlutterFlowTheme.of(context)
                                            .titleSmall
                                            .override(
                                              font: GoogleFonts.interTight(
                                                fontWeight:
                                                    FlutterFlowTheme.of(context)
                                                        .titleSmall
                                                        .fontWeight,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .titleSmall
                                                        .fontStyle,
                                              ),
                                              color: Color(0xFF38383A),
                                              letterSpacing: 0.0,
                                              fontWeight:
                                                  FlutterFlowTheme.of(context)
                                                      .titleSmall
                                                      .fontWeight,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .titleSmall
                                                      .fontStyle,
                                            ),
                                        elevation: 0.0,
                                        borderRadius:
                                            BorderRadius.circular(8.0),
                                      ),
                                    ),
                                  ],
                                ),
                              ].divide(SizedBox(height: 16.0)),
                            ),
                            Container(
                              child: Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    16.0, 0.0, 16.0, 0.0),
                                child: Container(
                                  child: Container(
                                    width: 0.0,
                                    height: 0.0,
                                  ),
                                ),
                              ),
                            ),
                          ].divide(SizedBox(height: 24.0)),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
