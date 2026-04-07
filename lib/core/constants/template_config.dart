library;

class TemplateConfig {
  TemplateConfig._();
  
  static bool enableNetworkMonitor = true;
  static bool enableGlobalLoading = true;
  static bool enablePermissionService = true;
  static bool enableCacheService = true;
  static bool enableI18n = true;
  
  static String defaultLoadingText = '加载中...';
  static Duration defaultCacheDuration = const Duration(hours: 1);
  static int defaultPageSize = 20;
  static int maxRetryCount = 3;
  static Duration requestTimeout = const Duration(seconds: 30);
  
  static bool enableShimmerSkeleton = true;
  static bool enablePullToRefresh = true;
  static bool enableLoadMore = true;
  
  static bool enableSearchPage = true;
  static bool enableWebviewPage = true;
  
  static bool enableAuthMiddleware = true;
  static bool enableNetworkMiddleware = true;
  static bool enableLogMiddleware = true;
  
  static String loginRoute = '/login';
  static String homeRoute = '/home';
  
  static void configure({
    bool? enableNetworkMonitor,
    bool? enableGlobalLoading,
    bool? enablePermissionService,
    bool? enableCacheService,
    bool? enableI18n,
    String? defaultLoadingText,
    Duration? defaultCacheDuration,
    int? defaultPageSize,
    int? maxRetryCount,
    Duration? requestTimeout,
    bool? enableShimmerSkeleton,
    bool? enablePullToRefresh,
    bool? enableLoadMore,
    bool? enableSearchPage,
    bool? enableWebviewPage,
    bool? enableAuthMiddleware,
    bool? enableNetworkMiddleware,
    bool? enableLogMiddleware,
    String? loginRoute,
    String? homeRoute,
  }) {
    TemplateConfig.enableNetworkMonitor = enableNetworkMonitor ?? TemplateConfig.enableNetworkMonitor;
    TemplateConfig.enableGlobalLoading = enableGlobalLoading ?? TemplateConfig.enableGlobalLoading;
    TemplateConfig.enablePermissionService = enablePermissionService ?? TemplateConfig.enablePermissionService;
    TemplateConfig.enableCacheService = enableCacheService ?? TemplateConfig.enableCacheService;
    TemplateConfig.enableI18n = enableI18n ?? TemplateConfig.enableI18n;
    TemplateConfig.defaultLoadingText = defaultLoadingText ?? TemplateConfig.defaultLoadingText;
    TemplateConfig.defaultCacheDuration = defaultCacheDuration ?? TemplateConfig.defaultCacheDuration;
    TemplateConfig.defaultPageSize = defaultPageSize ?? TemplateConfig.defaultPageSize;
    TemplateConfig.maxRetryCount = maxRetryCount ?? TemplateConfig.maxRetryCount;
    TemplateConfig.requestTimeout = requestTimeout ?? TemplateConfig.requestTimeout;
    TemplateConfig.enableShimmerSkeleton = enableShimmerSkeleton ?? TemplateConfig.enableShimmerSkeleton;
    TemplateConfig.enablePullToRefresh = enablePullToRefresh ?? TemplateConfig.enablePullToRefresh;
    TemplateConfig.enableLoadMore = enableLoadMore ?? TemplateConfig.enableLoadMore;
    TemplateConfig.enableSearchPage = enableSearchPage ?? TemplateConfig.enableSearchPage;
    TemplateConfig.enableWebviewPage = enableWebviewPage ?? TemplateConfig.enableWebviewPage;
    TemplateConfig.enableAuthMiddleware = enableAuthMiddleware ?? TemplateConfig.enableAuthMiddleware;
    TemplateConfig.enableNetworkMiddleware = enableNetworkMiddleware ?? TemplateConfig.enableNetworkMiddleware;
    TemplateConfig.enableLogMiddleware = enableLogMiddleware ?? TemplateConfig.enableLogMiddleware;
    TemplateConfig.loginRoute = loginRoute ?? TemplateConfig.loginRoute;
    TemplateConfig.homeRoute = homeRoute ?? TemplateConfig.homeRoute;
  }
}
