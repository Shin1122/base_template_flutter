/// 网络请求服务类
/// 
/// 【文件作用】
/// 基于Dio封装的网络请求服务
/// 提供统一的请求拦截、错误处理和日志记录
/// 
/// 【使用场景】
/// - 发起HTTP请求（GET、POST、PUT、DELETE等）
/// - 处理API响应
/// - 统一错误处理
/// - 请求日志记录
/// 
/// 【设计理念】
/// - 单例模式确保全局只有一个Dio实例
/// - 拦截器统一处理请求/响应/错误
/// - 支持请求超时配置
/// 
/// 【注意事项】
/// - 使用前需先设置AppConfig.apiBaseUrl
/// - 生产环境建议关闭详细日志
/// - 敏感信息不要打印在日志中
/// 
/// 【使用示例】
/// ```dart
/// // 初始化（在main.dart中调用）
/// ApiService().init();
/// 
/// // GET请求
/// final response = await ApiService().get('/users');
/// 
/// // POST请求
/// final response = await ApiService().post('/login', data: {
///   'username': 'admin',
///   'password': '123456',
/// });
/// ```
import 'package:dio/dio.dart';
import '../constants/app_config.dart';
import '../utils/app_logger.dart';

/// 网络请求服务类
/// 
/// 封装Dio，提供统一的网络请求接口
class ApiService {
  /// 私有构造函数，配合工厂构造函数实现单例
  ApiService._internal();

  /// 单例实例
  /// 
  /// 使用工厂构造函数返回同一个实例
  /// 确保全局只有一个ApiService对象
  static final ApiService _instance = ApiService._internal();
  
  /// 工厂构造函数
  /// 
  /// 每次调用都返回同一个实例
  factory ApiService() => _instance;

  /// Dio实例
  /// 
  /// 在init()方法中初始化
  /// 配置了基础URL、超时时间、拦截器等
  late final Dio _dio;

  /// 获取Dio实例
  /// 
  /// 【返回值】
  /// 返回配置好的Dio实例
  /// 
  /// 【使用场景】
  /// 当需要使用Dio的高级功能时，可通过此属性访问
  /// 如：下载文件、上传文件、取消请求等
  /// 
  /// 【示例】
  /// ```dart
  /// // 下载文件
  /// await ApiService().dio.download(url, savePath);
  /// 
  /// // 取消请求
  /// CancelToken cancelToken = CancelToken();
  /// ApiService().dio.get('/data', cancelToken: cancelToken);
  /// cancelToken.cancel('用户取消');
  /// ```
  Dio get dio => _dio;

  /// 初始化Dio配置
  /// 
  /// 【调用时机】
  /// 在main.dart的runApp之前调用
  /// 确保在发起请求前完成初始化
  /// 
  /// 【配置内容】
  /// - 基础URL：从AppConfig获取
  /// - 连接超时：30秒
  /// - 接收超时：30秒
  /// - 发送超时：30秒
  /// - 请求拦截器：日志记录
  /// - 响应拦截器：日志记录
  /// - 错误拦截器：统一错误处理
  /// 
  /// 【示例】
  /// ```dart
  /// void main() async {
  ///   WidgetsFlutterBinding.ensureInitialized();
  ///   ApiService().init();
  ///   runApp(MyApp());
  /// }
  /// ```
  void init() {
    _dio = Dio(
      BaseOptions(
        /// API基础地址
        /// 从AppConfig读取，支持动态配置
        baseUrl: AppConfig.apiBaseUrl,
        
        /// 连接超时时间
        /// 建立连接的最大等待时间
        connectTimeout: const Duration(seconds: 30),
        
        /// 接收超时时间
        /// 接收数据的最大等待时间
        receiveTimeout: const Duration(seconds: 30),
        
        /// 发送超时时间
        /// 发送数据的最大等待时间
        sendTimeout: const Duration(seconds: 30),
        
        /// 请求头
        /// 可在此添加公共请求头
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      ),
    );

    /// 添加请求拦截器
    /// 
    /// 【拦截器作用】
    /// - onRequest: 请求发送前的处理（如添加token）
    /// - onResponse: 响应接收后的处理（如数据转换）
    /// - onError: 错误发生时的处理（如统一错误提示）
    _dio.interceptors.add(
      InterceptorsWrapper(
        /// 请求拦截器
        /// 
        /// 【功能】
        /// - 打印请求日志
        /// - 添加公共请求头
        /// - 添加认证token
        onRequest: (options, handler) {
          /// 打印请求信息
          /// 包括请求方法和URL
          AppLogger.debug('REQUEST[${options.method}] => ${options.uri}');
          
          /// 可在此添加token
          /// ```dart
          /// final token = StorageService.read<String>('token');
          /// if (token != null) {
          ///   options.headers['Authorization'] = 'Bearer $token';
          /// }
          /// ```
          
          /// 继续请求
          return handler.next(options);
        },
        
        /// 响应拦截器
        /// 
        /// 【功能】
        /// - 打印响应日志
        /// - 统一处理响应数据
        onResponse: (response, handler) {
          /// 打印响应信息
          /// 包括状态码和响应数据
          AppLogger.debug('RESPONSE[${response.statusCode}] => ${response.data}');
          
          /// 继续处理响应
          return handler.next(response);
        },
        
        /// 错误拦截器
        /// 
        /// 【功能】
        /// - 打印错误日志
        /// - 统一错误处理
        /// - 错误重试
        onError: (error, handler) {
          /// 打印错误信息
          /// 包括状态码和错误消息
          AppLogger.error('ERROR[${error.response?.statusCode}] => ${error.message}');
          
          /// 可在此统一处理错误
          /// 如：token过期自动跳转登录页
          /// ```dart
          /// if (error.response?.statusCode == 401) {
          ///   Get.offAllNamed(Routes.login);
          /// }
          /// ```
          
          /// 继续处理错误
          return handler.next(error);
        },
      ),
    );
  }

