import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class VersesRecord extends FirestoreRecord {
  VersesRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "greeting" field.
  String? _greeting;
  String get greeting => _greeting ?? '';
  bool hasGreeting() => _greeting != null;

  // "bible_verse" field.
  String? _bibleVerse;
  String get bibleVerse => _bibleVerse ?? '';
  bool hasBibleVerse() => _bibleVerse != null;

  // "verse" field.
  String? _verse;
  String get verse => _verse ?? '';
  bool hasVerse() => _verse != null;

  // "is_active" field.
  bool? _isActive;
  bool get isActive => _isActive ?? false;
  bool hasIsActive() => _isActive != null;

  // "number" field.
  int? _number;
  int get number => _number ?? 0;
  bool hasNumber() => _number != null;

  void _initializeFields() {
    _greeting = snapshotData['greeting'] as String?;
    _bibleVerse = snapshotData['bible_verse'] as String?;
    _verse = snapshotData['verse'] as String?;
    _isActive = snapshotData['is_active'] as bool?;
    _number = castToType<int>(snapshotData['number']);
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('verses');

  static Stream<VersesRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => VersesRecord.fromSnapshot(s));

  static Future<VersesRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => VersesRecord.fromSnapshot(s));

  static VersesRecord fromSnapshot(DocumentSnapshot snapshot) => VersesRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static VersesRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      VersesRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'VersesRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is VersesRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createVersesRecordData({
  String? greeting,
  String? bibleVerse,
  String? verse,
  bool? isActive,
  int? number,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'greeting': greeting,
      'bible_verse': bibleVerse,
      'verse': verse,
      'is_active': isActive,
      'number': number,
    }.withoutNulls,
  );

  return firestoreData;
}

class VersesRecordDocumentEquality implements Equality<VersesRecord> {
  const VersesRecordDocumentEquality();

  @override
  bool equals(VersesRecord? e1, VersesRecord? e2) {
    return e1?.greeting == e2?.greeting &&
        e1?.bibleVerse == e2?.bibleVerse &&
        e1?.verse == e2?.verse &&
        e1?.isActive == e2?.isActive &&
        e1?.number == e2?.number;
  }

  @override
  int hash(VersesRecord? e) => const ListEquality()
      .hash([e?.greeting, e?.bibleVerse, e?.verse, e?.isActive, e?.number]);

  @override
  bool isValidKey(Object? o) => o is VersesRecord;
}
