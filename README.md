# OQSF – Application mobile (Flutter)

Application mobile de la plateforme **OQSF – Observatoire de la Qualité des Services Financiers (Burkina Faso)**.
Elle permet à un client d'une institution financière de déposer une réclamation, de joindre ses justificatifs et de suivre son traitement.

Elle consomme l'API du dépôt [`oqsf-backend-apiplatform`](https://github.com/nakod/oqsf-backend-apiplatform).

> **État du projet** : reprise en cours. L'avancement des tests et les anomalies connues sont dans [TESTS.md](TESTS.md).

## Technologies

| Élément | Choix |
|---|---|
| Flutter / Dart | Vérifié avec Flutter 3.44.2 / Dart 3.12.2 |
| État | `provider` |
| Navigation | `go_router` |
| Appels API | `dio` + `retrofit` |
| Injection de dépendances | `get_it` |
| Stockage local | `flutter_secure_storage` |
| Langues | français, anglais (`lib/l10n`) |

## Organisation du code

```
lib/
├── main.dart
├── app/
│   ├── core/
│   │   ├── api/            Client Dio, intercepteurs, gestion des erreurs
│   │   ├── domain/         Modèles (auth, claim, claimer)
│   │   ├── repositories/   Appels API (Retrofit)
│   │   ├── services/       Logique d'appel et gestion des erreurs
│   │   ├── providers/      État de l'application
│   │   └── routes/         Routes (go_router)
│   ├── modules/            Écrans : splash, boarding, auth, claim, check, member
│   ├── shared/             Composants réutilisables
│   └── utils/              Constantes, styles, outils
├── gen/                    Généré (assets, polices)
└── l10n/                   Traductions
```

## Installation

Prérequis : Flutter, le SDK Android et un émulateur ou un téléphone. Sous Windows, activer le **mode développeur** si Flutter signale « Building with plugins requires symlink support » (`start ms-settings:developers`).

```bash
git clone https://github.com/nakod/oqsf-flutter.git
cd oqsf-flutter
git checkout develop
flutter pub get
```

## Configuration de l'API

L'adresse de l'API est écrite dans `lib/app/utils/constants/constants.dart` (`AppConfigConstants`).

> **Attention** : elle pointe vers `https://api.oqsf-preprod.online`, un domaine qui n'existe plus (constaté le 23/12/2026). Il faut la modifier pour que l'application puisse joindre un serveur.

Pour le backend local sous WAMP :

| Depuis | Adresse de base |
|---|---|
| Émulateur Android | `http://10.0.2.2/oqsf/backend/public` |
| Téléphone sur le même réseau | `http://<IP du PC>/oqsf/backend/public` |

## Lancer l'application

```bash
flutter emulators                       # lister les émulateurs
flutter emulators --launch <id>         # en démarrer un
flutter run                             # lancer l'application
```

## Commandes utiles

| Commande | Rôle |
|---|---|
| `flutter analyze` | Analyse statique |
| `dart run build_runner build --delete-conflicting-outputs` | Régénère les fichiers `*.g.dart` et `lib/gen` |
| `flutter gen-l10n` | Régénère les traductions |
| `flutter build apk --debug` | Compile un APK de test |

## Branches

- `main` : version stable
- `develop` : développement en cours
