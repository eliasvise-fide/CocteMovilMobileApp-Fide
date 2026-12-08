import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

/// Planes disponibles
class PlanesRecord extends FirestoreRecord {
  PlanesRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "PlanNombre" field.
  String? _planNombre;
  String get planNombre => _planNombre ?? '';
  bool hasPlanNombre() => _planNombre != null;

  // "Precio" field.
  double? _precio;
  double get precio => _precio ?? 0.0;
  bool hasPrecio() => _precio != null;

  // "Horas" field.
  double? _horas;
  double get horas => _horas ?? 0.0;
  bool hasHoras() => _horas != null;

  // "TipoPlan" field.
  DocumentReference? _tipoPlan;
  DocumentReference? get tipoPlan => _tipoPlan;
  bool hasTipoPlan() => _tipoPlan != null;

  // "Descripcion" field.
  String? _descripcion;
  String get descripcion => _descripcion ?? '';
  bool hasDescripcion() => _descripcion != null;

  void _initializeFields() {
    _planNombre = snapshotData['PlanNombre'] as String?;
    _precio = castToType<double>(snapshotData['Precio']);
    _horas = castToType<double>(snapshotData['Horas']);
    _tipoPlan = snapshotData['TipoPlan'] as DocumentReference?;
    _descripcion = snapshotData['Descripcion'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('Planes');

  static Stream<PlanesRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => PlanesRecord.fromSnapshot(s));

  static Future<PlanesRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => PlanesRecord.fromSnapshot(s));

  static PlanesRecord fromSnapshot(DocumentSnapshot snapshot) => PlanesRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static PlanesRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      PlanesRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'PlanesRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is PlanesRecord && reference.path == other.reference.path;
}

Map<String, dynamic> createPlanesRecordData({
  String? planNombre,
  double? precio,
  double? horas,
  DocumentReference? tipoPlan,
  String? descripcion,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'PlanNombre': planNombre,
      'Precio': precio,
      'Horas': horas,
      'TipoPlan': tipoPlan,
      'Descripcion': descripcion,
    }.withoutNulls,
  );

  return firestoreData;
}

class PlanesRecordDocumentEquality implements Equality<PlanesRecord> {
  const PlanesRecordDocumentEquality();

  @override
  bool equals(PlanesRecord? e1, PlanesRecord? e2) {
    return e1?.planNombre == e2?.planNombre &&
        e1?.precio == e2?.precio &&
        e1?.horas == e2?.horas &&
        e1?.tipoPlan == e2?.tipoPlan &&
        e1?.descripcion == e2?.descripcion;
  }

  @override
  int hash(PlanesRecord? e) => const ListEquality()
      .hash([e?.planNombre, e?.precio, e?.horas, e?.tipoPlan, e?.descripcion]);

  @override
  bool isValidKey(Object? o) => o is PlanesRecord;
}
