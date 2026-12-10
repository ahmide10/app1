import 'api_services.dart';
import 'enseignant.dart';
import 'etudiant.dart';

Future<void> main() async {
  print('Salut le monde');
  print('-' * 100);

  const annee = 2026;
  print("L'année est $annee");
  print('-' * 100);
//on cree un objet etduiants conserve dans la varible e1
//on calcule la moyenn epuis on laffciche
  final e1 = Etudiant(
    matricule: 1001,
    prenom: 'Jean',
    nom: 'Dupont',
    note: 18.4,
  );
  e1.calculerMoyenne();
  print(e1);

  print('-' * 100);
//cette fois avec map
  final Map<String, dynamic> donneesEtudiant = {
    'prenom': 'Marie',
    'nom': 'Martin',
    'matricule': 1002,
    'note': 18.75,
  };
  final e2 = Etudiant.fromMap(donneesEtudiant);
  print(e2);

  print('-' * 100);
//creation dune liste contenant des map chque map=1etudiants
  final List<Map<String, dynamic>> listeEtudiants = [
    {'prenom': 'Jean', 'nom': 'Dupont', 'matricule': 1001, 'note': 18.4},
    {'prenom': 'Sophie', 'nom': 'Bernard', 'matricule': 1003, 'note': 15},
  ];
  for (final e in listeEtudiants) {
    print(Etudiant.fromMap(e));
  }

  print('-' * 100);
//creation dun enseignants
  final prof = Enseignant('Paul', 'Durand', 2001, 'Réseaux');
  print(prof);

  print('-' * 100);

  print('Appel API pour récupérer des utilisateurs (jsonplaceholder)');
  print('\n');
  final resultat = await ApiServices.getData(
    'https://jsonplaceholder.typicode.com/users',
  );

  if (resultat != null) {
    final List<Map<String, dynamic>> utilisateurs =
        List<Map<String, dynamic>>.from(resultat);

    for (final u in utilisateurs) {
      print('${u['name']} | ${u['username']} | ${u['email']}');
    }
  }
}
