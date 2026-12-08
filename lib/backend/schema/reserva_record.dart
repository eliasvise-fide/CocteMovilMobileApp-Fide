import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class ReservaRecord extends FirestoreRecord {
  ReservaRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "tipoEvento" field.
  String? _tipoEvento;
  String get tipoEvento => _tipoEvento ?? '';
  bool hasTipoEvento() => _tipoEvento != null;

  // "fechaEvento" field.
  DateTime? _fechaEvento;
  DateTime? get fechaEvento => _fechaEvento;
  bool hasFechaEvento() => _fechaEvento != null;

  // "nombreCompleto" field.
  String? _nombreCompleto;
  String get nombreCompleto => _nombreCompleto ?? '';
  bool hasNombreCompleto() => _nombreCompleto != null;

  // "cantidadPersonas" field.
  int? _cantidadPersonas;
  int get cantidadPersonas => _cantidadPersonas ?? 0;
  bool hasCantidadPersonas() => _cantidadPersonas != null;

  // "numeroTelefono" field.
  int? _numeroTelefono;
  int get numeroTelefono => _numeroTelefono ?? 0;
  bool hasNumeroTelefono() => _numeroTelefono != null;

  // "correo" field.
  String? _correo;
  String get correo => _correo ?? '';
  bool hasCorreo() => _correo != null;

  // "descripcion" field.
  String? _descripcion;
  String get descripcion => _descripcion ?? '';
  bool hasDescripcion() => _descripcion != null;

  // "tipoPago" field.
  String? _tipoPago;
  String get tipoPago => _tipoPago ?? '';
  bool hasTipoPago() => _tipoPago != null;

  void _initializeFields() {
    _tipoEvento = snapshotData['tipoEvento'] as String?;
    _fechaEvento = snapshotData['fechaEvento'] as DateTime?;
    _nombreCompleto = snapshotData['nombreCompleto'] as String?;
    _cantidadPersonas = castToType<int>(snapshotData['cantidadPersonas']);
    _numeroTelefono = castToType<int>(snapshotData['numeroTelefono']);
    _correo = snapshotData['correo'] as String?;
    _descripcion = snapshotData['descripcion'] as String?;
    _tipoPago = snapshotData['tipoPago'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('reserva');

  static Stream<ReservaRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => ReservaRecord.fromSnapshot(s));

  static Future<ReservaRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => ReservaRecord.fromSnapshot(s));

  static ReservaRecord fromSnapshot(DocumentSnapshot snapshot) =>
      ReservaRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static ReservaRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      ReservaRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'ReservaRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is ReservaRecord && reference.path == other.reference.path;
}

Map<String, dynamic> createReservaRecordData({
  String? tipoEvento,
  DateTime? fechaEvento,
  String? nombreCompleto,
  int? cantidadPersonas,
  int? numeroTelefono,
  String? correo,
  String? descripcion,
  String? tipoPago,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'tipoEvento': tipoEvento,
      'fechaEvento': fechaEvento,
      'nombreCompleto': nombreCompleto,
      'cantidadPersonas': cantidadPersonas,
      'numeroTelefono': numeroTelefono,
      'correo': correo,
      'descripcion': descripcion,
      'tipoPago': tipoPago,
    }.withoutNulls,
  );

  return firestoreData;
}

class ReservaRecordDocumentEquality implements Equality<ReservaRecord> {
  const ReservaRecordDocumentEquality();

  @override
  bool equals(ReservaRecord? e1, ReservaRecord? e2) {
    return e1?.tipoEvento == e2?.tipoEvento &&
        e1?.fechaEvento == e2?.fechaEvento &&
        e1?.nombreCompleto == e2?.nombreCompleto &&
        e1?.cantidadPersonas == e2?.cantidadPersonas &&
        e1?.numeroTelefono == e2?.numeroTelefono &&
        e1?.correo == e2?.correo &&
        e1?.descripcion == e2?.descripcion &&
        e1?.tipoPago == e2?.tipoPago;
  }

  @override
  int hash(ReservaRecord? e) => const ListEquality().hash([
        e?.tipoEvento,
        e?.fechaEvento,
        e?.nombreCompleto,
        e?.cantidadPersonas,
        e?.numeroTelefono,
        e?.correo,
        e?.descripcion,
        e?.tipoPago
      ]);

  @override
  bool isValidKey(Object? o) => o is ReservaRecord;
}
