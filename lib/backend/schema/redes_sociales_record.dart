import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

/// Links de las redes sociales
class RedesSocialesRecord extends FirestoreRecord {
  RedesSocialesRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "RedSocial" field.
  String? _redSocial;
  String get redSocial => _redSocial ?? '';
  bool hasRedSocial() => _redSocial != null;

  // "Link" field.
  String? _link;
  String get link => _link ?? '';
  bool hasLink() => _link != null;

  void _initializeFields() {
    _redSocial = snapshotData['RedSocial'] as String?;
    _link = snapshotData['Link'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('redesSociales');

  static Stream<RedesSocialesRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => RedesSocialesRecord.fromSnapshot(s));

  static Future<RedesSocialesRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => RedesSocialesRecord.fromSnapshot(s));

  static RedesSocialesRecord fromSnapshot(DocumentSnapshot snapshot) =>
      RedesSocialesRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static RedesSocialesRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      RedesSocialesRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'RedesSocialesRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is RedesSocialesRecord && reference.path == other.reference.path;
}

Map<String, dynamic> createRedesSocialesRecordData({
  String? redSocial,
  String? link,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'RedSocial': redSocial,
      'Link': link,
    }.withoutNulls,
  );

  return firestoreData;
}

class RedesSocialesRecordDocumentEquality
    implements Equality<RedesSocialesRecord> {
  const RedesSocialesRecordDocumentEquality();

  @override
  bool equals(RedesSocialesRecord? e1, RedesSocialesRecord? e2) {
    return e1?.redSocial == e2?.redSocial && e1?.link == e2?.link;
  }

  @override
  int hash(RedesSocialesRecord? e) =>
      const ListEquality().hash([e?.redSocial, e?.link]);

  @override
  bool isValidKey(Object? o) => o is RedesSocialesRecord;
}
