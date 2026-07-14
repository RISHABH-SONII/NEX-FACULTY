// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

SourceReference _$SourceReferenceFromJson(Map<String, dynamic> json) {
  return _SourceReference.fromJson(json);
}

/// @nodoc
mixin _$SourceReference {
  String get filePath => throw _privateConstructorUsedError;
  int get pageNumber => throw _privateConstructorUsedError;

  /// Serializes this SourceReference to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SourceReference
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SourceReferenceCopyWith<SourceReference> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SourceReferenceCopyWith<$Res> {
  factory $SourceReferenceCopyWith(
          SourceReference value, $Res Function(SourceReference) then) =
      _$SourceReferenceCopyWithImpl<$Res, SourceReference>;
  @useResult
  $Res call({String filePath, int pageNumber});
}

/// @nodoc
class _$SourceReferenceCopyWithImpl<$Res, $Val extends SourceReference>
    implements $SourceReferenceCopyWith<$Res> {
  _$SourceReferenceCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SourceReference
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? filePath = null,
    Object? pageNumber = null,
  }) {
    return _then(_value.copyWith(
      filePath: null == filePath
          ? _value.filePath
          : filePath // ignore: cast_nullable_to_non_nullable
              as String,
      pageNumber: null == pageNumber
          ? _value.pageNumber
          : pageNumber // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$SourceReferenceImplCopyWith<$Res>
    implements $SourceReferenceCopyWith<$Res> {
  factory _$$SourceReferenceImplCopyWith(_$SourceReferenceImpl value,
          $Res Function(_$SourceReferenceImpl) then) =
      __$$SourceReferenceImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String filePath, int pageNumber});
}

/// @nodoc
class __$$SourceReferenceImplCopyWithImpl<$Res>
    extends _$SourceReferenceCopyWithImpl<$Res, _$SourceReferenceImpl>
    implements _$$SourceReferenceImplCopyWith<$Res> {
  __$$SourceReferenceImplCopyWithImpl(
      _$SourceReferenceImpl _value, $Res Function(_$SourceReferenceImpl) _then)
      : super(_value, _then);

  /// Create a copy of SourceReference
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? filePath = null,
    Object? pageNumber = null,
  }) {
    return _then(_$SourceReferenceImpl(
      filePath: null == filePath
          ? _value.filePath
          : filePath // ignore: cast_nullable_to_non_nullable
              as String,
      pageNumber: null == pageNumber
          ? _value.pageNumber
          : pageNumber // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SourceReferenceImpl implements _SourceReference {
  const _$SourceReferenceImpl(
      {required this.filePath, required this.pageNumber});

  factory _$SourceReferenceImpl.fromJson(Map<String, dynamic> json) =>
      _$$SourceReferenceImplFromJson(json);

  @override
  final String filePath;
  @override
  final int pageNumber;

  @override
  String toString() {
    return 'SourceReference(filePath: $filePath, pageNumber: $pageNumber)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SourceReferenceImpl &&
            (identical(other.filePath, filePath) ||
                other.filePath == filePath) &&
            (identical(other.pageNumber, pageNumber) ||
                other.pageNumber == pageNumber));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, filePath, pageNumber);

  /// Create a copy of SourceReference
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SourceReferenceImplCopyWith<_$SourceReferenceImpl> get copyWith =>
      __$$SourceReferenceImplCopyWithImpl<_$SourceReferenceImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SourceReferenceImplToJson(
      this,
    );
  }
}

abstract class _SourceReference implements SourceReference {
  const factory _SourceReference(
      {required final String filePath,
      required final int pageNumber}) = _$SourceReferenceImpl;

  factory _SourceReference.fromJson(Map<String, dynamic> json) =
      _$SourceReferenceImpl.fromJson;

  @override
  String get filePath;
  @override
  int get pageNumber;

