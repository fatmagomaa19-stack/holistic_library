import 'package:flutter/material.dart';
import 'package:holistic_library/model/library_model.dart';

class DetailsScreen extends StatelessWidget {
  LibraryModel details;
  DetailsScreen({super.key,required this.details});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
     appBar: AppBar(
        backgroundColor: Colors.brown,
        centerTitle: true,
        title: Text("Book Details",style: TextStyle(color: Colors.white,fontWeight: .bold),),
      ),
      body: Center(
        child: Card(
          elevation: 10,
          shape: RoundedRectangleBorder(borderRadius: .circular(30)),
          child: Column(
            crossAxisAlignment: .center,
            mainAxisAlignment: .center,
            children: [
              Image.network(details.imageUrl,width: 200,height: 200,errorBuilder: (context, error, stackTrace) => Icon(Icons.broken_image),),
              SizedBox(height: 5,),
              Text(details.title,style:TextStyle(color: Colors.black,fontWeight: .bold),),
               SizedBox(height: 5,),
               Text(" Writen by : ${details.author}",style:TextStyle(color: Colors.grey.shade600,fontWeight: .bold),),
                 SizedBox(height: 5,),
                 Text("Price: ${ details.price}\$",style:TextStyle(color: Colors.green,fontWeight: .bold),),
                     SizedBox(height: 10,),
                     Text(details.description,maxLines: 2,textAlign: .center,style: TextStyle(color: Colors.black),)
            ],
          ),
        
        ),
      ),
    );
  }
}