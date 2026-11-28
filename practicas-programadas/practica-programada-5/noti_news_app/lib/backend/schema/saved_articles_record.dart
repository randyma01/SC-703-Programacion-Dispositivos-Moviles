import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

/// Collection saved_articles
class SavedArticlesRecord extends FirestoreRecord {
  SavedArticlesRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "article_id" field.
  String? _articleId;
  String get articleId => _articleId ?? '';
  bool hasArticleId() => _articleId != null;

  // "title" field.
  String? _title;
  String get title => _title ?? '';
  bool hasTitle() => _title != null;

  // "description" field.
  String? _description;
  String get description => _description ?? '';
  bool hasDescription() => _description != null;

  // "content" field.
  String? _content;
  String get content => _content ?? '';
  bool hasContent() => _content != null;

  // "url" field.
  String? _url;
  String get url => _url ?? '';
  bool hasUrl() => _url != null;

  // "image" field.
  String? _image;
  String get image => _image ?? '';
  bool hasImage() => _image != null;

  // "published_at" field.
  String? _publishedAt;
  String get publishedAt => _publishedAt ?? '';
  bool hasPublishedAt() => _publishedAt != null;

  // "source_name" field.
  String? _sourceName;
  String get sourceName => _sourceName ?? '';
  bool hasSourceName() => _sourceName != null;

  // "category" field.
  String? _category;
  String get category => _category ?? '';
  bool hasCategory() => _category != null;

  // "saved_at" field.
  DateTime? _savedAt;
  DateTime? get savedAt => _savedAt;
  bool hasSavedAt() => _savedAt != null;

  // "user_ref" field.
  DocumentReference? _userRef;
  DocumentReference? get userRef => _userRef;
  bool hasUserRef() => _userRef != null;

  void _initializeFields() {
    _articleId = snapshotData['article_id'] as String?;
    _title = snapshotData['title'] as String?;
    _description = snapshotData['description'] as String?;
    _content = snapshotData['content'] as String?;
    _url = snapshotData['url'] as String?;
    _image = snapshotData['image'] as String?;
    _publishedAt = snapshotData['published_at'] as String?;
    _sourceName = snapshotData['source_name'] as String?;
    _category = snapshotData['category'] as String?;
    _savedAt = snapshotData['saved_at'] as DateTime?;
    _userRef = snapshotData['user_ref'] as DocumentReference?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('saved_articles');

  static Stream<SavedArticlesRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => SavedArticlesRecord.fromSnapshot(s));

  static Future<SavedArticlesRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => SavedArticlesRecord.fromSnapshot(s));

  static SavedArticlesRecord fromSnapshot(DocumentSnapshot snapshot) =>
      SavedArticlesRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static SavedArticlesRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      SavedArticlesRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'SavedArticlesRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is SavedArticlesRecord && reference.path == other.reference.path;
}

Map<String, dynamic> createSavedArticlesRecordData({
  String? articleId,
  String? title,
  String? description,
  String? content,
  String? url,
  String? image,
  String? publishedAt,
  String? sourceName,
  String? category,
  DateTime? savedAt,
  DocumentReference? userRef,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'article_id': articleId,
      'title': title,
      'description': description,
      'content': content,
      'url': url,
      'image': image,
      'published_at': publishedAt,
      'source_name': sourceName,
      'category': category,
      'saved_at': savedAt,
      'user_ref': userRef,
    }.withoutNulls,
  );

  return firestoreData;
}

class SavedArticlesRecordDocumentEquality
    implements Equality<SavedArticlesRecord> {
  const SavedArticlesRecordDocumentEquality();

  @override
  bool equals(SavedArticlesRecord? e1, SavedArticlesRecord? e2) {
    return e1?.articleId == e2?.articleId &&
        e1?.title == e2?.title &&
        e1?.description == e2?.description &&
        e1?.content == e2?.content &&
        e1?.url == e2?.url &&
        e1?.image == e2?.image &&
        e1?.publishedAt == e2?.publishedAt &&
        e1?.sourceName == e2?.sourceName &&
        e1?.category == e2?.category &&
        e1?.savedAt == e2?.savedAt &&
        e1?.userRef == e2?.userRef;
  }

  @override
  int hash(SavedArticlesRecord? e) => const ListEquality().hash([
        e?.articleId,
        e?.title,
        e?.description,
        e?.content,
        e?.url,
        e?.image,
        e?.publishedAt,
        e?.sourceName,
        e?.category,
        e?.savedAt,
        e?.userRef
      ]);

  @override
  bool isValidKey(Object? o) => o is SavedArticlesRecord;
}
