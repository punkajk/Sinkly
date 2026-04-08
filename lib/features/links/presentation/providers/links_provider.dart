import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/errors/result.dart';
import '../../../../core/network/api_client.dart';
import '../../domain/entities/link.dart';

class LinksState {
  final List<Link> links;
  final bool isLoading;
  final bool hasMore;
  final String? cursor;
  final String? error;
  final LinkSortBy sortBy;
  final String? searchQuery;

  const LinksState({
    this.links = const [],
    this.isLoading = false,
    this.hasMore = true,
    this.cursor,
    this.error,
    this.sortBy = LinkSortBy.newest,
    this.searchQuery,
  });

  LinksState copyWith({
    List<Link>? links,
    bool? isLoading,
    bool? hasMore,
    String? cursor,
    String? error,
    LinkSortBy? sortBy,
    String? searchQuery,
  }) =>
      LinksState(
        links: links ?? this.links,
        isLoading: isLoading ?? this.isLoading,
        hasMore: hasMore ?? this.hasMore,
        cursor: cursor ?? this.cursor,
        error: error,
        sortBy: sortBy ?? this.sortBy,
        searchQuery: searchQuery ?? this.searchQuery,
      );
}

final linksProvider = StateNotifierProvider<LinksNotifier, LinksState>((ref) {
  final apiClient = ref.watch(apiClientProvider);
  return LinksNotifier(apiClient);
});

class LinksNotifier extends StateNotifier<LinksState> {
  final ApiClient _apiClient;

  LinksNotifier(this._apiClient) : super(const LinksState()) {
    loadLinks();
  }

  Future<void> loadLinks() async {
    if (state.isLoading) return;

    state = state.copyWith(isLoading: true, error: null);

    final result = await _apiClient.get<Map<String, dynamic>>(
      AppConstants.linkListEndpoint,
      queryParameters: {
        'limit': AppConstants.defaultPageSize,
      },
    );

    result.when(
      success: (data) {
        final response = LinkListResponse.fromJson({
          'links': data['links'] ?? [],
          'cursor': data['cursor'],
          'listComplete': data['list_complete'] ?? true,
        });

        state = state.copyWith(
          links: response.links,
          cursor: response.cursor,
          hasMore: !response.listComplete,
          isLoading: false,
        );
      },
      failure: (message, code) {
        state = state.copyWith(
          isLoading: false,
          error: message,
        );
      },
    );
  }

  Future<void> loadMore() async {
    if (state.isLoading || !state.hasMore || state.cursor == null) return;

    state = state.copyWith(isLoading: true);

    final result = await _apiClient.get<Map<String, dynamic>>(
      AppConstants.linkListEndpoint,
      queryParameters: {
        'limit': AppConstants.defaultPageSize,
        'cursor': state.cursor,
      },
    );

    result.when(
      success: (data) {
        final response = LinkListResponse.fromJson({
          'links': data['links'] ?? [],
          'cursor': data['cursor'],
          'listComplete': data['list_complete'] ?? true,
        });

        state = state.copyWith(
          links: [...state.links, ...response.links],
          cursor: response.cursor,
          hasMore: !response.listComplete,
          isLoading: false,
        );
      },
      failure: (message, code) {
        state = state.copyWith(
          isLoading: false,
          error: message,
        );
      },
    );
  }

  Future<void> refresh() async {
    state = const LinksState();
    await loadLinks();
  }

  Future<void> search(String query) async {
    if (query.isEmpty) {
      await refresh();
      return;
    }

    state = state.copyWith(isLoading: true, searchQuery: query, error: null);

    final result = await _apiClient.get<Map<String, dynamic>>(
      AppConstants.linkSearchEndpoint,
      queryParameters: {'q': query},
    );

    result.when(
      success: (data) {
        final links = (data['links'] as List? ?? [])
            .map((e) => Link.fromJson(e as Map<String, dynamic>))
            .toList();

        state = state.copyWith(
          links: links,
          hasMore: false,
          isLoading: false,
        );
      },
      failure: (message, code) {
        state = state.copyWith(
          isLoading: false,
          error: message,
        );
      },
    );
  }

  void setSortBy(LinkSortBy sortBy) {
    if (state.sortBy == sortBy) return;

    final sortedLinks = List<Link>.from(state.links);
    switch (sortBy) {
      case LinkSortBy.newest:
        sortedLinks.sort((a, b) => b.createdAt.compareTo(a.createdAt));
        break;
      case LinkSortBy.oldest:
        sortedLinks.sort((a, b) => a.createdAt.compareTo(b.createdAt));
        break;
      case LinkSortBy.az:
        sortedLinks.sort((a, b) => a.slug.compareTo(b.slug));
        break;
      case LinkSortBy.za:
        sortedLinks.sort((a, b) => b.slug.compareTo(a.slug));
        break;
    }

    state = state.copyWith(links: sortedLinks, sortBy: sortBy);
  }

  Future<Result<CreateLinkResponse>> createLink(CreateLinkRequest request) async {
    final result = await _apiClient.post<Map<String, dynamic>>(
      AppConstants.linkCreateEndpoint,
      data: request.toJson(),
      decoder: (data) => data as Map<String, dynamic>,
    );

    return result.map((data) {
      final response = CreateLinkResponse.fromJson(data);
      // Add to the beginning of the list
      state = state.copyWith(links: [response.link, ...state.links]);
      return response;
    });
  }

  Future<Result<void>> deleteLink(String slug) async {
    final result = await _apiClient.post<void>(
      AppConstants.linkDeleteEndpoint,
      data: {'slug': slug},
    );

    result.when(
      success: (_) {
        state = state.copyWith(
          links: state.links.where((l) => l.slug != slug).toList(),
        );
      },
      failure: (_, __) {},
    );

    return result;
  }

  Future<Result<Link>> updateLink(Link link) async {
    final result = await _apiClient.put<Map<String, dynamic>>(
      AppConstants.linkEditEndpoint,
      data: link.toJson(),
      decoder: (data) => data as Map<String, dynamic>,
    );

    return result.map((data) {
      final updatedLink = Link.fromJson(data['link'] as Map<String, dynamic>);
      state = state.copyWith(
        links: state.links.map((l) => l.slug == link.slug ? updatedLink : l).toList(),
      );
      return updatedLink;
    });
  }
}
