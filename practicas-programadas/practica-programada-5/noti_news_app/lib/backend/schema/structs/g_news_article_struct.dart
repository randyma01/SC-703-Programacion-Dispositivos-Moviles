// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart' hide Type;

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

/// Struct GNewsArticle
class GNewsArticleStruct extends FFFirebaseStruct {
  GNewsArticleStruct({
    /// GNewsArticle.id
    String? id,

    /// GNewsArticle.title
    String? title,

    /// GNewsArticle.description
    String? description,

    /// GNewsArticle.content
    String? content,

    /// GNewsArticle.url
    String? url,

    /// GNewsArticle.image
    String? image,

    /// GNewsArticle.publishedAt
    String? publishedAt,

    /// GNewsArticle.lang
    String? lang,

    /// GNewsArticle.source
    GNewsSourceStruct? source,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _id = id,
        _title = title,
        _description = description,
        _content = content,
        _url = url,
        _image = image,
        _publishedAt = publishedAt,
        _lang = lang,
        _source = source,
        super(firestoreUtilData);

  // "id" field.
  String? _id;
  String get id => _id ?? '';
  set id(String? val) => _id = val;

  bool hasId() => _id != null;

  // "title" field.
  String? _title;
  String get title => _title ?? '';
  set title(String? val) => _title = val;

  bool hasTitle() => _title != null;

  // "description" field.
  String? _description;
  String get description => _description ?? '';
  set description(String? val) => _description = val;

  bool hasDescription() => _description != null;

  // "content" field.
  String? _content;
  String get content => _content ?? '';
  set content(String? val) => _content = val;

  bool hasContent() => _content != null;

  // "url" field.
  String? _url;
  String get url => _url ?? '';
  set url(String? val) => _url = val;

  bool hasUrl() => _url != null;

  // "image" field.
  String? _image;
  String get image => _image ?? '';
  set image(String? val) => _image = val;

  bool hasImage() => _image != null;

  // "publishedAt" field.
  String? _publishedAt;
  String get publishedAt => _publishedAt ?? '';
  set publishedAt(String? val) => _publishedAt = val;

  bool hasPublishedAt() => _publishedAt != null;

  // "lang" field.
  String? _lang;
  String get lang => _lang ?? '';
  set lang(String? val) => _lang = val;

  bool hasLang() => _lang != null;

  // "source" field.
  GNewsSourceStruct? _source;
  GNewsSourceStruct get source => _source ?? GNewsSourceStruct();
  set source(GNewsSourceStruct? val) => _source = val;

  void updateSource(Function(GNewsSourceStruct) updateFn) {
    updateFn(_source ??= GNewsSourceStruct());
  }

  bool hasSource() => _source != null;

  static GNewsArticleStruct fromMap(Map<String, dynamic> data) =>
      GNewsArticleStruct(
        id: data['id'] as String?,
        title: data['title'] as String?,
        description: data['description'] as String?,
        content: data['content'] as String?,
        url: data['url'] as String?,
        image: data['image'] as String?,
        publishedAt: data['publishedAt'] as String?,
        lang: data['lang'] as String?,
        source: data['source'] is GNewsSourceStruct
            ? data['source']
            : GNewsSourceStruct.maybeFromMap(data['source']),
      );

  static GNewsArticleStruct? maybeFromMap(dynamic data) => data is Map
      ? GNewsArticleStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'id': _id,
        'title': _title,
        'description': _description,
        'content': _content,
        'url': _url,
        'image': _image,
        'publishedAt': _publishedAt,
        'lang': _lang,
        'source': _source?.toMap(),
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'id': serializeParam(
          _id,
          ParamType.String,
        ),
        'title': serializeParam(
          _title,
          ParamType.String,
        ),
        'description': serializeParam(
          _description,
          ParamType.String,
        ),
        'content': serializeParam(
          _content,
          ParamType.String,
        ),
        'url': serializeParam(
          _url,
          ParamType.String,
        ),
        'image': serializeParam(
          _image,
          ParamType.String,
        ),
        'publishedAt': serializeParam(
          _publishedAt,
          ParamType.String,
        ),
        'lang': serializeParam(
          _lang,
          ParamType.String,
        ),
        'source': serializeParam(
          _source,
          ParamType.DataStruct,
        ),
      }.withoutNulls;

  static GNewsArticleStruct fromSerializableMap(Map<String, dynamic> data) =>
      GNewsArticleStruct(
        id: deserializeParam(
          data['id'],
          ParamType.String,
          false,
        ),
        title: deserializeParam(
          data['title'],
          ParamType.String,
          false,
        ),
        description: deserializeParam(
          data['description'],
          ParamType.String,
          false,
        ),
        content: deserializeParam(
          data['content'],
          ParamType.String,
          false,
        ),
        url: deserializeParam(
          data['url'],
          ParamType.String,
          false,
        ),
        image: deserializeParam(
          data['image'],
          ParamType.String,
          false,
        ),
        publishedAt: deserializeParam(
          data['publishedAt'],
          ParamType.String,
          false,
        ),
        lang: deserializeParam(
          data['lang'],
          ParamType.String,
          false,
        ),
        source: deserializeStructParam(
          data['source'],
          ParamType.DataStruct,
          false,
          structBuilder: GNewsSourceStruct.fromSerializableMap,
        ),
      );

  @override
  String toString() => 'GNewsArticleStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is GNewsArticleStruct &&
        id == other.id &&
        title == other.title &&
        description == other.description &&
        content == other.content &&
        url == other.url &&
        image == other.image &&
        publishedAt == other.publishedAt &&
        lang == other.lang &&
        source == other.source;
  }

  @override
  int get hashCode => const ListEquality().hash(
      [id, title, description, content, url, image, publishedAt, lang, source]);
}

GNewsArticleStruct createGNewsArticleStruct({
  String? id,
  String? title,
  String? description,
  String? content,
  String? url,
  String? image,
  String? publishedAt,
  String? lang,
  GNewsSourceStruct? source,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    GNewsArticleStruct(
      id: id,
      title: title,
      description: description,
      content: content,
      url: url,
      image: image,
      publishedAt: publishedAt,
      lang: lang,
      source: source ?? (clearUnsetFields ? GNewsSourceStruct() : null),
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

GNewsArticleStruct? updateGNewsArticleStruct(
  GNewsArticleStruct? gNewsArticle, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    gNewsArticle
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addGNewsArticleStructData(
  Map<String, dynamic> firestoreData,
  GNewsArticleStruct? gNewsArticle,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (gNewsArticle == null) {
    return;
  }
  if (gNewsArticle.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && gNewsArticle.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final gNewsArticleData =
      getGNewsArticleFirestoreData(gNewsArticle, forFieldValue);
  final nestedData =
      gNewsArticleData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = gNewsArticle.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getGNewsArticleFirestoreData(
  GNewsArticleStruct? gNewsArticle, [
  bool forFieldValue = false,
]) {
  if (gNewsArticle == null) {
    return {};
  }
  final firestoreData = mapToFirestore(gNewsArticle.toMap());

  // Handle nested data for "source" field.
  addGNewsSourceStructData(
    firestoreData,
    gNewsArticle.hasSource() ? gNewsArticle.source : null,
    'source',
    forFieldValue,
  );

  // Add any Firestore field values
  mapToFirestore(gNewsArticle.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getGNewsArticleListFirestoreData(
  List<GNewsArticleStruct>? gNewsArticles,
) =>
    gNewsArticles?.map((e) => getGNewsArticleFirestoreData(e, true)).toList() ??
    [];
