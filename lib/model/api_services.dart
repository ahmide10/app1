//permet la conversion du texte json en donnees dart
import 'dart:convert';
//on importe le package htpppour communiquer evc un serveur sur le net 
//as en guise de surnom
import 'package:http/http.dart' as http;

class ApiServices {
  //static utliser la methode sans creer un objetApiServices
  //futur le resultat sera dispo plutard dynamic pour les types
  //string url adresses internet
  static Future<dynamic> getData(String url) async {
    //try on essaie lexceution 
    //uri transfomme ladresse texte en objet uri utilisable
    //http.get envoie un erequet au serveur
    //await attneds la reponse et finale stock la reponse
    try {
      final response = await http.get(Uri.parse(url));
    //si ca renvoie 200 cest reussi sinon on declanche un exeoptinn
      if (response.statusCode == 200) {
        final value = jsonDecode(response.body);
        return value;
      } else {
        throw Exception(
          'Code ${response.statusCode} : ${response.reasonPhrase}',
        );
      }
      //catch pour les arreurs
    } catch (e, stackTrace) {
      print('Erreur : $e');
      print(stackTrace);
      return null;
    }
  }
}
