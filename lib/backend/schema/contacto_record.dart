import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

/// Solicitudes de cotizacion o contacto de los clientes
class ContactoRecord extends FirestoreRecord {
  ContactoRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "Nombre" field.
  String? _nombre;
  String get nombre => _nombre ?? '';
  bool hasNombre() => _nombre != null;

  // "Comentario" field.
  String? _comentario;
  String get comentario => _comentario ?? '';
  bool hasComentario() => _comentario != null;

  // "CorreoElectronico" field.
  String? _correoElectronico;
  String get correoElectronico => _correoElectronico ?? '';
  bool hasCorreoElectronico() => _correoElectronico != null;

  // "AceptaTerminosYCondiciones" field.
  bool? _aceptaTerminosYCondiciones;
  bool get aceptaTerminosYCondiciones => _aceptaTerminosYCondiciones ?? false;
  bool hasAceptaTerminosYCondiciones() => _aceptaTerminosYCondiciones != null;

  // "AceptaUsoDeDatos" field.
  bool? _aceptaUsoDeDatos;
  bool get aceptaUsoDeDatos => _aceptaUsoDeDatos ?? false;
  bool hasAceptaUsoDeDatos() => _aceptaUsoDeDatos != null;

  // "NumeroTelefonico" field.
  int? _numeroTelefonico;
  int get numeroTelefonico => _numeroTelefonico ?? 0;
  bool hasNumeroTelefonico() => _numeroTelefonico != null;

  // "fecha" field.
  DateTime? _fecha;
  DateTime? get fecha => _fecha;
  bool hasFecha() => _fecha != null;

  // "Atendido" field.
  bool? _atendido;
  bool get atendido => _atendido ?? false;
  bool hasAtendido() => _atendido != null;

  void _initializeFields() {
    _nombre = snapshotData['Nombre'] as String?;
    _comentario = snapshotData['Comentario'] as String?;
    _correoElectronico = snapshotData['CorreoElectronico'] as String?;
    _aceptaTerminosYCondiciones =
        snapshotData['AceptaTerminosYCondiciones'] as bool?;
    _aceptaUsoDeDatos = snapshotData['AceptaUsoDeDatos'] as bool?;
    _numeroTelefonico = castToType<int>(snapshotData['NumeroTelefonico']);
    _fecha = snapshotData['fecha'] as DateTime?;
    _atendido = snapshotData['Atendido'] as bool?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('contacto');

  static Stream<ContactoRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => ContactoRecord.fromSnapshot(s));

  static Future<ContactoRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => ContactoRecord.fromSnapshot(s));

  static ContactoRecord fromSnapshot(DocumentSnapshot snapshot) =>
      ContactoRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static ContactoRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      ContactoRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'ContactoRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is ContactoRecord && reference.path == other.reference.path;
}

Map<String, dynamic> createContactoRecordData({
  String? nombre,
  String? comentario,
  String? correoElectronico,
  bool? aceptaTerminosYCondiciones,
  bool? aceptaUsoDeDatos,
  int? numeroTelefonico,
  DateTime? fecha,
  bool? atendido,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'Nombre': nombre,
      'Comentario': comentario,
      'CorreoElectronico': correoElectronico,
      'AceptaTerminosYCondiciones': aceptaTerminosYCondiciones,
      'AceptaUsoDeDatos': aceptaUsoDeDatos,
      'NumeroTelefonico': numeroTelefonico,
      'fecha': fecha,
      'Atendido': atendido,
    }.withoutNulls,
  );

  return firestoreData;
}

class ContactoRecordDocumentEquality implements Equality<ContactoRecord> {
  const ContactoRecordDocumentEquality();

  @override
  bool equals(ContactoRecord? e1, ContactoRecord? e2) {
    return e1?.nombre == e2?.nombre &&
        e1?.comentario == e2?.comentario &&
        e1?.correoElectronico == e2?.correoElectronico &&
        e1?.aceptaTerminosYCondiciones == e2?.aceptaTerminosYCondiciones &&
        e1?.aceptaUsoDeDatos == e2?.aceptaUsoDeDatos &&
        e1?.numeroTelefonico == e2?.numeroTelefonico &&
        e1?.fecha == e2?.fecha &&
        e1?.atendido == e2?.atendido;
  }

  @override
  int hash(ContactoRecord? e) => const ListEquality().hash([
        e?.nombre,
        e?.comentario,
        e?.correoElectronico,
        e?.aceptaTerminosYCondiciones,
        e?.aceptaUsoDeDatos,
        e?.numeroTelefonico,
        e?.fecha,
        e?.atendido
      ]);

  @override
  bool isValidKey(Object? o) => o is ContactoRecord;
}
