import 'package:freezed_annotation/freezed_annotation.dart';

part 'models.freezed.dart';
part 'models.g.dart';

@freezed
class SourceReference with _$SourceReference {
  const factory SourceReference({
    required String filePath,
    required int pageNumber,
  }) = _SourceReference;

  factory SourceReference.fromJson(Map<String, dynamic> json) =>
      _$SourceReferenceFromJson(json);
}

@freezed
class CoordinateRegion with _$CoordinateRegion {
  const factory CoordinateRegion({
    required double x,
    required double y,
    required double width,
    required double height,
  }) = _CoordinateRegion;

  factory CoordinateRegion.fromJson(Map<String, dynamic> json) =>
      _$CoordinateRegionFromJson(json);
}

@freezed
class TagRegion with _$TagRegion {
  const factory TagRegion({
    required String id,
    required String type, // MetadataType name
    required CoordinateRegion region,
    required SourceReference source,
  }) = _TagRegion;

  factory TagRegion.fromJson(Map<String, dynamic> json) =>
      _$TagRegionFromJson(json);
}

@freezed
class SubmissionPayload with _$SubmissionPayload {
  const factory SubmissionPayload({
    required String subject,
    required String standard,
    required String exam,
    required String questionType,
    required List<TagRegion> tags,
    required int difficultyLevel,
    required String chapter,
    required String concept,
    required String topic,
  }) = _SubmissionPayload;

  factory SubmissionPayload.fromJson(Map<String, dynamic> json) =>
      _$SubmissionPayloadFromJson(json);
}
