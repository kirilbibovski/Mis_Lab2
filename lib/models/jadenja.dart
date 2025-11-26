class Jadenje{
  final String id;
  final String name;
  final String thumbnail;
  final String instructions;
  final List<String> ingredients;
  final String? youtube;

  Jadenje({
    required this.id,
    required this.name,
    required this.thumbnail,
    this.instructions='',
    this.ingredients=const [],
    this.youtube,
  });


  factory Jadenje.fromJson(Map<String,dynamic> json){
    List<String> ingredientsList=[];
    for (int i = 1; i <= 20; i++){
      final ingredient=json['strIngredient$i'];
      final measure=json['strMeasure$i'];
      if (ingredient!=null && ingredient.isNotEmpty){
        ingredientsList.add('$ingredient- $measure');
      }
    }

    return Jadenje(
      id: json['idMeal'],
      name: json['strMeal'],
      thumbnail: json['strMealThumb'],
      instructions: json['strInstructions'] ?? '',
      ingredients: ingredientsList,
      youtube: json['strYoutube'],
    );
  }
}