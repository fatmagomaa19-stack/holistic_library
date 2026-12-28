import 'package:flutter/material.dart';
import 'package:holistic_library/provider/book_provider.dart';
import 'package:holistic_library/widget/book_item.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.brown,
        centerTitle: true,
        title: Text("Book Store",style: TextStyle(color: Colors.white,fontWeight: .bold),),
      ),
      body: Consumer<BookProvider>(builder: (context, value, child) {
        final data= value.book?.books;
        if(data==null){
          value.getdatapro();
          return Center(child: CircularProgressIndicator());
        }
        else{
          return ListView.builder(itemBuilder: (context, index) {
            return BookItem(item: data[index]);
          },
          itemCount: data.length,
          );
        }
      },),
    );
  }
}