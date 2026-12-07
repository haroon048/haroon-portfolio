import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/profile_data.dart';
import '../services/admin_store.dart';

class ProfileEditor extends StatefulWidget {
  const ProfileEditor({super.key});

  @override
  State<ProfileEditor> createState() => _ProfileEditorState();
}

class _ProfileEditorState extends State<ProfileEditor> {
  final Map<String, TextEditingController> _controllers =
      <String, TextEditingController>{};
  bool _loaded = false;

  TextField _field(String key, String label, {int lines = 1}) {
    return TextField(
      controller: _controllers[key],
      decoration: InputDecoration(labelText: label),
      maxLines: lines,
    );
  }

  @override
  Widget build(BuildContext context) {
    final AdminStore store = context.watch<AdminStore>();
    final ProfileData? profile = store.data?.profile;
    if (profile == null) {
      return const Center(child: CircularProgressIndicator());
    }
    if (!_loaded) {
      final Map<String, String> values = <String, String>{
        'name': profile.name,
        'role': profile.role,
        'tagline': profile.tagline,
        'about': profile.about,
        'location': profile.location,
        'email': profile.email,
        'phone': profile.phone,
        'github': profile.github,
        'linkedin': profile.linkedin,
        'availability': profile.availability,
        'photo': profile.photo,
      };
      for (final MapEntry<String, String> entry in values.entries) {
        _controllers[entry.key] = TextEditingController(text: entry.value);
      }
      _loaded = true;
    }
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: <Widget>[
          _field('name', 'Name'),
          const SizedBox(height: 12),
          _field('role', 'Role'),
          const SizedBox(height: 12),
          _field('tagline', 'Tagline'),
          const SizedBox(height: 12),
          _field('about', 'About', lines: 4),
          const SizedBox(height: 12),
          _field('location', 'Location'),
          const SizedBox(height: 12),
          _field('email', 'Email'),
          const SizedBox(height: 12),
          _field('phone', 'Phone'),
          const SizedBox(height: 12),
          _field('github', 'GitHub URL'),
          const SizedBox(height: 12),
          _field('linkedin', 'LinkedIn URL'),
          const SizedBox(height: 12),
          _field('availability', 'Availability text'),
          const SizedBox(height: 12),
          _field('photo', 'Photo asset path'),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {
              store.updateProfile(
                profile.copyWith(
                  name: _controllers['name']!.text,
                  role: _controllers['role']!.text,
                  tagline: _controllers['tagline']!.text,
                  about: _controllers['about']!.text,
                  location: _controllers['location']!.text,
                  email: _controllers['email']!.text,
                  phone: _controllers['phone']!.text,
                  github: _controllers['github']!.text,
                  linkedin: _controllers['linkedin']!.text,
                  availability: _controllers['availability']!.text,
                  photo: _controllers['photo']!.text,
                ),
              );
            },
            child: const Text('Save profile'),
          ),
          if (store.message != null) ...<Widget>[
            const SizedBox(height: 12),
            Text(store.message!),
          ],
        ],
      ),
    );
  }
}
