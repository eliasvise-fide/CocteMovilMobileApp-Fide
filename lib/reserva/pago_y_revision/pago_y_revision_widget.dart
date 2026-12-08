import '/backend/backend.dart';
import '/components/payment_option_widget.dart';
import '/components/summary_row2_widget.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'pago_y_revision_model.dart';
export 'pago_y_revision_model.dart';

/// Genera una pantalla móvil completa para el paso 3 de 3 de la reserva de
/// Cócte Móvil.
///
/// Todo el texto de la interfaz debe estar en español. La pantalla debe
/// permitir elegir un método de pago, revisar la reserva y confirmarla.
///
/// DISEÑO
/// Usa la paleta del prototipo:
/// - Fondo negro carbón: #171719
/// - Tarjetas gris carbón: #38383A
/// - Campos y opciones gris oscuro: #303033
/// - Acento amarillo dorado: #E0D23E
/// - Texto principal blanco: #FFFFFF
/// - Texto secundario gris claro: #D9D9D9
///
/// Mantén un diseño profesional, compacto y legible. Alinea el contenido a la
/// izquierda. Usa texto blanco sobre fondos oscuros y texto oscuro únicamente
/// sobre amarillo. No uses texto oscuro sobre tarjetas grises. No agregues
/// colores nuevos, grandes espacios vacíos ni bordes decorativos alrededor de
/// toda la pantalla.
///
/// ENCABEZADO
/// Muestra una flecha para volver y el nombre “Cócte Móvil”.
/// Indicador de progreso: “Paso 3 de 3 · Pago y revisión”
/// Título: “Elige cómo pagar”
/// Subtítulo: “Revisa los detalles y selecciona tu método de pago.”
///
/// RESUMEN DE LA RESERVA
/// Agrega una tarjeta compacta titulada “Resumen de reserva”, con filas
/// claramente separadas para:
/// - Plan
/// - Fecha del evento
/// - Nombre
/// - Cantidad de personas
/// - Correo electrónico
///
/// Muestra “Pendiente de completar” cuando un dato no esté disponible. No
/// inventes planes, fechas, precios ni datos personales. Incluye una acción
/// pequeña y visible “Editar datos”.
///
/// MÉTODO DE PAGO
/// Agrega la sección “Método de pago” y la instrucción “Selecciona una
/// opción”.
///
/// Muestra exactamente dos opciones como tarjetas seleccionables grandes, una
/// debajo de la otra:
/// 1. Icono de tarjeta, título “Tarjeta”, texto secundario “El pago se
/// coordinará cuando te contacten.”
/// 2. Icono de efectivo, título “Efectivo”, texto secundario “El pago se
/// realizará cuando te contacten.”
///
/// Cada tarjeta debe tener un control de selección tipo radio claramente
/// visible. Diseña un estado seleccionado con borde amarillo y un estado no
/// seleccionado con borde gris. No pidas número de tarjeta ni información
/// bancaria.
///
/// Debajo de las opciones, muestra esta nota en texto legible:
/// “El pago se realizará una vez que un colaborador te contacte.”
///
/// TÉRMINOS
/// Agrega una casilla de verificación visible junto al texto:
/// “Acepto los términos y condiciones del servicio.”
///
/// ACCIONES INFERIORES — OBLIGATORIAS
/// Reserva espacio en la parte inferior de la pantalla para una barra de
/// acciones siempre visible. Incluye:
/// - Botón secundario delineado “Volver”.
/// - Botón principal ancho, amarillo dorado, con texto oscuro: “Confirmar
/// reserva”.
///
/// El botón “Confirmar reserva” debe aparecer dentro de la pantalla y ser
/// claramente visible. No lo omitas. Si el contenido no cabe, permite que el
/// contenido central se desplace, pero mantén la barra de acciones visible.
///
/// No muestres campos de datos personales en esta pantalla; esos pertenecen
/// al paso anterior. No agregues precios ni detalles de pago inventados. Esto
/// es un prototipo visual: no conectes base de datos, API, procesamiento de
/// pagos ni backend.
class PagoYRevisionWidget extends StatefulWidget {
  const PagoYRevisionWidget({super.key});

  static String routeName = 'PagoYRevision';
  static String routePath = '/pagoYRevision';

  @override
  State<PagoYRevisionWidget> createState() => _PagoYRevisionWidgetState();
}

