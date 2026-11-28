import 'package:material_ui/material_ui.dart';
import '../services/auth_service.dart';
import '../services/user_service.dart';
import '../widgets/avatar_widget.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});
  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _photoUrl = TextEditingController();
  final _auth = AuthService();
  final _users = UserService();

  bool _loading = true;
  bool _saving = false;
  String _email = '';

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    _name.dispose();
    _photoUrl.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    final user = _auth.currentUser;
    if (user == null) return;
    try {
      final data = await _users.getUser(user.uid);
      if (!mounted) return;
      _name.text = (data?['name'] ?? '') as String;
      _photoUrl.text = (data?['photoUrl'] ?? '') as String;
      _email = (data?['email'] ?? user.email ?? '') as String;
    } catch (_) {
      if (!mounted) return;
      _email = user.email ?? '';
      _showMessage('Could not load your profile.');
    }
    if (mounted) setState(() => _loading = false);
  }

  void _showMessage(String text) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    final user = _auth.currentUser;
    if (user == null) return;
    setState(() => _saving = true);
    try {
      await _users.updateProfile(
        user.uid,
        name: _name.text.trim(),
        photoUrl: _photoUrl.text.trim(),
      );
      if (!mounted) return;
      _showMessage('Profile saved.');
    } catch (_) {
      if (!mounted) return;
      _showMessage('Could not save. Check your connection and try again.');
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  Future<void> _logout() async {
    // Close any pushed screens first so the AuthGate can show Login.
    Navigator.of(context).popUntil((route) => route.isFirst);
    await _auth.logout();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : SafeArea(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Center(
                        // Rebuilds as the user types, so the preview
                        // (or initials fallback) updates live.
                        child: ListenableBuilder(
                          listenable: Listenable.merge([_name, _photoUrl]),
                          builder: (context, _) => AvatarWidget(
                            photoUrl: _photoUrl.text,
                            name: _name.text,
                            radius: 56,
                          ),
                        ),
                      ),
                      const SizedBox(height: 24),
                      TextFormField(
                        controller: _name,
                        decoration: const InputDecoration(labelText: 'Name'),
                        validator: (v) => (v == null || v.trim().isEmpty)
                            ? 'Name cannot be empty'
                            : null,
                      ),
                      const SizedBox(height: 16),
                      TextFormField(
                        controller: _photoUrl,
                        keyboardType: TextInputType.url,
                        decoration: const InputDecoration(
                          labelText: 'Photo URL',
                          helperText: 'Paste a link to an image (optional)',
                        ),
                      ),
                      const SizedBox(height: 16),
                      InputDecorator(
                        decoration: const InputDecoration(labelText: 'Email'),
                        child: Text(_email),
                      ),
                      const SizedBox(height: 24),
                      FilledButton(
                        onPressed: _saving ? null : _save,
                        child: _saving
                            ? const SizedBox(
                                height: 20,
                                width: 20,
                                child:
                                    CircularProgressIndicator(strokeWidth: 2),
                              )
                            : const Text('Save'),
                      ),
                      const SizedBox(height: 8),
                      OutlinedButton(
                        onPressed: _logout,
                        child: const Text('Logout'),
                      ),
                    ],
                  ),
                ),
              ),
            ),
    );
  }
}