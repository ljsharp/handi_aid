import 'dart:developer';

class Failure implements Exception {
  String? message;
  Failure(this.message);
}

class ServerFailure extends Failure {
  ServerFailure.getMessage(String super.message);
}

class CacheFailure extends Failure {
  CacheFailure(String super.message);
}

class NetworkFailure extends Failure {
  NetworkFailure(String super.message);
}
