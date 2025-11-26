class Kategorii{
  final String id;
  final String name;
  final String thumbnail;
  final String description;


  Kategorii({
    required this.id,
    required this.name,
    required this.thumbnail,
    required this.description,
  });


  factory Kategorii.fromJson(Map<String, dynamic> json){
    return Kategorii(
      id: json['idCategory'],
      name: json['strCategory'],
      thumbnail: json['strCategoryThumb'],
      description: json['strCategoryDescription'],
    );
  }
}