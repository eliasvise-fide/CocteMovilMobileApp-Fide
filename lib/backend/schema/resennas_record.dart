import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

/// Reseñas de los clientes
class ResennasRecord extends FirestoreRecord {
  ResennasRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "Fecha" field.
  DateTime? _fecha;
  DateTime? get fecha => _fecha;
  bool hasFecha() => _fecha != null;

  // "Resenna" field.
  String? _resenna;
  String get resenna => _resenna ?? '';
  bool hasResenna() => _resenna != null;

  // "CantidadEstrellas" field.
  int? _cantidadEstrellas;
  int get cantidadEstrellas => _cantidadEstrellas ?? 0;
  bool hasCantidadEstrellas() => _cantidadEstrellas != null;

  // "User" field.
  DocumentReference? _user;
  DocumentReference? get user => _user;
  bool hasUser() => _user != null;

  void _initializeFields() {
    _fecha = snapshotData['Fecha'] as DateTime?;
    _resenna = snapshotData['Resenna'] as String?;
    _cantidadEstrellas = castToType<int>(snapshotData['CantidadEstrellas']);
    _user = snapshotData['User'] as DocumentReference?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('resennas');

  static Stream<ResennasRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => ResennasRecord.fromSnapshot(s));

  static Future<ResennasRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => ResennasRecord.fromSnapshot(s));

  static ResennasRecord fromSnapshot(DocumentSnapshot snapshot) =>
      ResennasRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static ResennasRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      ResennasRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'ResennasRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is ResennasRecord && reference.path == other.reference.path;
}

Map<String, dynamic> createResennasRecordData({
  DateTime? fecha,
  String? resenna,
  int? cantidadEstrellas,
  DocumentReference? user,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'Fecha': fecha,
      'Resenna': resenna,
      'CantidadEstrellas': cantidadEstrellas,
      'User': user,
    }.withoutNulls,
  );

  return firestoreData;
}

class ResennasRecordDocumentEquality implements Equality<ResennasRecord> {
  const ResennasRecordDocumentEquality();

  @override
  bool equals(ResennasRecord? e1, ResennasRecord? e2) {
    return e1?.fecha == e2?.fecha &&
        e1?.resenna == e2?.resenna &&
        e1?.cantidadEstrellas == e2?.cantidadEstrellas &&
        e1?.user == e2?.user;
  }

  @override
  int hash(ResennasRecord? e) => const ListEquality()
      .hash([e?.fecha, e?.resenna, e?.cantidadEstrellas, e?.user]);

  @override
  bool isValidKey(Object? o) => o is ResennasRecord;
}
