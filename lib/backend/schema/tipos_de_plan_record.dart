import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class TiposDePlanRecord extends FirestoreRecord {
  TiposDePlanRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "Tipo" field.
  String? _tipo;
  String get tipo => _tipo ?? '';
  bool hasTipo() => _tipo != null;

  // "Activo" field.
  bool? _activo;
  bool get activo => _activo ?? false;
  bool hasActivo() => _activo != null;

  void _initializeFields() {
    _tipo = snapshotData['Tipo'] as String?;
    _activo = snapshotData['Activo'] as bool?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('TiposDePlan');

  static Stream<TiposDePlanRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => TiposDePlanRecord.fromSnapshot(s));

  static Future<TiposDePlanRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => TiposDePlanRecord.fromSnapshot(s));

  static TiposDePlanRecord fromSnapshot(DocumentSnapshot snapshot) =>
      TiposDePlanRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static TiposDePlanRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      TiposDePlanRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'TiposDePlanRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is TiposDePlanRecord && reference.path == other.reference.path;
}

Map<String, dynamic> createTiposDePlanRecordData({
  String? tipo,
  bool? activo,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'Tipo': tipo,
      'Activo': activo,
    }.withoutNulls,
  );

  return firestoreData;
}

class TiposDePlanRecordDocumentEquality implements Equality<TiposDePlanRecord> {
  const TiposDePlanRecordDocumentEquality();

  @override
  bool equals(TiposDePlanRecord? e1, TiposDePlanRecord? e2) {
    return e1?.tipo == e2?.tipo && e1?.activo == e2?.activo;
  }

  @override
  int hash(TiposDePlanRecord? e) =>
      const ListEquality().hash([e?.tipo, e?.activo]);

  @override
  bool isValidKey(Object? o) => o is TiposDePlanRecord;
}
