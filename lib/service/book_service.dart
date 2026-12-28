import 'package:dio/dio.dart';
import 'package:holistic_library/model/library_model.dart';

class BookService {
  static Dio dio=Dio();
  static Future<Books> getdata()async{
    try{
      Response response=await dio.get("https://librarysystemflutterteam.runasp.net/api/Book/GetBooks");
      return Books.fromJson(response.data);
    }
      on DioException catch(dioerror){
      throw  Exception(dioerror.message);
    }
    catch(othererror){
            throw  Exception(othererror.toString());

    }
  }
}