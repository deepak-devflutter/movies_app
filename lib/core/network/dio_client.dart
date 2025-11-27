import 'package:dio/dio.dart';
import 'package:logger/logger.dart';
import '../constants/api_constants.dart';

Dio createDio() {
  final dio = Dio(
    BaseOptions(
      baseUrl: ApiConstants.baseUrl,
      connectTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 30),
      sendTimeout: const Duration(seconds: 30),
      headers: {
        'Authorization': 'Bearer ${ApiConstants.accessToken}',
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
      validateStatus: (status) {
        // Accept all status codes to handle errors manually
        return status != null && status < 500;
      },
    ),
  );

  // Add interceptors
  dio.interceptors.add(_createLoggingInterceptor());
  dio.interceptors.add(_createApiKeyInterceptor());
  dio.interceptors.add(_createErrorInterceptor());

  return dio;
}

// Logging Interceptor - Logs all requests and responses
Interceptor _createLoggingInterceptor() {
  final logger = Logger(
    printer: PrettyPrinter(
      methodCount: 0,
      errorMethodCount: 5,
      lineLength: 75,
      colors: true,
      printEmojis: true,
      printTime: true,
    ),
  );

  return InterceptorsWrapper(
    onRequest: (options, handler) {
      logger.d('━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━');
      logger.d('📤 REQUEST [${options.method}] ${options.uri}');
      logger.d('Headers: ${options.headers}');
      if (options.queryParameters.isNotEmpty) {
        logger.d('Query Parameters: ${options.queryParameters}');
      }
      if (options.data != null) {
        logger.d('Body: ${options.data}');
      }
      logger.d('━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━');
      return handler.next(options);
    },
    onResponse: (response, handler) {
      logger.i('━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━');
      logger.i('📥 RESPONSE [${response.statusCode}] ${response.requestOptions.uri}');
      logger.i('Data: ${response.data}');
      logger.i('━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━');
      return handler.next(response);
    },
    onError: (error, handler) {
      logger.e('━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━');
      logger.e('❌ ERROR [${error.response?.statusCode}] ${error.requestOptions.uri}');
      logger.e('Message: ${error.message}');
      if (error.response != null) {
        logger.e('Response: ${error.response?.data}');
      }
      logger.e('━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━');
      return handler.next(error);
    },
  );
}

// API Key Interceptor - Adds API key to all requests
Interceptor _createApiKeyInterceptor() {
  return InterceptorsWrapper(
    onRequest: (options, handler) {
      // Add API key to query parameters
      options.queryParameters['api_key'] = ApiConstants.apiKey;
      return handler.next(options);
    },
  );
}

// Error Interceptor - Handles common errors
Interceptor _createErrorInterceptor() {
  return InterceptorsWrapper(
    onError: (error, handler) {
      String errorMessage = 'An error occurred';

      if (error.type == DioExceptionType.connectionTimeout) {
        errorMessage = 'Connection timeout. Please check your internet connection.';
      } else if (error.type == DioExceptionType.receiveTimeout) {
        errorMessage = 'Server is taking too long to respond.';
      } else if (error.type == DioExceptionType.sendTimeout) {
        errorMessage = 'Failed to send request. Please try again.';
      } else if (error.type == DioExceptionType.connectionError) {
        errorMessage = 'No internet connection. Please check your network.';
      } else if (error.response != null) {
        final statusCode = error.response?.statusCode;

        switch (statusCode) {
          case 400:
            errorMessage = 'Bad request. Please check your input.';
            break;
          case 401:
            errorMessage = 'Unauthorized. Please check your API key.';
            break;
          case 403:
            errorMessage = 'Forbidden. You don\'t have permission.';
            break;
          case 404:
            errorMessage = 'Resource not found.';
            break;
          case 429:
            errorMessage = 'Too many requests. Please try again later.';
            break;
          case 500:
            errorMessage = 'Server error. Please try again later.';
            break;
          case 503:
            errorMessage = 'Service unavailable. Please try again later.';
            break;
          default:
            errorMessage = 'Error $statusCode: ${error.message}';
        }
      } else {
        errorMessage = error.message ?? 'Unknown error occurred';
      }

      // Create a new error with user-friendly message
      final modifiedError = DioException(
        requestOptions: error.requestOptions,
        response: error.response,
        type: error.type,
        error: error.error,
        message: errorMessage,
      );

      return handler.next(modifiedError);
    },
  );
}

// Optional: Retry Interceptor (Retries failed requests)
class RetryInterceptor extends Interceptor {
  final Dio dio;
  final int maxRetries;
  final Duration retryDelay;

  RetryInterceptor({
    required this.dio,
    this.maxRetries = 3,
    this.retryDelay = const Duration(seconds: 1),
  });

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    final shouldRetry = err.type == DioExceptionType.connectionTimeout ||
        err.type == DioExceptionType.receiveTimeout ||
        err.type == DioExceptionType.connectionError;

    if (!shouldRetry) {
      return handler.next(err);
    }

    var retries = 0;
    final maxAttempts = maxRetries;

    while (retries < maxAttempts) {
      try {
        retries++;
        Logger().w('🔄 Retrying request ($retries/$maxAttempts)...');

        await Future.delayed(retryDelay * retries);

        final response = await dio.fetch(err.requestOptions);
        return handler.resolve(response);
      } on DioException catch (e) {
        if (retries >= maxAttempts) {
          Logger().e('❌ Max retries reached. Request failed.');
          return handler.next(e);
        }
      }
    }

    return handler.next(err);
  }
}

// Optional: Cache Interceptor (Caches GET requests)
class CacheInterceptor extends Interceptor {
  final Map<String, Response> _cache = {};
  final Duration cacheDuration;

  CacheInterceptor({this.cacheDuration = const Duration(minutes: 5)});

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    // Only cache GET requests
    if (options.method != 'GET') {
      return handler.next(options);
    }

    final cacheKey = _getCacheKey(options);
    final cachedResponse = _cache[cacheKey];

    if (cachedResponse != null) {
      Logger().i('💾 Returning cached response for: ${options.uri}');
      return handler.resolve(cachedResponse);
    }

    return handler.next(options);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    // Only cache successful GET requests
    if (response.requestOptions.method == 'GET' &&
        response.statusCode == 200) {
      final cacheKey = _getCacheKey(response.requestOptions);
      _cache[cacheKey] = response;

      // Clear cache after duration
      Future.delayed(cacheDuration, () {
        _cache.remove(cacheKey);
      });
    }

    return handler.next(response);
  }

  String _getCacheKey(RequestOptions options) {
    return '${options.uri}_${options.queryParameters}';
  }

  void clearCache() {
    _cache.clear();
    Logger().i('🗑️ Cache cleared');
  }
}

// Helper: Create Dio with Retry (Optional)
Dio createDioWithRetry() {
  final dio = createDio();

  // Add retry interceptor
  dio.interceptors.add(RetryInterceptor(
    dio: dio,
    maxRetries: 3,
    retryDelay: const Duration(seconds: 2),
  ));

  return dio;
}

// Helper: Create Dio with Cache (Optional)
Dio createDioWithCache() {
  final dio = createDio();

  // Add cache interceptor
  dio.interceptors.add(CacheInterceptor(
    cacheDuration: const Duration(minutes: 5),
  ));

  return dio;
}