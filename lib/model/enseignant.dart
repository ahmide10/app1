import 'personne.dart';
// on cree une classe enseignants qui herite de personne
class Enseignant extends Personne {
  //final pour matiere car elle lui est propre 
  final String matiere;
//super veint de la classe mere this pour lobject lui meme
  Enseignant(super.prenom, super.nom, super.matricule, this.matiere);

  @override
  String toString() {
    return 'Enseignant : $prenom $nom, matricule $matricule, matière $matiere';
  }
}
