// import 'package:hive/hive.dart';
// import 'package:injectable/injectable.dart';

// @module
// abstract class HiveModule {
//   @preResolve
//   @Named(HiveName.returnTaskBox)
//   @singleton
//   Future<Box<ReturnTask>> provideReturnTaskBox() async {
//     if (!Hive.isAdapterRegistered(ReturnTaskAdapter().typeId)) {
//       Hive.registerAdapter(ReturnTaskAdapter());
//     }
//     return await HiveBoxOpener.openEncryptedBox<ReturnTask>(
//       HiveName.returnTaskBox,
//     );
//   }
// }
