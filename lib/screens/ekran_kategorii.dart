import 'package:flutter/material.dart';
import '../models/jadenja.dart';
import '../services/api_servis.dart';
import '../widgets/jadenja_card.dart';
import 'ekran_jadenja.dart';


class EkranSoKategorii extends StatefulWidget{
  final String categoryName;
  const EkranSoKategorii({required this.categoryName, super.key});

  @override
  State<EkranSoKategorii> createState() => _EkranSoKategoriiState();
}



class _EkranSoKategoriiState extends State<EkranSoKategorii> {
  final ApiServis apiService = ApiServis();
  List<Jadenje> meals = [];
  List<Jadenje> filteredMeals = [];

  @override
  void initState() {
    super.initState();
    fetchJadenje();
  }


  Future<void> fetchJadenje() async {
    final data = await apiService.getJadnjePoKategorija(widget.categoryName);
    setState(() {
      meals = data;
      filteredMeals = data;
    });
  }

  void PrebarajJadenje(String query) async {
    final results = await apiService.prebarajJadenje(query);
    setState(() {
      filteredMeals = results;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.categoryName),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              onChanged: PrebarajJadenje,
              decoration: const InputDecoration(labelText: 'Search Meal', border: OutlineInputBorder()),
            ),
          ),
          Expanded(
            child: GridView.builder(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2),
              itemCount: filteredMeals.length,
              itemBuilder: (context, index) {
                final meal = filteredMeals[index];
                return JadenjeCard(
                  meal: meal,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => EkranSoJadenja(mealId: meal.id)),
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