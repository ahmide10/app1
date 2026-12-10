import 'personne.dart';
// on cree une classe etudiants avec ses variables et late signifie que 
//la variable doit recevoir une valeur avant detre utliser on peut utiliser final aussi les attributs des widget 
// on utilise final
class Etudiant {
  String prenom;
  String nom;
  int matricule;
  double _moyenne =0;
   double note;
  //on cree le constructeur
  Etudiant({
    required this.prenom,
    required this.nom,
    required this.matricule,
    required this.note,
  });
// le constructeur nomme de type factory permet de creer un etudiant a partir dune map
//map permet de conserver des infos sous forme de cle et valeur 
//map ensemble des cles et valeurs dynamic les valeurs peuvent etres de diff types et les cles en string
//factory est un type de constructeuron lui donne une map et fabrique un etudiants
  factory Etudiant.fromMap(Map<String, dynamic> map) {
    final etudiant = Etudiant(
      //ici on recupere les valeurs et le type est connnnu grace au as
      prenom: map['prenom'] as String,
      nom: map['nom'] as String,
      matricule: map['matricule'] as int,
      note: (map['note'] as num).toDouble(),
    );
    etudiant.calculerMoyenne();
    return etudiant;
  }
//on a une vraiable moyenne private on utilise un getter pour recup sa valeur
  double get moyenne {
    return _moyenne;
  }

  void calculerMoyenne() {
    _moyenne = note / 20 * 100;
  }
//ici overide la methode est heritd tostring presente lobjet sous forme de texte
//le dollar$ permer dinserer la valeur dune varible dans uj text
  @override
  String toString() {
    return 'Etudiant : $prenom $nom, matricule $matricule, note $note, moyenne $_moyenne %';
  }

}