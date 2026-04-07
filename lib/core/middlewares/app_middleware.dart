library;

import 'package:flutter/material.dart';
import 'package:get/get.dart';

abstract class AppMiddleware extends GetMiddleware {
  @override
  int? priority;
  
  AppMiddleware({this.priority});
  
  @override
  RouteSettings? redirect(String? route) {
    return null;
  }
  
  @override
  GetPageBuilder? onPageBuildStart(GetPageBuilder? page) {
    return page;
  }
  
  @override
  Widget onPageBuilt(Widget page) {
    return page;
  }
}

class AuthMiddleware extends AppMiddleware {
  @override
  int? priority = 1;
  
  final bool requireAuth;
  final String redirectTo;
  
  AuthMiddleware({
    this.requireAuth = true,
    this.redirectTo = '/login',
  });
  
  @override
  RouteSettings? redirect(String? route) {
    final isAuthenticated = _checkAuth();
    
    if (requireAuth && !isAuthenticated) {
      return RouteSettings(name: redirectTo);
    }
    
    if (!requireAuth && isAuthenticated) {
      return RouteSettings(name: '/home');
    }
    
    return null;
  }
  
  bool _checkAuth() {
    return false;
  }
}

class NetworkMiddleware extends AppMiddleware {
  @override
  int? priority = 0;
  
  @override
  Widget onPageBuilt(Widget page) {
    return page;
  }
}

class LogMiddleware extends AppMiddleware {
  @override
  int? priority = 2;
  
  @override
  GetPageBuilder? onPageBuildStart(GetPageBuilder? page) {
    print('[Router] Navigating to: ${Get.currentRoute}');
    return page;
  }
}
