// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'link.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$LinkImpl _$$LinkImplFromJson(Map<String, dynamic> json) => _$LinkImpl(
  id: json['id'] as String,
  url: json['url'] as String,
  slug: json['slug'] as String,
  comment: json['comment'] as String?,
  createdAt: (json['createdAt'] as num).toInt(),
  updatedAt: (json['updatedAt'] as num).toInt(),
  expiration: (json['expiration'] as num?)?.toInt(),
  title: json['title'] as String?,
  description: json['description'] as String?,
  image: json['image'] as String?,
  timer: (json['timer'] as num?)?.toInt(),
  nsfw: json['nsfw'] as bool? ?? false,
);

Map<String, dynamic> _$$LinkImplToJson(_$LinkImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'url': instance.url,
      'slug': instance.slug,
      'comment': instance.comment,
      'createdAt': instance.createdAt,
      'updatedAt': instance.updatedAt,
      'expiration': instance.expiration,
      'title': instance.title,
      'description': instance.description,
      'image': instance.image,
      'timer': instance.timer,
      'nsfw': instance.nsfw,
    };

_$LinkListResponseImpl _$$LinkListResponseImplFromJson(
  Map<String, dynamic> json,
) => _$LinkListResponseImpl(
  links:
      (json['links'] as List<dynamic>)
          .map((e) => Link.fromJson(e as Map<String, dynamic>))
          .toList(),
  cursor: json['cursor'] as String?,
  listComplete: json['listComplete'] as bool? ?? true,
);

Map<String, dynamic> _$$LinkListResponseImplToJson(
  _$LinkListResponseImpl instance,
) => <String, dynamic>{
  'links': instance.links,
  'cursor': instance.cursor,
  'listComplete': instance.listComplete,
};

_$CreateLinkRequestImpl _$$CreateLinkRequestImplFromJson(
  Map<String, dynamic> json,
) => _$CreateLinkRequestImpl(
  url: json['url'] as String,
  slug: json['slug'] as String?,
  comment: json['comment'] as String?,
  expiration: (json['expiration'] as num?)?.toInt(),
  title: json['title'] as String?,
  description: json['description'] as String?,
  image: json['image'] as String?,
  timer: (json['timer'] as num?)?.toInt(),
  nsfw: json['nsfw'] as bool?,
);

Map<String, dynamic> _$$CreateLinkRequestImplToJson(
  _$CreateLinkRequestImpl instance,
) => <String, dynamic>{
  'url': instance.url,
  'slug': instance.slug,
  'comment': instance.comment,
  'expiration': instance.expiration,
  'title': instance.title,
  'description': instance.description,
  'image': instance.image,
  'timer': instance.timer,
  'nsfw': instance.nsfw,
};

_$CreateLinkResponseImpl _$$CreateLinkResponseImplFromJson(
  Map<String, dynamic> json,
) => _$CreateLinkResponseImpl(
  link: Link.fromJson(json['link'] as Map<String, dynamic>),
  shortLink: json['shortLink'] as String,
);

Map<String, dynamic> _$$CreateLinkResponseImplToJson(
  _$CreateLinkResponseImpl instance,
) => <String, dynamic>{'link': instance.link, 'shortLink': instance.shortLink};