  /// Create a copy of SourceReference
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SourceReferenceImplCopyWith<_$SourceReferenceImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

CoordinateRegion _$CoordinateRegionFromJson(Map<String, dynamic> json) {
  return _CoordinateRegion.fromJson(json);
}

/// @nodoc
mixin _$CoordinateRegion {
  double get x => throw _privateConstructorUsedError;
  double get y => throw _privateConstructorUsedError;
  double get width => throw _privateConstructorUsedError;
  double get height => throw _privateConstructorUsedError;

  /// Serializes this CoordinateRegion to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CoordinateRegion
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CoordinateRegionCopyWith<CoordinateRegion> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CoordinateRegionCopyWith<$Res> {
  factory $CoordinateRegionCopyWith(
          CoordinateRegion value, $Res Function(CoordinateRegion) then) =
      _$CoordinateRegionCopyWithImpl<$Res, CoordinateRegion>;
  @useResult
  $Res call({double x, double y, double width, double height});
}

/// @nodoc
class _$CoordinateRegionCopyWithImpl<$Res, $Val extends CoordinateRegion>
    implements $CoordinateRegionCopyWith<$Res> {
  _$CoordinateRegionCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CoordinateRegion
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? x = null,
    Object? y = null,
    Object? width = null,
    Object? height = null,
  }) {
    return _then(_value.copyWith(
      x: null == x
          ? _value.x
          : x // ignore: cast_nullable_to_non_nullable
              as double,
      y: null == y
          ? _value.y
          : y // ignore: cast_nullable_to_non_nullable
              as double,
      width: null == width
          ? _value.width
          : width // ignore: cast_nullable_to_non_nullable
              as double,
      height: null == height
          ? _value.height
          : height // ignore: cast_nullable_to_non_nullable
              as double,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CoordinateRegionImplCopyWith<$Res>
    implements $CoordinateRegionCopyWith<$Res> {
  factory _$$CoordinateRegionImplCopyWith(_$CoordinateRegionImpl value,
          $Res Function(_$CoordinateRegionImpl) then) =
      __$$CoordinateRegionImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({double x, double y, double width, double height});
}

/// @nodoc
class __$$CoordinateRegionImplCopyWithImpl<$Res>
    extends _$CoordinateRegionCopyWithImpl<$Res, _$CoordinateRegionImpl>
    implements _$$CoordinateRegionImplCopyWith<$Res> {
  __$$CoordinateRegionImplCopyWithImpl(_$CoordinateRegionImpl _value,
      $Res Function(_$CoordinateRegionImpl) _then)
      : super(_value, _then);

  /// Create a copy of CoordinateRegion
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? x = null,
    Object? y = null,
    Object? width = null,
    Object? height = null,
  }) {
    return _then(_$CoordinateRegionImpl(
      x: null == x
          ? _value.x
          : x // ignore: cast_nullable_to_non_nullable
              as double,
      y: null == y
          ? _value.y
          : y // ignore: cast_nullable_to_non_nullable
              as double,
      width: null == width
          ? _value.width
          : width // ignore: cast_nullable_to_non_nullable
              as double,
      height: null == height
          ? _value.height
          : height // ignore: cast_nullable_to_non_nullable
              as double,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CoordinateRegionImpl implements _CoordinateRegion {
  const _$CoordinateRegionImpl(
      {required this.x,
      required this.y,
      required this.width,
      required this.height});

  factory _$CoordinateRegionImpl.fromJson(Map<String, dynamic> json) =>
      _$$CoordinateRegionImplFromJson(json);

  @override
  final double x;
  @override
  final double y;
  @override
  final double width;
  @override
  final double height;

  @override
  String toString() {
    return 'CoordinateRegion(x: $x, y: $y, width: $width, height: $height)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CoordinateRegionImpl &&
            (identical(other.x, x) || other.x == x) &&
            (identical(other.y, y) || other.y == y) &&
            (identical(other.width, width) || other.width == width) &&
            (identical(other.height, height) || other.height == height));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, x, y, width, height);

  /// Create a copy of CoordinateRegion
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CoordinateRegionImplCopyWith<_$CoordinateRegionImpl> get copyWith =>
      __$$CoordinateRegionImplCopyWithImpl<_$CoordinateRegionImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CoordinateRegionImplToJson(
      this,
    );
  }
}

abstract class _CoordinateRegion implements CoordinateRegion {
  const factory _CoordinateRegion(
      {required final double x,
      required final double y,
      required final double width,
      required final double height}) = _$CoordinateRegionImpl;

  factory _CoordinateRegion.fromJson(Map<String, dynamic> json) =
      _$CoordinateRegionImpl.fromJson;

  @override
  double get x;
  @override
  double get y;
  @override
  double get width;
  @override
  double get height;

  /// Create a copy of CoordinateRegion
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CoordinateRegionImplCopyWith<_$CoordinateRegionImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

TagRegion _$TagRegionFromJson(Map<String, dynamic> json) {
  return _TagRegion.fromJson(json);
}

/// @nodoc
mixin _$TagRegion {
  String get id => throw _privateConstructorUsedError;
  String get type => throw _privateConstructorUsedError; // MetadataType name
  CoordinateRegion get region => throw _privateConstructorUsedError;
  SourceReference get source => throw _privateConstructorUsedError;

  /// Serializes this TagRegion to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of TagRegion
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TagRegionCopyWith<TagRegion> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TagRegionCopyWith<$Res> {
  factory $TagRegionCopyWith(TagRegion value, $Res Function(TagRegion) then) =
      _$TagRegionCopyWithImpl<$Res, TagRegion>;
  @useResult
  $Res call(
      {String id,
      String type,
      CoordinateRegion region,
      SourceReference source});

  $CoordinateRegionCopyWith<$Res> get region;
  $SourceReferenceCopyWith<$Res> get source;
}

/// @nodoc
class _$TagRegionCopyWithImpl<$Res, $Val extends TagRegion>
    implements $TagRegionCopyWith<$Res> {
  _$TagRegionCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TagRegion
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? type = null,
    Object? region = null,
    Object? source = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      region: null == region
          ? _value.region
          : region // ignore: cast_nullable_to_non_nullable
              as CoordinateRegion,
      source: null == source
          ? _value.source
          : source // ignore: cast_nullable_to_non_nullable
              as SourceReference,
    ) as $Val);
  }

  /// Create a copy of TagRegion
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CoordinateRegionCopyWith<$Res> get region {
    return $CoordinateRegionCopyWith<$Res>(_value.region, (value) {
      return _then(_value.copyWith(region: value) as $Val);
    });
  }

  /// Create a copy of TagRegion
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $SourceReferenceCopyWith<$Res> get source {
    return $SourceReferenceCopyWith<$Res>(_value.source, (value) {
      return _then(_value.copyWith(source: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$TagRegionImplCopyWith<$Res>
    implements $TagRegionCopyWith<$Res> {
  factory _$$TagRegionImplCopyWith(
          _$TagRegionImpl value, $Res Function(_$TagRegionImpl) then) =
      __$$TagRegionImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String type,
      CoordinateRegion region,
      SourceReference source});

  @override
  $CoordinateRegionCopyWith<$Res> get region;
  @override
  $SourceReferenceCopyWith<$Res> get source;
}

/// @nodoc
class __$$TagRegionImplCopyWithImpl<$Res>
    extends _$TagRegionCopyWithImpl<$Res, _$TagRegionImpl>
    implements _$$TagRegionImplCopyWith<$Res> {
  __$$TagRegionImplCopyWithImpl(
      _$TagRegionImpl _value, $Res Function(_$TagRegionImpl) _then)
      : super(_value, _then);

  /// Create a copy of TagRegion
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? type = null,
    Object? region = null,
    Object? source = null,
  }) {
    return _then(_$TagRegionImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      region: null == region
          ? _value.region
          : region // ignore: cast_nullable_to_non_nullable
              as CoordinateRegion,
      source: null == source
          ? _value.source
          : source // ignore: cast_nullable_to_non_nullable
              as SourceReference,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$TagRegionImpl implements _TagRegion {
  const _$TagRegionImpl(
      {required this.id,
      required this.type,
      required this.region,
      required this.source});

  factory _$TagRegionImpl.fromJson(Map<String, dynamic> json) =>
      _$$TagRegionImplFromJson(json);

  @override
  final String id;
  @override
  final String type;
// MetadataType name
  @override
  final CoordinateRegion region;
  @override
  final SourceReference source;

  @override
  String toString() {
    return 'TagRegion(id: $id, type: $type, region: $region, source: $source)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TagRegionImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.region, region) || other.region == region) &&
            (identical(other.source, source) || other.source == source));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, type, region, source);

  /// Create a copy of TagRegion
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TagRegionImplCopyWith<_$TagRegionImpl> get copyWith =>
      __$$TagRegionImplCopyWithImpl<_$TagRegionImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TagRegionImplToJson(
      this,
    );
  }
}

abstract class _TagRegion implements TagRegion {
  const factory _TagRegion(
      {required final String id,
      required final String type,
      required final CoordinateRegion region,
      required final SourceReference source}) = _$TagRegionImpl;

  factory _TagRegion.fromJson(Map<String, dynamic> json) =
      _$TagRegionImpl.fromJson;

  @override
  String get id;
  @override
  String get type; // MetadataType name
  @override
  CoordinateRegion get region;
  @override
  SourceReference get source;

  /// Create a copy of TagRegion
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TagRegionImplCopyWith<_$TagRegionImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

SubmissionPayload _$SubmissionPayloadFromJson(Map<String, dynamic> json) {
  return _SubmissionPayload.fromJson(json);
}

/// @nodoc
mixin _$SubmissionPayload {
  String get subject => throw _privateConstructorUsedError;
  String get standard => throw _privateConstructorUsedError;
  String get exam => throw _privateConstructorUsedError;
  String get questionType => throw _privateConstructorUsedError;
  List<TagRegion> get tags => throw _privateConstructorUsedError;
  int get difficultyLevel => throw _privateConstructorUsedError;
  String get chapter => throw _privateConstructorUsedError;
  String get concept => throw _privateConstructorUsedError;
  String get topic => throw _privateConstructorUsedError;

  /// Serializes this SubmissionPayload to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SubmissionPayload
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SubmissionPayloadCopyWith<SubmissionPayload> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SubmissionPayloadCopyWith<$Res> {
  factory $SubmissionPayloadCopyWith(
          SubmissionPayload value, $Res Function(SubmissionPayload) then) =
      _$SubmissionPayloadCopyWithImpl<$Res, SubmissionPayload>;
  @useResult
  $Res call(
      {String subject,
      String standard,
      String exam,
      String questionType,
      List<TagRegion> tags,
      int difficultyLevel,
      String chapter,
      String concept,
      String topic});
}

/// @nodoc
class _$SubmissionPayloadCopyWithImpl<$Res, $Val extends SubmissionPayload>
    implements $SubmissionPayloadCopyWith<$Res> {
  _$SubmissionPayloadCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SubmissionPayload
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? subject = null,
    Object? standard = null,
    Object? exam = null,
    Object? questionType = null,
    Object? tags = null,
    Object? difficultyLevel = null,
    Object? chapter = null,
    Object? concept = null,
    Object? topic = null,
  }) {
    return _then(_value.copyWith(
      subject: null == subject
          ? _value.subject
          : subject // ignore: cast_nullable_to_non_nullable
              as String,
      standard: null == standard
          ? _value.standard
          : standard // ignore: cast_nullable_to_non_nullable
              as String,
      exam: null == exam
          ? _value.exam
          : exam // ignore: cast_nullable_to_non_nullable
              as String,
      questionType: null == questionType
          ? _value.questionType
          : questionType // ignore: cast_nullable_to_non_nullable
              as String,
      tags: null == tags
          ? _value.tags
          : tags // ignore: cast_nullable_to_non_nullable
              as List<TagRegion>,
      difficultyLevel: null == difficultyLevel
          ? _value.difficultyLevel
          : difficultyLevel // ignore: cast_nullable_to_non_nullable
              as int,
      chapter: null == chapter
          ? _value.chapter
          : chapter // ignore: cast_nullable_to_non_nullable
              as String,
      concept: null == concept
          ? _value.concept
          : concept // ignore: cast_nullable_to_non_nullable
              as String,
      topic: null == topic
          ? _value.topic
          : topic // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$SubmissionPayloadImplCopyWith<$Res>
    implements $SubmissionPayloadCopyWith<$Res> {
  factory _$$SubmissionPayloadImplCopyWith(_$SubmissionPayloadImpl value,
          $Res Function(_$SubmissionPayloadImpl) then) =
      __$$SubmissionPayloadImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String subject,
      String standard,
      String exam,
      String questionType,
      List<TagRegion> tags,
      int difficultyLevel,
      String chapter,
      String concept,
      String topic});
}

/// @nodoc
class __$$SubmissionPayloadImplCopyWithImpl<$Res>
    extends _$SubmissionPayloadCopyWithImpl<$Res, _$SubmissionPayloadImpl>
    implements _$$SubmissionPayloadImplCopyWith<$Res> {
  __$$SubmissionPayloadImplCopyWithImpl(_$SubmissionPayloadImpl _value,
      $Res Function(_$SubmissionPayloadImpl) _then)
      : super(_value, _then);

  /// Create a copy of SubmissionPayload
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? subject = null,
    Object? standard = null,
    Object? exam = null,
    Object? questionType = null,
    Object? tags = null,
    Object? difficultyLevel = null,
    Object? chapter = null,
    Object? concept = null,
    Object? topic = null,
  }) {
    return _then(_$SubmissionPayloadImpl(
      subject: null == subject
          ? _value.subject
          : subject // ignore: cast_nullable_to_non_nullable
              as String,
      standard: null == standard
          ? _value.standard
          : standard // ignore: cast_nullable_to_non_nullable
              as String,
      exam: null == exam
          ? _value.exam
          : exam // ignore: cast_nullable_to_non_nullable
              as String,
      questionType: null == questionType
          ? _value.questionType
          : questionType // ignore: cast_nullable_to_non_nullable
              as String,
      tags: null == tags
          ? _value._tags
          : tags // ignore: cast_nullable_to_non_nullable
              as List<TagRegion>,
      difficultyLevel: null == difficultyLevel
          ? _value.difficultyLevel
          : difficultyLevel // ignore: cast_nullable_to_non_nullable
              as int,
      chapter: null == chapter
          ? _value.chapter
          : chapter // ignore: cast_nullable_to_non_nullable
              as String,
      concept: null == concept
          ? _value.concept
          : concept // ignore: cast_nullable_to_non_nullable
              as String,
      topic: null == topic
          ? _value.topic
          : topic // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SubmissionPayloadImpl implements _SubmissionPayload {
  const _$SubmissionPayloadImpl(
      {required this.subject,
      required this.standard,
      required this.exam,
      required this.questionType,
      required final List<TagRegion> tags,
      required this.difficultyLevel,
      required this.chapter,
      required this.concept,
      required this.topic})
      : _tags = tags;

  factory _$SubmissionPayloadImpl.fromJson(Map<String, dynamic> json) =>
      _$$SubmissionPayloadImplFromJson(json);

  @override
  final String subject;
  @override
  final String standard;
  @override
  final String exam;
  @override
  final String questionType;
  final List<TagRegion> _tags;
  @override
  List<TagRegion> get tags {
    if (_tags is EqualUnmodifiableListView) return _tags;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_tags);
  }

  @override
  final int difficultyLevel;
  @override
  final String chapter;
  @override
  final String concept;
  @override
  final String topic;

  @override
  String toString() {
    return 'SubmissionPayload(subject: $subject, standard: $standard, exam: $exam, questionType: $questionType, tags: $tags, difficultyLevel: $difficultyLevel, chapter: $chapter, concept: $concept, topic: $topic)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SubmissionPayloadImpl &&
            (identical(other.subject, subject) || other.subject == subject) &&
            (identical(other.standard, standard) ||
                other.standard == standard) &&
            (identical(other.exam, exam) || other.exam == exam) &&
            (identical(other.questionType, questionType) ||
                other.questionType == questionType) &&
            const DeepCollectionEquality().equals(other._tags, _tags) &&
            (identical(other.difficultyLevel, difficultyLevel) ||
                other.difficultyLevel == difficultyLevel) &&
            (identical(other.chapter, chapter) || other.chapter == chapter) &&
            (identical(other.concept, concept) || other.concept == concept) &&
            (identical(other.topic, topic) || other.topic == topic));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      subject,
      standard,
      exam,
      questionType,
      const DeepCollectionEquality().hash(_tags),
      difficultyLevel,
      chapter,
      concept,
      topic);

  /// Create a copy of SubmissionPayload
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SubmissionPayloadImplCopyWith<_$SubmissionPayloadImpl> get copyWith =>
      __$$SubmissionPayloadImplCopyWithImpl<_$SubmissionPayloadImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SubmissionPayloadImplToJson(
      this,
    );
  }
}

abstract class _SubmissionPayload implements SubmissionPayload {
  const factory _SubmissionPayload(
      {required final String subject,
      required final String standard,
      required final String exam,
      required final String questionType,
      required final List<TagRegion> tags,
      required final int difficultyLevel,
      required final String chapter,
      required final String concept,
      required final String topic}) = _$SubmissionPayloadImpl;

  factory _SubmissionPayload.fromJson(Map<String, dynamic> json) =
      _$SubmissionPayloadImpl.fromJson;

  @override
  String get subject;
  @override
  String get standard;
  @override
  String get exam;
  @override
  String get questionType;
  @override
  List<TagRegion> get tags;
  @override
  int get difficultyLevel;
  @override
  String get chapter;
  @override
  String get concept;
  @override
  String get topic;

  /// Create a copy of SubmissionPayload
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SubmissionPayloadImplCopyWith<_$SubmissionPayloadImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
