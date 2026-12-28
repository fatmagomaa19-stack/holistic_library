import 'package:flutter/material.dart';
import 'package:holistic_library/model/auth_model.dart';
import 'package:holistic_library/service/auth_service.dart';

class AuthProvider extends ChangeNotifier{
  AuthModel? auth;
  Future<bool> loginpro({required String email,required String password}) async{
    final response=await AuthService.login(email: email, password: password);
    auth=response;
    return response.statusCode;
  }
  Future<bool>registerpro  ({required String name,required String email,required String phone,required String password}) async{
    final response=await AuthService.register(name: name, email: email, phone: phone, password: password);
    auth=response;
    return response.statusCode;
  }
}