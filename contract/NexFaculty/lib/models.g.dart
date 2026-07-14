// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SourceReferenceImpl _$$SourceReferenceImplFromJson(
        Map<String, dynamic> json) =>
    _$SourceReferenceImpl(
      filePath: json['filePath'] as String,
      pageNumber: (json['pageNumber'] as num).toInt(),
    );

Map<String, dynamic> _$$SourceReferenceImplToJson(
        _$SourceReferenceImpl instance) =>
    <String, dynamic>{
      'filePath': instance.filePath,
      'pageNumber': instance.pageNumber,
    };

_$CoordinateRegionImpl _$$CoordinateRegionImplFromJson(
        Map<String, dynamic> json) =>
    _$CoordinateRegionImpl(
      x: (json['x'] as num).toDouble(),
      y: (json['y'] as num).toDouble(),
      width: (json['width'] as num).toDouble(),
      height: (json['height'] as num).toDouble(),
    );

Map<String, dynamic> _$$CoordinateRegionImplToJson(
        _$CoordinateRegionImpl instance) =>
    <String, dynamic>{
      'x': instance.x,
      'y': instance.y,
      'width': instance.width,
      'height': instance.height,
    };

_$TagRegionImpl _$$TagRegionImplFromJson(Map<String, dynamic> json) =>
    _$TagRegionImpl(
      id: json['id'] as String,
      type: json['type'] as String,
      region: CoordinateRegion.fromJson(json['region'] as Map<String, dynamic>),
      source: SourceReference.fromJson(json['source'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$TagRegionImplToJson(_$TagRegionImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'type': instance.type,
      'region': instance.region,
      'source': instance.source,
    };

_$SubmissionPayloadImpl _$$SubmissionPayloadImplFromJson(
        Map<String, dynamic> json) =>
    _$SubmissionPayloadImpl(
      subject: json['subject'] as String,
      standard: json['standard'] as String,
      exam: json['exam'] as String,
      questionType: json['questionType'] as String,
      tags: (json['tags'] as List<dynamic>)
          .map((e) => TagRegion.fromJson(e as Map<String, dynamic>))
          .toList(),
      difficultyLevel: (json['difficultyLevel'] as num).toInt(),
      chapter: json['chapter'] as String,
      concept: json['concept'] as String,
      topic: json['topic'] as String,
    );

Map<String, dynamic> _$$SubmissionPayloadImplToJson(
        _$SubmissionPayloadImpl instance) =>
    <String, dynamic>{
      'subject': instance.subject,
      'standard': instance.standard,
      'exam': instance.exam,
      'questionType': instance.questionType,
      'tags': instance.tags,
      'difficultyLevel': instance.difficultyLevel,
      'chapter': instance.chapter,
      'concept': instance.concept,
      'topic': instance.topic,
    };
