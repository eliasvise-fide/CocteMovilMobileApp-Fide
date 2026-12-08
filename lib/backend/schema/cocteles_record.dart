import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

/// Coleccion de cocteles disponibles
class CoctelesRecord extends FirestoreRecord {
  CoctelesRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "Nombre" field.
  String? _nombre;
  String get nombre => _nombre ?? '';
  bool hasNombre() => _nombre != null;

  // "Descripcion" field.
  String? _descripcion;
  String get descripcion => _descripcion ?? '';
  bool hasDescripcion() => _descripcion != null;

  // "Ingredientes" field.
  String? _ingredientes;
  String get ingredientes => _ingredientes ?? '';
  bool hasIngredientes() => _ingredientes != null;

  // "imagenUrl" field.
  String? _imagenUrl;
  String get imagenUrl => _imagenUrl ?? '';
  bool hasImagenUrl() => _imagenUrl != null;

  void _initializeFields() {
    _nombre = snapshotData['Nombre'] as String?;
    _descripcion = snapshotData['Descripcion'] as String?;
    _ingredientes = snapshotData['Ingredientes'] as String?;
    _imagenUrl = snapshotData['imagenUrl'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('cocteles');

  static Stream<CoctelesRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => CoctelesRecord.fromSnapshot(s));

  static Future<CoctelesRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => CoctelesRecord.fromSnapshot(s));

  static CoctelesRecord fromSnapshot(DocumentSnapshot snapshot) =>
      CoctelesRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static CoctelesRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      CoctelesRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'CoctelesRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is CoctelesRecord && reference.path == other.reference.path;
}

Map<String, dynamic> createCoctelesRecordData({
  String? nombre,
  String? descripcion,
  String? ingredientes,
  String? imagenUrl,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'Nombre': nombre,
      'Descripcion': descripcion,
      'Ingredientes': ingredientes,
      'imagenUrl': imagenUrl,
    }.withoutNulls,
  );

  return firestoreData;
}

class CoctelesRecordDocumentEquality implements Equality<CoctelesRecord> {
  const CoctelesRecordDocumentEquality();

  @override
  bool equals(CoctelesRecord? e1, CoctelesRecord? e2) {
    return e1?.nombre == e2?.nombre &&
        e1?.descripcion == e2?.descripcion &&
        e1?.ingredientes == e2?.ingredientes &&
        e1?.imagenUrl == e2?.imagenUrl;
  }

  @override
  int hash(CoctelesRecord? e) => const ListEquality()
      .hash([e?.nombre, e?.descripcion, e?.ingredientes, e?.imagenUrl]);

  @override
  bool isValidKey(Object? o) => o is CoctelesRecord;
}