  /// GET请求
  /// 
  /// 【参数】
  /// - path: 请求路径，会拼接在baseUrl后面
  /// - queryParameters: 查询参数，会拼接在URL后面
  /// 
  /// 【返回值】
  /// 返回Response对象，包含响应数据
  /// 
  /// 【示例】
  /// ```dart
  /// // 无参数请求
  /// final response = await ApiService().get('/users');
  /// 
  /// // 带查询参数
  /// final response = await ApiService().get('/users', queryParameters: {
  ///   'page': 1,
  ///   'limit': 20,
  /// });
  /// 
  /// // 解析响应数据
  /// final List users = response.data['data'];
  /// ```
  Future<Response> get(String path, {Map<String, dynamic>? queryParameters}) async {
    return await _dio.get(path, queryParameters: queryParameters);
  }

  /// POST请求
  /// 
  /// 【参数】
  /// - path: 请求路径
  /// - data: 请求体数据，会被序列化为JSON
  /// - queryParameters: 查询参数
  /// 
  /// 【返回值】
  /// 返回Response对象
  /// 
  /// 【示例】
  /// ```dart
  /// // 登录请求
  /// final response = await ApiService().post('/login', data: {
  ///   'username': 'admin',
  ///   'password': '123456',
  /// });
  /// 
  /// // 创建资源
  /// final response = await ApiService().post('/users', data: {
  ///   'name': 'John',
  ///   'email': 'john@example.com',
  /// });
  /// ```
  Future<Response> post(String path, {dynamic data, Map<String, dynamic>? queryParameters}) async {
    return await _dio.post(path, data: data, queryParameters: queryParameters);
  }

  /// PUT请求
  /// 
  /// 【参数】
  /// - path: 请求路径
  /// - data: 请求体数据
  /// - queryParameters: 查询参数
  /// 
  /// 【返回值】
  /// 返回Response对象
  /// 
  /// 【使用场景】
  /// 用于更新资源
  /// 
  /// 【示例】
  /// ```dart
  /// // 更新用户信息
  /// final response = await ApiService().put('/users/1', data: {
  ///   'name': 'John Doe',
  /// });
  /// ```
  Future<Response> put(String path, {dynamic data, Map<String, dynamic>? queryParameters}) async {
    return await _dio.put(path, data: data, queryParameters: queryParameters);
  }

  /// DELETE请求
  /// 
  /// 【参数】
  /// - path: 请求路径
  /// - data: 请求体数据（某些API需要）
  /// - queryParameters: 查询参数
  /// 
  /// 【返回值】
  /// 返回Response对象
  /// 
  /// 【使用场景】
  /// 用于删除资源
  /// 
  /// 【示例】
  /// ```dart
  /// // 删除用户
  /// final response = await ApiService().delete('/users/1');
  /// ```
  Future<Response> delete(String path, {dynamic data, Map<String, dynamic>? queryParameters}) async {
    return await _dio.delete(path, data: data, queryParameters: queryParameters);
  }

  /// 上传文件
  /// 
  /// 【参数】
  /// - path: 上传接口路径
  /// - filePath: 本地文件路径
  /// - fieldName: 表单字段名，默认为'file'
  /// - onSendProgress: 上传进度回调
  /// 
  /// 【返回值】
  /// 返回Response对象
  /// 
  /// 【示例】
  /// ```dart
  /// final response = await ApiService().uploadFile(
  ///   '/upload',
  ///   '/path/to/file.jpg',
  ///   onSendProgress: (sent, total) {
  ///     print('上传进度: ${(sent / total * 100).toStringAsFixed(0)}%');
  ///   },
  /// );
  /// ```
  Future<Response> uploadFile(
    String path,
    String filePath, {
    String fieldName = 'file',
    ProgressCallback? onSendProgress,
  }) async {
    final formData = FormData.fromMap({
      fieldName: await MultipartFile.fromFile(filePath),
    });
    return await _dio.post(path, data: formData, onSendProgress: onSendProgress);
  }
}
