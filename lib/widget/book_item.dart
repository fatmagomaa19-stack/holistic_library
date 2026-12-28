import 'package:flutter/material.dart';
import 'package:holistic_library/model/library_model.dart';
import 'package:holistic_library/screen/details_screen.dart';

class BookItem extends StatelessWidget {
  LibraryModel item;
  BookItem({super.key,required this.item});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 8,
      shape: RoundedRectangleBorder(borderRadius: .circular(30)),
      child: GestureDetector(
        onTap: (){
          Navigator.push(context, MaterialPageRoute(builder: (context) => DetailsScreen(details: item,),));
        },
        child: ListTile(
          leading: CircleAvatar(child: Image.network(item.imageUrl,width: 100,height: 100,errorBuilder: (context, error, stackTrace) => Icon(Icons.broken_image),)),
          title: Text(item.title,style: TextStyle(fontWeight: .bold,color: Colors.black),),
          subtitle: Text("${item.price}\$",style: TextStyle(color: Colors.green,fontWeight: .bold),),
          trailing: Row(
              mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.star,color: Colors.yellow,size: 20,),
              SizedBox(width: 2,),
              Text("${item.rate}")
            ],
          ),
        ),
      ),
    );
  }
}