import 'package:flutter/material.dart';
import '../services/api_servis.dart';
import '../models/jadenja.dart';
import 'package:url_launcher/url_launcher.dart';


class EkranSoJadenja extends StatefulWidget {
  final String mealId;
  const EkranSoJadenja({required this.mealId, super.key});


  @override
  State<EkranSoJadenja> createState()=> _EkranSoJadenjaState();
}



class _EkranSoJadenjaState extends State<EkranSoJadenja>{
  final ApiServis apiService=ApiServis();
  Jadenje? meal;
  bool isLoading=true;

  @override
  void initState(){
    super.initState();
    fetchJadenje();
  }


  Future<void> fetchJadenje()async {
    final data= await apiService.getDetaliZaJadenje(widget.mealId);
    setState(() {
      meal=data;
      isLoading=false;
    });
  }



  @override
  Widget build(BuildContext context){
    if(isLoading){
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }
    return Scaffold(
      appBar: AppBar(title: Text(meal!.name)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Image.network(meal!.thumbnail),
            const SizedBox(height: 10),
            Text(meal!.name, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            Text(meal!.instructions),
            const SizedBox(height: 10),
            const Text('Ingredients:', style: TextStyle(fontWeight: FontWeight.bold)),
            for (var ingredient in meal!.ingredients) Text(ingredient),
            if (meal!.youtube != null && meal!.youtube!.isNotEmpty)
              TextButton(
                onPressed:() => launchUrl(Uri.parse(meal!.youtube!)),
                child: const Text('Watch on YouTube'),
              ),
          ],
        ),
      ),
    );
  }
}