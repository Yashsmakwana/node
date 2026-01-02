import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../theme_controller.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final user = FirebaseAuth.instance.currentUser;
  final firestore = FirebaseFirestore.instance;
  final usernameController = TextEditingController();
  final bioController = TextEditingController();
  final themeController = ThemeController();

  bool isSaving = false;

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  Future<void> _loadUserData() async {
    if (user == null) return;
    final doc = await firestore.collection('users').doc(user!.uid).get();
    if (doc.exists) {
      final data = doc.data() as Map<String, dynamic>;
      usernameController.text = data['username'] ?? '';
      bioController.text = data['bio'] ?? '';
    }
  }

  Future<void> _saveProfile() async {
    if (user == null) return;
    setState(() => isSaving = true);
    try {
      await firestore.collection('users').doc(user!.uid).set({
        'username': usernameController.text.trim(),
        'bio': bioController.text.trim(),
        'email': user!.email,
        'updatedAt': FieldValue.serverTimestamp(),
      }, SetOptions(merge: true));

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Profile updated successfully')),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error updating profile: $e')),
        );
      }
    } finally {
      if (mounted) setState(() => isSaving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profile & Settings')),
      body: ListenableBuilder(
        listenable: themeController,
        builder: (context, child) {
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              // --- Profile Section ---
              Center(
                child: Stack(
                  children: [
                    CircleAvatar(
                      radius: 50,
                      backgroundColor: Theme.of(context).colorScheme.primaryContainer,
                      child: Text(
                        (user?.email ?? '?')[0].toUpperCase(),
                        style: TextStyle(
                          fontSize: 40,
                          color: Theme.of(context).colorScheme.onPrimaryContainer,
                        ),
                      ),
                    ),
                    Positioned(
                      bottom: 0,
                      right: 0,
                      child: Container(
                        padding: const EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          color: Theme.of(context).primaryColor,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.edit, color: Colors.white, size: 20),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              TextField(
                controller: usernameController,
                decoration: const InputDecoration(
                  labelText: 'Username',
                  prefixIcon: Icon(Icons.person_outline),
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: bioController,
                decoration: const InputDecoration(
                  labelText: 'Bio',
                  prefixIcon: Icon(Icons.info_outline),
                ),
                maxLines: 3,
              ),
              const SizedBox(height: 24),
              SizedBox(
                height: 48,
                child: FilledButton(
                  onPressed: isSaving ? null : _saveProfile,
                  child: isSaving
                      ? const SizedBox(
                          height: 24,
                          width: 24,
                          child: CircularProgressIndicator(color: Colors.white),
                        )
                      : const Text('Save Profile'),
                ),
              ),

              const SizedBox(height: 40),
              const Divider(),
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 16),
                child: Text(
                  'Appearance',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),

              // --- Appearance Settings ---
              SwitchListTile(
                title: const Text('Dark Mode'),
                value: themeController.themeMode == ThemeMode.dark,
                onChanged: (val) {
                  themeController.toggleThemeMode(val);
                },
              ),
              SwitchListTile(
                title: const Text('AMOLED Dark Mode'),
                subtitle: const Text('Pitch black background'),
                value: themeController.isAmoled,
                onChanged: (val) {
                  themeController.toggleAmoled(val);
                },
              ),
              const SizedBox(height: 16),
              const Text('Theme Color', style: TextStyle(fontSize: 16)),
              const SizedBox(height: 12),
              Wrap(
                spacing: 12,
                children: [
                  _ColorButton(const Color(0xFF6750A4)), // Purple
                  _ColorButton(Colors.blue),
                  _ColorButton(Colors.green),
                  _ColorButton(Colors.red),
                  _ColorButton(Colors.orange),
                  _ColorButton(Colors.teal),
                ],
              ),
            ],
          );
        },
      ),
    );
  }
}

class _ColorButton extends StatelessWidget {
  final Color color;
  const _ColorButton(this.color);

  @override
  Widget build(BuildContext context) {
    final themeController = ThemeController();
    final isSelected = themeController.seedColor == color;
    
    return GestureDetector(
      onTap: () => themeController.updateColorSeed(color),
      child: Container(
        width: 48,
        height: 48,
        decoration: BoxDecoration(
          color: color,
          shape: BoxShape.circle,
          border: isSelected ? Border.all(color: Colors.white, width: 3) : null,
          boxShadow: [
             if (isSelected)
               BoxShadow(color: Colors.black.withAlpha(77), blurRadius: 4, spreadRadius: 1)
          ],
        ),
        child: isSelected ? const Icon(Icons.check, color: Colors.white) : null,
      ),
    );
  }
}
