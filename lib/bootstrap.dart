// import 'package:auth/auth.dart';
import 'package:common_base/common_base.dart';
import 'package:dmtt/app.dart';
import 'package:flutter/material.dart';
import 'package:home/home.dart';
import 'package:orders/orders.dart';
import 'package:profile/profile.dart';

Future<void> initializeApp({Flavor? flavor}) async {
  AppFlavor.flavor = flavor;
  WidgetsFlutterBinding.ensureInitialized();

  final coreDiModule = CoreDiModule();
  final ProfileDiModule profileDiModule = ProfileDiModule();
  final OrdersDiModule ordersDiModule = OrdersDiModule();
  // final AccountDiModule accountDiModule = AccountDiModule();

  await BaseDiModule.initDi(coreDiModule);
  await BaseDiModule.initDi(ordersDiModule);
  // await BaseDiModule.initDi(accountDiModule);
  await BaseDiModule.initDi(profileDiModule);

  await coreDiModule.get<HomeLocalDataSource>().initObjectBox();
  await ordersDiModule.get<OrderLocalDataSource>().initObjectBox();
  // await accountDiModule.get<LoginLocaleDataSource>().initObjectBox();

  runApp(
    App(
      coreDiModule: coreDiModule,
      profileDiModule: profileDiModule,
      ordersDiModule: ordersDiModule,
    ),
  );
}
