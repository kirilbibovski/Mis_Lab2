import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/kategorii.dart';
import '../models/jadenja.dart';


class ApiServis {
  static const String url='https://www.themealdb.com/api/json/v1/1/';

  Future<List<Kategorii>>getKategorija() async {
    final response=await http.get(Uri.parse('${url}categories.php'));
    final data = json.decode(response.body);
    List categories =data['categories'];
    return categories.map((json) => Kategorii.fromJson(json)).toList();
  }

  Future<List<Jadenje>> getJadnjePoKategorija(String category)async{
    final response= await http.get(Uri.parse('${url}filter.php?c=$category'));
    final data=json.decode(response.body);
    List meals=data['meals'];
    return meals.map((json)=> Jadenje.fromJson(json)).toList();
  }

  Future<Jadenje> getDetaliZaJadenje(String id) async {
    final response = await http.get(Uri.parse('${url}lookup.php?i=$id'));
    final data = json.decode(response.body);
    return Jadenje.fromJson(data['meals'][0]);
  }

  Future<Jadenje> getRandomRecept()async {
    final response = await http.get(Uri.parse('${url}random.php'));
    final data = json.decode(response.body);
    return Jadenje.fromJson(data['meals'][0]);
  }

  Future<List<Jadenje>> prebarajJadenje(String query) async {
    final response = await http.get(Uri.parse('${url}search.php?s=$query'));
    final data = json.decode(response.body);
    if (data['meals'] == null) return [];
    return (data['meals'] as List).map((json) => Jadenje.fromJson(json)).toList();
  }
}