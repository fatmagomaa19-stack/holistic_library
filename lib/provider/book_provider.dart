import 'package:flutter/material.dart';
import 'package:holistic_library/model/library_model.dart';
import 'package:holistic_library/service/book_service.dart';

class BookProvider extends ChangeNotifier {
  Books ? book;
  Future<void> getdatapro() async{
    book= await BookService.getdata();
    notifyListeners();
  }
}