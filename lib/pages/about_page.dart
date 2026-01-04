import 'package:flutter/material.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('À propos'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // APP LOGO / ICON
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Theme.of(context).colorScheme.primary.withOpacity(0.1),
              ),
              child: Icon(
                Icons.school_outlined,
                size: 80,
                color: Theme.of(context).colorScheme.primary,
              ),
            ),

            const SizedBox(height: 20),

            // APP NAME
            Text(
              'Smart Student Assistant',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 6),

            

          

            // DESCRIPTION CARD
            _buildInfoCard(
              context,
              title: 'Description',
              icon: Icons.info_outline,
              content:
                  'Smart Student Assistant est une application mobile développée pour aider les étudiants à mieux gérer leur vie académique.\n\n'
                  'Elle propose des outils pratiques comme la consultation d’informations, un chatbot intelligent et une interface simple et professionnelle.',
            ),

            const SizedBox(height: 16),

            // PEDAGOGICAL CONTEXT CARD
            _buildInfoCard(
              context,
              title: 'Contexte pédagogique',
              icon: Icons.school_outlined,
              content:
                  'Ce projet a été réalisé dans le cadre du module de développement mobile Flutter.\n\n'
                  'Il couvre plusieurs notions importantes telles que la navigation, le thème global, l’utilisation des widgets et la consommation d’API REST.',
            ),

            const SizedBox(height: 16),

            // DEVELOPER CARD
            _buildInfoCard(
              context,
              title: 'Développeuse',
              icon: Icons.person_outline,
              content:
                  'Application développée par Chayma Elfathaoui.\n\n'
                  'Étudiante en informatique appliquée, passionnée par le développement mobile et les nouvelles technologies.',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoCard(
    BuildContext context, {
    required String title,
    required IconData icon,
    required String content,
  }) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  icon,
                  color: Theme.of(context).colorScheme.primary,
                ),
                const SizedBox(width: 8),
                Text(
                  title,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              content,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ],
        ),
      ),
    );
  }
}
