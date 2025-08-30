import 'package:zilmoney/models/response_model.dart';

abstract class GetUsersRepo {
  Future<ResponseModel?> getUsers();
}
