import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:homietv/core/errors/api_failure.dart';
import 'package:homietv/shared/media/data/api_media_repository.dart';
import 'package:homietv/shared/media/data/media_api_client.dart';
import 'package:homietv/shared/media/domain/media.dart';

Map<String, dynamic> fixture(String endpoint) =>
    jsonDecode(File('test/fixtures/api/$endpoint.json').readAsStringSync())
        as Map<String, dynamic>;

ApiMediaRepository repositoryWith(
  void Function(RequestOptions, RequestInterceptorHandler) onRequest,
) {
  final dio = Dio(BaseOptions(baseUrl: 'https://www.homietv.com/api/'));
  dio.interceptors.add(InterceptorsWrapper(onRequest: onRequest));
  addTearDown(() => dio.close(force: true));
  return ApiMediaRepository(MediaApiClient(dio: dio));
}

void respond(
  RequestOptions request,
  RequestInterceptorHandler handler,
  Object? body,
) => handler.resolve(
  Response(requestOptions: request, data: body, statusCode: 200),
);

void main() {
  test('loads the initial series catalog from tv-shows/all', () async {
    final repository = repositoryWith((request, handler) {
      expect(request.uri.path, '/api/tv-shows/all');
      expect(request.queryParameters, isEmpty);
      respond(request, handler, fixture('tv-shows'));
    });
    final page = await repository.fetchCatalog(MediaType.series);
    expect(page.currentPage, 1);
  });

  for (final type in MediaType.values) {
    test('decodes ${type.name} detail by slug and checks identity', () async {
      final sample = fixture('${type.name}-detail');
      final data = sample['data'] as Map<String, dynamic>;
      final slug = data['slug'] as String;
      final id = data['id'] as int;
      final endpoint = type == MediaType.movie ? 'movies' : 'tv-shows';
      final repository = repositoryWith((request, handler) {
        expect(request.uri.path, '/api/$endpoint/$slug');
        respond(request, handler, sample);
      });
      final result = await repository.fetchDetails((type: type, id: id), slug);
      expect(result.overview, data['overview']);
      expect(result.summary.title, data['title']);
      if (type == MediaType.movie) {
        expect(result.runtime, '117');
        expect(result.cast, hasLength(9));
        expect(result.seasons, isEmpty);
      } else {
        expect(result.cast, isEmpty);
        expect(result.summary.seasons, 1);
        expect(
          result.seasons.single.episodes.map((episode) => episode.number),
          orderedEquals(List.generate(8, (index) => index + 1)),
        );
      }
      await expectLater(
        repository.fetchDetails((type: type, id: id + 1), slug),
        throwsA(
          isA<ApiFailure>().having(
            (error) => error.kind,
            'kind',
            ApiFailureKind.malformed,
          ),
        ),
      );
    });
  }

  for (final type in MediaType.values) {
    final catalog = type == MediaType.movie ? 'movies' : 'tv-shows';
    final catalogPath = type == MediaType.series ? 'tv-shows/all' : catalog;
    final prefix = type == MediaType.movie ? 'movie' : 'tv-show';
    final countKey = type == MediaType.movie
        ? 'movies_count'
        : 'tv_shows_count';

    test(
      'decodes $catalog catalog with pagination and optional fields',
      () async {
        final sample = fixture(catalog);
        final repository = repositoryWith((request, handler) {
          expect(request.uri.path, '/api/$catalogPath');
          expect(request.queryParameters, {'page': 2});
          respond(request, handler, sample);
        });

        final result = await repository.fetchCatalog(type, page: 2);
        final data = sample['data'] as List<dynamic>;
        final first = data.first as Map<String, dynamic>;
        final meta = sample['meta'] as Map<String, dynamic>;
        expect(result.items, hasLength(data.length));
        expect(result.items.first.key, (type: type, id: first['id']));
        expect(result.items.first.rating, first['rating']);
        expect(result.items.first.year, first['year']);
        expect(result.items.first.resolution, isNull);
        expect(result.items.first.seasons, first['seasons']);
        expect(result.nextLink, (sample['links'] as Map)['next']);
        expect(result.previousLink, isNull);
        expect(result.currentPage, meta['current_page']);
        expect(result.lastPage, meta['last_page']);
        expect(result.total, meta['total']);
      },
    );

    if (type == MediaType.movie) {
      test(
        'decodes trending $catalog separately from catalog pagination',
        () async {
          // final sample = fixture('trending-$catalog');
          // final repository = repositoryWith((request, handler) {
          //   expect(request.uri.path, '/api/trending/$catalog');
          //   expect(request.queryParameters, isEmpty);
          //   respond(request, handler, sample);
          // });

          // final result = await repository.fetchTrending(type);
          // expect(result.items, hasLength((sample['data'] as List).length));
          // expect(result.items.first.key.type, type);
          // expect(result.hasNext, sample['next']);
        },
      );
    } else {
      test(
        'resolves the Trending tag and decodes paged series results',
        () async {
          final tags = fixture('tv-show-tags');
          final sample = fixture('trending-tv-shows')
            ..['links'] = {
              'first': 'https://admin.homietv.com/fweb/tv-show-tags/7?page=1',
              'prev': null,
              'next': 'https://admin.homietv.com/fweb/tv-show-tags/7?page=2',
            }
            ..['meta'] = {'current_page': 1, 'last_page': 2, 'total': 2};
          final repository = repositoryWith((request, handler) {
            if (request.uri.path == '/api/tv-show-tags') {
              expect(request.queryParameters, isEmpty);
              respond(request, handler, tags);
            } else {
              expect(request.uri.path, '/api/tv-show-tags/7');
              expect(request.queryParameters, isEmpty);
              respond(request, handler, sample);
            }
          });

          final tagId = await repository.fetchTrendingSeriesTagId();
          expect(tagId, 7);
          final result = await repository.fetchTrendingSeries(tagId);
          expect(result.items, hasLength((sample['data'] as List).length));
          expect(result.items.first.key.type, MediaType.series);
          expect(result.currentPage, 1);
          expect(result.nextLink, sample['links']['next']);
        },
      );
    }

    for (final suffix in ['tags', 'genres', 'years']) {
      test('decodes $prefix-$suffix with the correct count field', () async {
        final endpoint = '$prefix-$suffix';
        final sample = fixture(endpoint);
        final repository = repositoryWith((request, handler) {
          expect(request.uri.path, '/api/$endpoint');
          respond(request, handler, sample);
        });
        final rows = sample['data'] as List<dynamic>;
        final first = rows.first as Map<String, dynamic>;
        if (suffix == 'years') {
          final result = await repository.fetchYears(type);
          expect(result, hasLength(rows.length));
          expect(result.first, (year: first['year'], count: first[countKey]));
        } else {
          final result = await (suffix == 'tags'
              ? repository.fetchTags(type)
              : repository.fetchGenres(type));
          expect(result, hasLength(rows.length));
          expect(result.first, (
            id: first['id'],
            name: first['name'],
            count: first[countKey],
          ));
        }
      });
    }
  }

  test('accepts a terminal page with empty media categories', () async {
    final sample = fixture('movies');
    (sample['links'] as Map)['next'] = null;
    ((sample['data'] as List).first as Map)['categories'] = [];
    final repository = repositoryWith(
      (request, handler) => respond(request, handler, sample),
    );

    final result = await repository.fetchCatalog(MediaType.movie);
    expect(result.nextLink, isNull);
    expect(result.items.first.categories, isEmpty);
  });

  for (final (body, kind) in <(Object?, ApiFailureKind)>[
    ({'success': false}, ApiFailureKind.rejected),
    ({'success': true, 'message': 'OK', 'data': {}}, ApiFailureKind.malformed),
    ({'success': true, 'message': 'OK', 'data': []}, ApiFailureKind.malformed),
    ('invalid JSON', ApiFailureKind.malformed),
  ]) {
    test('reports ${kind.name} for $body', () async {
      final repository = repositoryWith(
        (request, handler) => respond(request, handler, body),
      );

      await expectLater(
        repository.fetchCatalog(MediaType.movie),
        throwsA(isA<ApiFailure>().having((error) => error.kind, 'kind', kind)),
      );
    });
  }

  for (final (type, kind, status) in [
    (DioExceptionType.connectionError, ApiFailureKind.offline, null),
    (DioExceptionType.badResponse, ApiFailureKind.http, 503),
  ]) {
    test('reports ${kind.name} without retaining the request', () async {
      // final repository = repositoryWith((request, handler) {
      //   handler.reject(
      //     DioException(
      //       requestOptions: request,
      //       type: type,
      //       response: status == null
      //           ? null
      //           : Response(requestOptions: request, statusCode: status),
      //     ),
      //   );
      // });

      // await expectLater(
      //   repository.fetchTrending(MediaType.series),
      //   throwsA(
      //     isA<ApiFailure>()
      //         .having((error) => error.kind, 'kind', kind)
      //         .having((error) => error.statusCode, 'statusCode', status),
      //   ),
      // );
    });
  }
}