class _PagoYRevisionWidgetState extends State<PagoYRevisionWidget> {
  late PagoYRevisionModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => PagoYRevisionModel());
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    context.watch<FFAppState>();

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
              child: Padding(
                padding: EdgeInsetsDirectional.fromSTEB(16.0, 24.0, 16.0, 16.0),
                child: Container(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisSize: MainAxisSize.max,
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          FlutterFlowIconButton(
                            borderRadius: 8.0,
                            buttonSize: 40.0,
                            fillColor: Colors.transparent,
                            icon: Icon(
                              Icons.arrow_back_rounded,
                              color: Colors.white,
                              size: 24.0,
                            ),
                            onPressed: () async {
                              context.pushNamed(DatosEventoWidget.routeName);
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
                        ].divide(SizedBox(width: 8.0)),
                      ),
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text(
                            'Paso 3 de 3 · Pago y revisión',
                            style: FlutterFlowTheme.of(context)
                                .labelSmall
                                .override(
                                  font: GoogleFonts.inter(
                                    fontWeight: FontWeight.bold,
                                    fontStyle: FlutterFlowTheme.of(context)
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
                            'Elige cómo pagar',
                            style: FlutterFlowTheme.of(context)
                                .headlineSmall
                                .override(
                                  font: GoogleFonts.interTight(
                                    fontWeight: FontWeight.bold,
                                    fontStyle: FlutterFlowTheme.of(context)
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
                            'Revisa los detalles y selecciona tu método de pago.',
                            style:
                                FlutterFlowTheme.of(context).bodySmall.override(
                                      font: GoogleFonts.inter(
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .bodySmall
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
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
                    ].divide(SizedBox(height: 16.0)),
                  ),
                ),
              ),
            ),
            Expanded(
              flex: 1,
              child: Container(
                child: SingleChildScrollView(
                  primary: false,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Padding(
                        padding: EdgeInsets.all(16.0),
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
                                  Row(
                                    mainAxisSize: MainAxisSize.max,
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      Text(
                                        'Resumen de reserva',
                                        style: FlutterFlowTheme.of(context)
                                            .titleSmall
                                            .override(
                                              font: GoogleFonts.interTight(
                                                fontWeight: FontWeight.w600,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .titleSmall
                                                        .fontStyle,
                                              ),
                                              color: Colors.white,
                                              letterSpacing: 0.0,
                                              fontWeight: FontWeight.w600,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .titleSmall
                                                      .fontStyle,
                                            ),
                                      ),
                                    ],
                                  ),
                                  Container(
                                    decoration: BoxDecoration(
                                      color: Color(0xFF38383A),
                                      borderRadius: BorderRadius.circular(24.0),
                                      shape: BoxShape.rectangle,
                                      border: Border.all(
                                        color: Color(0xFF303033),
                                        width: 1.0,
                                      ),
                                    ),
                                    child: Padding(
                                      padding: EdgeInsets.all(24.0),
                                      child: Container(
                                        child: Column(
                                          mainAxisSize: MainAxisSize.min,
                                          mainAxisAlignment:
                                              MainAxisAlignment.start,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.center,
                                          children: [
                                            wrapWithModel(
                                              model: _model.summaryRowModel1,
                                              updateCallback: () =>
                                                  safeSetState(() {}),
                                              child: SummaryRow2Widget(
                                                label: 'Plan',
                                                value: FFAppState().tipoEvento,
                                              ),
                                            ),
                                            Divider(
                                              height: 16.0,
                                              thickness: 1.0,
                                              indent: 0.0,
                                              endIndent: 0.0,
                                              color: Color(0xFF303033),
                                            ),
                                            wrapWithModel(
                                              model: _model.summaryRowModel2,
                                              updateCallback: () =>
                                                  safeSetState(() {}),
                                              child: SummaryRow2Widget(
                                                label: 'Fecha del evento',
                                                value: dateTimeFormat("yMMMd",
                                                    FFAppState().fechaEvento),
                                              ),
                                            ),
                                            Divider(
                                              height: 16.0,
                                              thickness: 1.0,
                                              indent: 0.0,
                                              endIndent: 0.0,
                                              color: Color(0xFF303033),
                                            ),
                                            wrapWithModel(
                                              model: _model.summaryRowModel3,
                                              updateCallback: () =>
                                                  safeSetState(() {}),
                                              child: SummaryRow2Widget(
                                                label: 'Nombre',
                                                value:
                                                    FFAppState().nombrecompleto,
                                              ),
                                            ),
                                            Divider(
                                              height: 16.0,
                                              thickness: 1.0,
                                              indent: 0.0,
                                              endIndent: 0.0,
                                              color: Color(0xFF303033),
                                            ),
                                            wrapWithModel(
                                              model: _model.summaryRowModel4,
                                              updateCallback: () =>
                                                  safeSetState(() {}),
                                              child: SummaryRow2Widget(
                                                label: 'Cantidad de personas',
                                                value: FFAppState()
                                                    .cantidadpersonas
                                                    .toString(),
                                              ),
                                            ),
                                            Divider(
                                              height: 16.0,
                                              thickness: 1.0,
                                              indent: 0.0,
                                              endIndent: 0.0,
                                              color: Color(0xFF303033),
                                            ),
                                            wrapWithModel(
                                              model: _model.summaryRowModel5,
                                              updateCallback: () =>
                                                  safeSetState(() {}),
                                              child: SummaryRow2Widget(
                                                label: 'Correo electrónico',
                                                value: FFAppState().correo,
                                              ),
                                            ),
                                            Divider(
                                              height: 16.0,
                                              thickness: 1.0,
                                              indent: 0.0,
                                              endIndent: 0.0,
                                              color: Color(0xFF303033),
                                            ),
                                            wrapWithModel(
                                              model: _model.summaryRowModel6,
                                              updateCallback: () =>
                                                  safeSetState(() {}),
                                              child: SummaryRow2Widget(
                                                label: 'Descripción',
                                                value: FFAppState().descripcion,
                                              ),
                                            ),
                                          ].divide(SizedBox(height: 16.0)),
                                        ),
                                      ),
                                    ),
                                  ),
                                ].divide(SizedBox(height: 8.0)),
                              ),
                              Column(
                                mainAxisSize: MainAxisSize.min,
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Column(
                                    mainAxisSize: MainAxisSize.min,
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      Text(
                                        'Método de pago',
                                        style: FlutterFlowTheme.of(context)
                                            .titleSmall
                                            .override(
                                              font: GoogleFonts.interTight(
                                                fontWeight: FontWeight.w600,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .titleSmall
                                                        .fontStyle,
                                              ),
                                              color: Colors.white,
                                              letterSpacing: 0.0,
                                              fontWeight: FontWeight.w600,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .titleSmall
                                                      .fontStyle,
                                            ),
                                      ),
                                      Text(
                                        'Selecciona una opción',
                                        style: FlutterFlowTheme.of(context)
                                            .labelSmall
                                            .override(
                                              font: GoogleFonts.inter(
                                                fontWeight:
                                                    FlutterFlowTheme.of(context)
                                                        .labelSmall
                                                        .fontWeight,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .labelSmall
                                                        .fontStyle,
                                              ),
                                              color: Color(0xFFD9D9D9),
                                              letterSpacing: 0.0,
                                              fontWeight:
                                                  FlutterFlowTheme.of(context)
                                                      .labelSmall
                                                      .fontWeight,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .labelSmall
                                                      .fontStyle,
                                              lineHeight: 1.4,
                                            ),
                                      ),
                                    ].divide(SizedBox(height: 4.0)),
                                  ),
                                  InkWell(
                                    splashColor: Colors.transparent,
                                    focusColor: Colors.transparent,
                                    hoverColor: Colors.transparent,
                                    highlightColor: Colors.transparent,
                                    onTap: () async {
                                      _model.selectedPayment = 'Tarjeta';
                                      safeSetState(() {});
                                    },
                                    child: wrapWithModel(
                                      model: _model.paymentOptionModel1,
                                      updateCallback: () => safeSetState(() {}),
                                      child: PaymentOptionWidget(
                                        icon: Icon(
                                          Icons.credit_card_rounded,
                                          color: FlutterFlowTheme.of(context)
                                              .primaryText,
                                          size: 24.0,
                                        ),
                                        selected:
                                            _model.selectedPayment == 'Tarjeta',
                                        title: 'Tarjeta',
                                        subtitle:
                                            'El pago se coordinará cuando te contacten.',
                                      ),
                                    ),
                                  ),
                                  InkWell(
                                    splashColor: Colors.transparent,
                                    focusColor: Colors.transparent,
                                    hoverColor: Colors.transparent,
                                    highlightColor: Colors.transparent,
                                    onTap: () async {
                                      _model.selectedPayment = 'Efectivo';
                                      safeSetState(() {});
                                    },
                                    child: wrapWithModel(
                                      model: _model.paymentOptionModel2,
                                      updateCallback: () => safeSetState(() {}),
                                      child: PaymentOptionWidget(
                                        icon: Icon(
                                          Icons.payments_rounded,
                                          color: FlutterFlowTheme.of(context)
                                              .primaryText,
                                          size: 24.0,
                                        ),
                                        selected: _model.selectedPayment ==
                                            'Efectivo',
                                        title: 'Efectivo',
                                        subtitle:
                                            'El pago se realizará cuando te contacten.',
                                      ),
                                    ),
                                  ),
                                  Container(
                                    child: Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          0.0, 8.0, 0.0, 8.0),
                                      child: Container(
                                        child: Text(
                                          'El pago se realizará una vez que un colaborador te contacte.',
                                          style: FlutterFlowTheme.of(context)
                                              .bodySmall
                                              .override(
                                                font: GoogleFonts.inter(
                                                  fontWeight:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodySmall
                                                          .fontWeight,
                                                  fontStyle: FontStyle.italic,
                                                ),
                                                color: Color(0xFFD9D9D9),
                                                letterSpacing: 0.0,
                                                fontWeight:
                                                    FlutterFlowTheme.of(context)
                                                        .bodySmall
                                                        .fontWeight,
                                                fontStyle: FontStyle.italic,
                                                lineHeight: 1.4,
                                              ),
                                        ),
                                      ),
                                    ),
                                  ),
                                  Column(
                                    mainAxisSize: MainAxisSize.max,
                                    crossAxisAlignment:
                                        (FFCrossAxisAlignment.start)
                                            .flutterValue,
                                    textBaseline: TextBaseline.alphabetic,
                                    children: [
                                      FFButtonWidget(
                                        onPressed: () async {
                                          await ReservaRecord.collection
                                              .doc()
                                              .set(createReservaRecordData(
                                                tipoEvento:
                                                    FFAppState().tipoEvento,
                                                fechaEvento:
                                                    FFAppState().fechaEvento,
                                                nombreCompleto:
                                                    FFAppState().nombrecompleto,
                                                cantidadPersonas: FFAppState()
                                                    .cantidadpersonas,
                                                numeroTelefono:
                                                    FFAppState().numerotelefono,
                                                correo: FFAppState().correo,
                                                descripcion:
                                                    FFAppState().descripcion,
                                                tipoPago:
                                                    _model.selectedPayment,
                                              ));
                                          await showDialog(
                                            context: context,
                                            builder: (alertDialogContext) {
                                              return AlertDialog(
                                                title: Text('Éxito'),
                                                content:
                                                    Text('Reserva Registrada'),
                                                actions: [
                                                  TextButton(
                                                    onPressed: () =>
                                                        Navigator.pop(
                                                            alertDialogContext),
                                                    child: Text('Ok'),
                                                  ),
                                                ],
                                              );
                                            },
                                          );
                                          FFAppState().tipoEvento = '';
                                          FFAppState().fechaEvento = null;
                                          FFAppState().nombrecompleto = '';
                                          FFAppState().cantidadpersonas = 0;
                                          FFAppState().numerotelefono = 0;
                                          FFAppState().correo = '';
                                          FFAppState().tipoPago = '';
                                          FFAppState().descripcion = '';
                                          safeSetState(() {});
                                          _model.selectedPayment = null;
                                          safeSetState(() {});

                                          context.pushNamed(
                                              HomeUserWidget.routeName);
                                        },
                                        text: 'Completar',
                                        options: FFButtonOptions(
                                          width:
                                              MediaQuery.sizeOf(context).width *
                                                  0.325,
                                          height: 40.0,
                                          padding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                  16.0, 0.0, 16.0, 0.0),
                                          iconPadding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                  0.0, 0.0, 0.0, 0.0),
                                          color: Color(0xFFE0D23E),
                                          textStyle: FlutterFlowTheme.of(
                                                  context)
                                              .titleSmall
                                              .override(
                                                font: GoogleFonts.interTight(
                                                  fontWeight:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .titleSmall
                                                          .fontWeight,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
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
                            ].divide(SizedBox(height: 24.0)),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Container(
              decoration: BoxDecoration(
                color: Color(0xFF171719),
                shape: BoxShape.rectangle,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Container(
                    height: 1.0,
                    decoration: BoxDecoration(
                      color: Color(0xFF38383A),
                      shape: BoxShape.rectangle,
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.all(24.0),
                    child: Container(
                      child: Container(
                        width: 0.0,
                        height: 0.0,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
