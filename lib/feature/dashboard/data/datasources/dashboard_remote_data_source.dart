import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

abstract class DashboardRemoteDataSource {}

@Injectable(as: DashboardRemoteDataSource)
class DashboardRemoteDataSourceImpl implements DashboardRemoteDataSource {
  final Dio dio;

  DashboardRemoteDataSourceImpl({required this.dio});
}
