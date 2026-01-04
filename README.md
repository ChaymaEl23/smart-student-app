# 🎓 Smart Student Assistant

Application mobile Flutter développée dans le cadre du module de développement mobile.

## 📱 Description

Smart Student Assistant est une application d'assistance académique intelligente qui permet aux étudiants de :
- Consulter leur tableau de bord académique
- Gérer leur profil
- Interagir avec un chatbot intelligent
- Configurer leurs paramètres

## 🛠️ Technologies utilisées

- **Frontend** : Flutter 3.x / Dart
- **Backend** : Python FastAPI
- **Packages Flutter** :
  - http (Appels API REST)
  - dio (Client HTTP alternatif)

## 📂 Structure du projet
```
smart_student_app/
├── lib/
│   ├── main.dart
│   ├── theme/           # Thème global
│   ├── pages/           # Pages de l'application
│   ├── widgets/         # Composants réutilisables
│   ├── services/        # Services API
│   └── models/          # Modèles de données
├── assets/
│   └── images/          # Images de l'application
└── pubspec.yaml
```

## 🚀 Installation et lancement

### Prérequis
- Flutter SDK (version 3.0 ou supérieure)
- Dart SDK
- Python 3.8+ (pour le backend)

### Installation

1. Cloner le repository :
```bash
git clone https://github.com/TON_USERNAME/smart_student_app.git
cd smart_student_app
```

2. Installer les dépendances Flutter :
```bash
flutter pub get
```

3. Lancer l'application :
```bash
flutter run
```

### Backend (optionnel)

1. Installer les dépendances Python :
```bash
cd backend
pip install -r requirements.txt
```

2. Lancer l'API :
```bash
uvicorn api_mock:app --reload
```

## 📸 Screenshots

### Page d'accueil
![Accueil](screenshots/home.png)

### Page Profil
![Profil](screenshots/profile.png)

### Chatbot
![Chatbot](screenshots/chatbot.png)

## 👤 Auteur

**Chayma ELFATHAOUI**
- Email: c.fathaoui@mundiapolis.ma
- Université: Mundiapolis
- Année: 2024-2025

## 📄 Licence

Ce projet a été réalisé dans un cadre académique.

## 🙏 Remerciements

Merci au professeur pour l'encadrement et les conseils durant ce projet.