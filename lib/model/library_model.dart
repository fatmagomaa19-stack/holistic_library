
class LibraryModel {
  final int Id;
  final String imageUrl;
  final num price;
  final String title;
  final String author;
  final String description;
  final num rate;

  LibraryModel({required this.Id, required this.imageUrl, required this.price, required this.title, required this.author, required this.description, required this.rate});

}
class Books{
  final List<LibraryModel>books;

  Books({required this.books});
   factory Books.fromJson(List json){
    List<LibraryModel>templist= json.map<LibraryModel>(
      (book){
        return  LibraryModel(Id: book["id"], imageUrl:  book["imageUrl"], price:  book["price"], title:  book["title"], author:  book["author"], description:  book["description"], rate:  book["rate"]);
      }
    ).toList();
    return Books(books: templist);
   }
}
