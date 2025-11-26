import 'package:flutter/material.dart';
import '../services/api_servis.dart';
import '../widgets/kategorii_card.dart';
import '../screens/ekran_kategorii.dart';
import '../screens/ekran_jadenja.dart';
import '../models/kategorii.dart';


class PocetenEkran extends StatefulWidget{
  const PocetenEkran({super.key});

  @override
  State<PocetenEkran> createState()=>_PocetenEkranState();
}




class _PocetenEkranState extends State<PocetenEkran>{
  final ApiServis apiService=ApiServis();
  List<Kategorii> categories=[];
  List<Kategorii> filteredCategories=[];

  @override
  void initState(){
    super.initState();
    fetchKategorija();
  }

  Future<void> fetchKategorija()async{
    final data=await apiService.getKategorija();
    setState((){
      categories=data;
      filteredCategories=data;
    });
  }

  void PrebarajKategorija(String query){
    final results=categories.where((c) => c.name.toLowerCase().contains(query.toLowerCase())).toList();
    setState(() {
      filteredCategories= results;
    });
  }

  Future<void> randomRecept() async{
    final meal =await apiService.getRandomRecept();
    if(!mounted) return;
    Navigator.push(
      context,
      MaterialPageRoute(builder:(_) => EkranSoJadenja(mealId: meal.id)),
    );
  }

  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar:AppBar(
        title: const Text('Categories'),
        actions:[
          IconButton(
            icon: const Icon(Icons.casino),
            onPressed: randomRecept,
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              onChanged: PrebarajKategorija,
              decoration: const InputDecoration(labelText: 'Search Category', border: OutlineInputBorder()),
            ),
          ),
          Expanded(
            child: GridView.builder(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2),
              itemCount: filteredCategories.length,
              itemBuilder: (context, index){
                final category = filteredCategories[index];
                return KategoriiCard(
                  category: category,
                  onTap: (){
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder:(_)=>EkranSoKategorii(categoryName: category.name)),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}