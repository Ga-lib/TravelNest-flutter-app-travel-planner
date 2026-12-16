import 'package:flutter/material.dart';
import '../services/auth_service.dart';
import '../services/data_service.dart';
import '../services/settings_service.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  late final TextEditingController _nameController;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(
      text: AuthService.currentUser?.fullName ?? '',
    );
  }

  void _saveName() {
    final name = _nameController.text.trim();
    if (name.isEmpty) {
      _showMessage('Name cannot be empty.');
      return;
    }
    AuthService.updateFullName(name);
    FocusScope.of(context).unfocus();
    _showMessage('Name updated.');
  }

  void _confirmClearSaved() {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Clear saved places'),
          content: const Text(
              'Remove every place from your saved list? This cannot be undone.'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                DataService.clearSavedPlaces();
                Navigator.pop(dialogContext);
                _showMessage('Saved places cleared.');
              },
              child: const Text('Clear', style: TextStyle(color: Colors.red)),
            ),
          ],
        );
      },
    );
  }

  void _showMessage(String text) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Settings',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          _sectionTitle('ACCOUNT'),
          if (AuthService.currentUser != null)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Text(
                'Signed in as @${AuthService.currentUser!.username}',
                style: const TextStyle(color: Colors.black54),
              ),
            ),
          Row(
            children: [
              Expanded(
                child: TextField(
                  key: const Key('settings-name'),
                  controller: _nameController,
                  decoration: InputDecoration(
                    labelText: 'Display name',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              ElevatedButton(
                onPressed: _saveName,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF81C784),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text('SAVE', style: TextStyle(color: Colors.white)),
              ),
            ],
          ),
          const SizedBox(height: 28),
          _sectionTitle('PLACE DETAILS'),
          ValueListenableBuilder<bool>(
            valueListenable: SettingsService.showPhoneNumbers,
            builder: (context, value, child) {
              return SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('Show phone numbers'),
                subtitle: const Text('Show each place\'s phone number'),
                value: value,
                activeColor: const Color(0xFF388E3C),
                onChanged: (newValue) =>
                    SettingsService.showPhoneNumbers.value = newValue,
              );
            },
          ),
          const SizedBox(height: 20),
          _sectionTitle('DATA'),
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: const Icon(Icons.delete_outline, color: Colors.red),
            title: const Text('Clear saved places'),
            onTap: _confirmClearSaved,
          ),
          const SizedBox(height: 20),
          _sectionTitle('ABOUT'),
          const ListTile(
            contentPadding: EdgeInsets.zero,
            leading: Icon(Icons.info_outline),
            title: Text('TravelNest'),
            subtitle: Text('Version 1.0.0'),
          ),
        ],
      ),
    );
  }

  Widget _sectionTitle(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: Colors.black54,
          letterSpacing: 1,
        ),
      ),
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }
}
