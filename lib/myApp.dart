import 'package:flutter/material.dart';
import 'package:movil_trans/core/routes/app_routes.dart';
import 'package:movil_trans/core/theme/app_theme.dart';
import 'package:movil_trans/features/auth/presentation/providers/auth_provider.dart';
import 'package:provider/provider.dart';
import 'package:movil_trans/features/auth/data/datasource/services_auth.dart';
import 'package:movil_trans/features/auth/data/repository/auth_repository_implement.dart';
import 'package:movil_trans/features/auth/domain/usecases/user_use_case.dart';
import 'package:movil_trans/features/examenes/presentation/providers/create_exam_provider.dart';
import 'package:movil_trans/features/examenes/presentation/providers/exams_list_provider.dart';
import 'package:movil_trans/features/examenes/domain/usecase/exam_use_case.dart';
import 'package:movil_trans/features/examenes/data/repository/exam_repository_impl.dart';
import 'package:movil_trans/features/examenes/data/datasource/exam_remote_datasource.dart';

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
  
        ChangeNotifierProvider(
          create: (_) => AuthProvider(
            UserUseCase(
              AuthRepositoryImplement(
                ServicesAuthImpl(),
              ),
            ),
          ),
        ),

     
        ChangeNotifierProvider(
          create: (_) => CreateExamProvider(
            examUseCase: ExamUseCase(
              ExamRepositoryImpl(
                ExamRemoteDataSourceImpl(),
              ),
            ),
          ),
        ),

      
        ChangeNotifierProvider(
          create: (_) => ExamsListProvider(
            examUseCase: ExamUseCase(
              ExamRepositoryImpl(
                ExamRemoteDataSourceImpl(),
              ),
            ),
          ),
        ),
      ],
      child: MaterialApp(
        title: 'App de Exámenes',
        theme: AppTheme.light,
        initialRoute: AppRoutes.initialRoute,
        navigatorKey: navigatorKey,
        routes: AppRoutes.routes,
      ),
    );
  }
}
