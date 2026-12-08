import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class PreguntasFrecuentesRecord extends FirestoreRecord {
  PreguntasFrecuentesRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "pregunta" field.
  String? _pregunta;
  String get pregunta => _pregunta ?? '';
  bool hasPregunta() => _pregunta != null;

  // "respuesta" field.
  String? _respuesta;
  String get respuesta => _respuesta ?? '';
  bool hasRespuesta() => _respuesta != null;

  // "orden" field.
  int? _orden;
  int get orden => _orden ?? 0;
  bool hasOrden() => _orden != null;

  void _initializeFields() {
    _pregunta = snapshotData['pregunta'] as String?;
    _respuesta = snapshotData['respuesta'] as String?;
    _orden = castToType<int>(snapshotData['orden']);
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('preguntasFrecuentes');

  static Stream<PreguntasFrecuentesRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => PreguntasFrecuentesRecord.fromSnapshot(s));

  static Future<PreguntasFrecuentesRecord> getDocumentOnce(
          DocumentReference ref) =>
      ref.get().then((s) => PreguntasFrecuentesRecord.fromSnapshot(s));

  static PreguntasFrecuentesRecord fromSnapshot(DocumentSnapshot snapshot) =>
      PreguntasFrecuentesRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static PreguntasFrecuentesRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      PreguntasFrecuentesRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'PreguntasFrecuentesRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is PreguntasFrecuentesRecord &&
      reference.path == other.reference.path;
}

Map<String, dynamic> createPreguntasFrecuentesRecordData({
  String? pregunta,
  String? respuesta,
  int? orden,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'pregunta': pregunta,
      'respuesta': respuesta,
      'orden': orden,
    }.withoutNulls,
  );

  return firestoreData;
}

class PreguntasFrecuentesRecordDocumentEquality
    implements Equality<PreguntasFrecuentesRecord> {
  const PreguntasFrecuentesRecordDocumentEquality();

  @override
  bool equals(PreguntasFrecuentesRecord? e1, PreguntasFrecuentesRecord? e2) {
    return e1?.pregunta == e2?.pregunta &&
        e1?.respuesta == e2?.respuesta &&
        e1?.orden == e2?.orden;
  }

  @override
  int hash(PreguntasFrecuentesRecord? e) =>
      const ListEquality().hash([e?.pregunta, e?.respuesta, e?.orden]);

  @override
  bool isValidKey(Object? o) => o is PreguntasFrecuentesRecord;
}
