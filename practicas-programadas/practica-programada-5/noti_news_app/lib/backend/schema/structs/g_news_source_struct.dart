// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart' hide Type;

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

/// Struct GNewsSource
class GNewsSourceStruct extends FFFirebaseStruct {
  GNewsSourceStruct({
    /// GNewsSource.id
    String? id,

    /// GNewsSource.name
    String? name,

    /// GNewsSource.url
    String? url,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _id = id,
        _name = name,
        _url = url,
        super(firestoreUtilData);

  // "id" field.
  String? _id;
  String get id => _id ?? '';
  set id(String? val) => _id = val;

  bool hasId() => _id != null;

  // "name" field.
  String? _name;
  String get name => _name ?? '';
  set name(String? val) => _name = val;

  bool hasName() => _name != null;

  // "url" field.
  String? _url;
  String get url => _url ?? '';
  set url(String? val) => _url = val;

  bool hasUrl() => _url != null;

  static GNewsSourceStruct fromMap(Map<String, dynamic> data) =>
      GNewsSourceStruct(
        id: data['id'] as String?,
        name: data['name'] as String?,
        url: data['url'] as String?,
      );

  static GNewsSourceStruct? maybeFromMap(dynamic data) => data is Map
      ? GNewsSourceStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'id': _id,
        'name': _name,
        'url': _url,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'id': serializeParam(
          _id,
          ParamType.String,
        ),
        'name': serializeParam(
          _name,
          ParamType.String,
        ),
        'url': serializeParam(
          _url,
          ParamType.String,
        ),
      }.withoutNulls;

  static GNewsSourceStruct fromSerializableMap(Map<String, dynamic> data) =>
      GNewsSourceStruct(
        id: deserializeParam(
          data['id'],
          ParamType.String,
          false,
        ),
        name: deserializeParam(
          data['name'],
          ParamType.String,
          false,
        ),
        url: deserializeParam(
          data['url'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'GNewsSourceStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is GNewsSourceStruct &&
        id == other.id &&
        name == other.name &&
        url == other.url;
  }

  @override
  int get hashCode => const ListEquality().hash([id, name, url]);
}

GNewsSourceStruct createGNewsSourceStruct({
  String? id,
  String? name,
  String? url,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    GNewsSourceStruct(
      id: id,
      name: name,
      url: url,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

GNewsSourceStruct? updateGNewsSourceStruct(
  GNewsSourceStruct? gNewsSource, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    gNewsSource
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addGNewsSourceStructData(
  Map<String, dynamic> firestoreData,
  GNewsSourceStruct? gNewsSource,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (gNewsSource == null) {
    return;
  }
  if (gNewsSource.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && gNewsSource.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final gNewsSourceData =
      getGNewsSourceFirestoreData(gNewsSource, forFieldValue);
  final nestedData =
      gNewsSourceData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = gNewsSource.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getGNewsSourceFirestoreData(
  GNewsSourceStruct? gNewsSource, [
  bool forFieldValue = false,
]) {
  if (gNewsSource == null) {
    return {};
  }
  final firestoreData = mapToFirestore(gNewsSource.toMap());

  // Add any Firestore field values
  mapToFirestore(gNewsSource.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getGNewsSourceListFirestoreData(
  List<GNewsSourceStruct>? gNewsSources,
) =>
    gNewsSources?.map((e) => getGNewsSourceFirestoreData(e, true)).toList() ??
    [];
