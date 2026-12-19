 
 import 'package:flutter/material.dart';
 import 'package:flutter_less_4/router/app_router.dart';

class Application extends StatelessWidget {
  Application({super.key});

  final AppRouter _appRouter = AppRouter();

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(routerConfig: _appRouter.config());

  }

  
    
  }

  
