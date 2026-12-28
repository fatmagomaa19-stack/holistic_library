import 'package:dio/dio.dart';
import 'package:holistic_library/model/auth_model.dart';

class AuthService {
  static Dio dio=Dio();
  static Future<AuthModel> login({required String email,required String password}) async{
    try{
      Response response= await dio.post("https://librarysystemflutterteam.runasp.net/api/Registration/SignIn",data:{
        "email":email,
        "password":password
      });
      return AuthModel.fromJson(response.data);
    }
    on DioException catch(dioerror){
      throw  Exception(dioerror.message);
    }
    catch(othererror){
            throw  Exception(othererror.toString());

    }
  }
  static Future<AuthModel> register ({required String name,required String email,required String phone,required String password}) async{
    try{
      Response response=await dio.post("https://librarysystemflutterteam.runasp.net/api/Registration/SignUp",data:{
        "name":name,
        "email":email,
        "phone":phone,
         "password":password
      });
      print(response.statusCode);
print(response.data);
           return AuthModel.fromJson(response.data);

    }
     on DioException catch(dioerror){
      throw  Exception(dioerror.message);
    }
    catch(othererror){
            throw  Exception(othererror.toString());

    }
  }
}