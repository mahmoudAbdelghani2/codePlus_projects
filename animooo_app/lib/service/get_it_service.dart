import 'package:animooo_app/data/dio_services.dart';
import 'package:dio/dio.dart';
//import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';

final getIt = GetIt.instance;

Future<void> setupGetIt() async {
  getIt.registerLazySingleton<Dio>(() => Dio());
  getIt.registerLazySingleton<DioServices>(() => DioServices(getIt<Dio>()));
}
//! in addition to the above code, you can also add extensions for GetIt if needed.
//Examples:
// extension GetItExtension on GetIt {
//   DioServices get dioServices => get<DioServices>();
//   Dio get dio => get<Dio>();
// }

// extension MyTextEditingControllerExtension on TextEditingController {
//   String get text => this.text;
//   String get trimmedText => this.text.trim();
// }
