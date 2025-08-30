import 'package:zilmoney/models/response_model.dart';
import 'package:zilmoney/providers/dio_provider.dart';
import 'package:zilmoney/repo/get_users_repo.dart';
import 'package:zilmoney/utils/constants.dart';

class GetAllUsersRepoImp implements GetUsersRepo {
  @override
  Future<ResponseModel?> getUsers() async{
    return await DioProvider.getMethod(ApiConstants.users,header: {
       "Content-Type": "application/json",
    });
  }
  //  Future<ResponseModel?> getUsers() async {
  //   return await DioProvider.getMethod(ApiConstants.users);
  // }

}
