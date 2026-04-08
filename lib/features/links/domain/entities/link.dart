import 'package:freezed_annotation/freezed_annotation.dart';

part 'link.freezed.dart';
part 'link.g.dart';

@freezed
class Link with _$Link {
  const factory Link({
    required String id,
    required String url,
    required String slug,
    String? comment,
    required int createdAt,
    required int updatedAt,
    int? expiration,
    String? title,
    String? description,
    String? image,
    int? timer,
    @Default(false) bool? nsfw,
  }) = _Link;

  factory Link.fromJson(Map<String, dynamic> json) => _$LinkFromJson(json);
}

@freezed
class LinkListResponse with _$LinkListResponse {
  const factory LinkListResponse({
    required List<Link> links,
    String? cursor,
    @Default(true) bool listComplete,
  }) = _LinkListResponse;

  factory LinkListResponse.fromJson(Map<String, dynamic> json) =>
      _$LinkListResponseFromJson(json);
}

@freezed
class CreateLinkRequest with _$CreateLinkRequest {
  const factory CreateLinkRequest({
    required String url,
    String? slug,
    String? comment,
    int? expiration,
    String? title,
    String? description,
    String? image,
    int? timer,
    bool? nsfw,
  }) = _CreateLinkRequest;

  factory CreateLinkRequest.fromJson(Map<String, dynamic> json) =>
      _$CreateLinkRequestFromJson(json);
}

@freezed
class CreateLinkResponse with _$CreateLinkResponse {
  const factory CreateLinkResponse({
    required Link link,
    required String shortLink,
  }) = _CreateLinkResponse;

  factory CreateLinkResponse.fromJson(Map<String, dynamic> json) =>
      _$CreateLinkResponseFromJson(json);
}

enum LinkSortBy {
  newest,
  oldest,
  az,
  za;

  String get displayName {
    switch (this) {
      case LinkSortBy.newest:
        return 'Newest First';
      case LinkSortBy.oldest:
        return 'Oldest First';
      case LinkSortBy.az:
        return 'A to Z';
      case LinkSortBy.za:
        return 'Z to A';
    }
  }
}
