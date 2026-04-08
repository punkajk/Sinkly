// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'server.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ServerImpl _$$ServerImplFromJson(Map<String, dynamic> json) => _$ServerImpl(
  id: json['id'] as String,
  name: json['name'] as String,
  url: json['url'] as String,
  token: json['token'] as String,
  isActive: json['isActive'] as bool? ?? false,
  lastConnected:
      json['lastConnected'] == null
          ? null
          : DateTime.parse(json['lastConnected'] as String),
);

Map<String, dynamic> _$$ServerImplToJson(_$ServerImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'url': instance.url,
      'token': instance.token,
      'isActive': instance.isActive,
      'lastConnected': instance.lastConnected?.toIso8601String(),
    };
