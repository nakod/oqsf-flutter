# Suivi des tests – application mobile OQSF

Les lots se testent un par un, dans l'ordre. Ce fichier est mis à jour à la fin de chaque lot.

**Légende** : ⬜ à faire · 🔄 en cours · ✅ validé · ❌ en échec · ⛔ bloqué

## Avancement

| Lot | Contenu | Statut | Date |
|---|---|---|---|
| 0 | Mise en route du projet | 🔄 | 23/12/2026 |
| 1 | Connexion de l'application à l'API | ⬜ | |
| 2 | Démarrage et présentation | ⬜ | |
| 3 | Connexion par e-mail et code | ⬜ | |
| 4 | Dépôt d'une réclamation | ⬜ | |
| 5 | Accueil et historique des réclamations | ⬜ | |
| 6 | Suivi d'une réclamation sans connexion | ⬜ | |
| 7 | Profil et déconnexion | ⬜ | |
| 8 | Robustesse, langues et affichage | ⬜ | |
| 9 | Mise à jour technique et préparation de la publication | ⬜ | |

## Lot 0 – Mise en route

- [x] Code importé et poussé sur `develop`
- [x] README et suivi des tests
- [x] `flutter pub get`
- [x] `flutter analyze` : 0 erreur, 155 avertissements ou remarques
- [ ] Compilation de l'APK Android de test
- [ ] Lancement sur l'émulateur

## Lot 1 – Connexion à l'API

- [ ] Rendre l'adresse de l'API configurable (A1)
- [ ] L'émulateur joint le backend local
- [ ] Choisir le mode d'authentification des clients mobiles (A2)
- [ ] Ramener `GET /api/claim` à un temps acceptable (A3)

## Lot 2 – Démarrage et présentation

- [ ] Écran de démarrage, puis présentation au premier lancement
- [ ] « Passer » et « Terminer » mènent à la connexion
- [ ] La présentation ne revient pas au deuxième lancement (A7)
- [ ] Un utilisateur déjà connecté arrive sur l'accueil

## Lot 3 – Connexion par e-mail et code

- [ ] E-mail vide ou invalide refusé
- [ ] Nouvel e-mail : code reçu, puis formulaire d'inscription
- [ ] E-mail connu : code reçu, puis écran de saisie du code
- [ ] Code correct : accès à l'accueil
- [ ] Code faux ou expiré (plus de 5 minutes) refusé avec un message clair
- [ ] Fermer l'application avant de saisir le code ne donne pas accès au compte (A5)

## Lot 4 – Dépôt d'une réclamation

- [ ] Chargement des listes (catégories, institutions, objets, devises…)
- [ ] Étape 1 : choix de l'institution, obligatoire
- [ ] Étape 2 : identité, champs obligatoires, pièce recto et verso
- [ ] Étape 3 : catégorie, objet, montant, date, description
- [ ] Pièces jointes : formats acceptés, limite de 3 Mo, aperçu
- [ ] Envoi réussi, et réclamation visible dans le portail avec ses fichiers
- [ ] Retour, annulation et passage direct d'une étape à l'autre

## Lot 5 – Accueil et historique

- [ ] Liste de mes réclamations, et uniquement les miennes
- [ ] Filtres Tout / En attente / Traitées
- [ ] Recherche
- [ ] Détail d'une réclamation et étapes de traitement (A8)
- [ ] Liste vide

## Lot 6 – Suivi sans connexion

- [ ] Référence et numéro de pièce corrects : résultat affiché
- [ ] Référence inconnue : message clair
- [ ] Numéro de pièce qui ne correspond pas : accès refusé (A6)

## Lot 7 – Profil et déconnexion

- [ ] Affichage du profil
- [ ] Modification et enregistrement
- [ ] Déconnexion : retour à la connexion et données locales effacées
- [ ] Déconnexion sans réseau (A9)

## Lot 8 – Robustesse, langues et affichage

- [ ] Sans réseau, serveur arrêté, serveur lent
- [ ] Français et anglais
- [ ] Petit écran, grand écran, grande taille de police
- [ ] Bouton retour d'Android sur chaque écran

## Lot 9 – Mise à jour technique et publication

- [ ] Mise à jour des dépendances
- [ ] Nettoyage des avertissements de l'analyse
- [ ] Tests automatisés (le projet n'en contient aucun)
- [ ] Identifiant définitif, à la place de `com.example.oqsf_flutter_app`
- [ ] Clé de signature de production (la version publiée utilise la clé de débogage)
- [ ] Journaux de requêtes désactivés en production (A10)
- [ ] Compilation iOS (nécessite un Mac)

## Anomalies

**Constaté** : observé en exécutant une requête ou une commande. **Lu** : repéré dans le code, à confirmer pendant le lot.

| N° | Lot | Gravité | Description | Origine | Statut |
|---|---|---|---|---|---|
| A1 | 1 | Bloquant | L'adresse de l'API est codée en dur vers `api.oqsf-preprod.online`, un domaine qui n'existe plus. | Constaté | Ouvert |
| A2 | 1 | Bloquant | L'application envoie l'e-mail à la place d'un jeton JWT. `GET /api/claims` répond donc 401 (constaté sans jeton). Dans le code du backend, le dépôt (`POST /api/claim`) et la modification du profil exigent aussi `ROLE_USER`. | Constaté / Lu | Ouvert |
| A3 | 1 | Majeur | `GET /api/claim` a mis 55 s en local, alors que l'application abandonne à 60 s. La réponse contient 4 979 `states` ; la cause reste à établir. | Constaté | Ouvert |
| A4 | 1 | Mineur | `GET /api/mobile/claim/{reference}/detail/{deviceId}` est déclaré dans l'application, mais n'existe pas dans le backend (404). | Constaté | Ouvert |
| A5 | 3 | Majeur | L'e-mail et le compte sont enregistrés dès la demande du code. Au redémarrage, l'application considère l'utilisateur comme connecté, sans code saisi. | Lu | Ouvert |
| A6 | 6 | Majeur | Les champs référence et numéro de pièce écrivent dans la même variable. Le backend propose `POST /api/claims/track`, prévu pour ce suivi et non utilisé. | Lu | Ouvert |
| A7 | 2 | Mineur | L'indicateur « présentation déjà vue » est effacé avant d'être lu : la présentation revient à chaque lancement sans connexion. | Lu | Ouvert |
| A8 | 5 | Majeur | L'écran `ClaimDetail` (`claim_detail.dart`) est vide. | Lu | Ouvert |
| A9 | 7 | Majeur | Si l'appel de déconnexion échoue, les données locales ne sont pas effacées. | Lu | Ouvert |
| A10 | 9 | Majeur | Les en-têtes et le contenu des requêtes, données personnelles comprises, sont écrits dans les journaux sans condition de mode. | Lu | Ouvert |

## Journal

- **23/12/2026** : import du code, README, plan de tests, premières vérifications de l'API locale.
