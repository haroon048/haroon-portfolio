import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../services/admin_auth_service.dart';
import '../theme/app_theme.dart';

class AdminAuthScreen extends StatefulWidget {
  const AdminAuthScreen({super.key});

  @override
  State<AdminAuthScreen> createState() => _AdminAuthScreenState();
}

class _AdminAuthScreenState extends State<AdminAuthScreen> {
  final TextEditingController _password = TextEditingController();
  final TextEditingController _confirm = TextEditingController();
  bool _busy = false;
  bool _setup = false;

  @override
  void dispose() {
    _password.dispose();
    _confirm.dispose();
    super.dispose();
  }

  Future<void> _submit(AdminAuthService auth) async {
    setState(() => _busy = true);
    if (_setup) {
      await auth.createAccount(_password.text, _confirm.text);
    } else {
      await auth.login(_password.text);
    }
    if (mounted) {
      setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final AdminAuthService auth = context.watch<AdminAuthService>();
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(28),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    const Icon(
                      Icons.lock_outline,
                      size: 44,
                      color: AppTheme.accentLight,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      _setup ? 'Admin account banayen' : 'Admin login',
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.headlineMedium,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      _setup
                          ? 'Pehli dafa sirf ${AdminAuthService.adminEmail} ke liye apna password set karen. Koi default password nahi hai, is liye ise mehfooz jagah note kar len.'
                          : 'Portfolio live update karne ke liye ${AdminAuthService.adminEmail} ka admin password likhen.',
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    const SizedBox(height: 24),
                    TextField(
                      controller: _password,
                      obscureText: true,
                      decoration: const InputDecoration(
                        labelText: 'Password',
                        hintText: 'Kam az kam 8 characters',
                      ),
                      onSubmitted: (_) => _submit(auth),
                    ),
                    if (_setup) ...<Widget>[
                      const SizedBox(height: 12),
                      TextField(
                        controller: _confirm,
                        obscureText: true,
                        decoration: const InputDecoration(
                          labelText: 'Confirm password',
                        ),
                        onSubmitted: (_) => _submit(auth),
                      ),
                    ],
                    if (auth.error != null) ...<Widget>[
                      const SizedBox(height: 12),
                      Text(
                        auth.error!,
                        textAlign: TextAlign.center,
                        style: const TextStyle(color: Colors.redAccent),
                      ),
                    ],
                    const SizedBox(height: 20),
                    ElevatedButton(
                      onPressed: _busy ? null : () => _submit(auth),
                      child: _busy
                          ? const SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: Colors.white,
                              ),
                            )
                          : Text(_setup ? 'Account banayen' : 'Login'),
                    ),
                    const SizedBox(height: 12),
                    TextButton(
                      onPressed: _busy
                          ? null
                          : () => setState(() => _setup = !_setup),
                      child: Text(
                        _setup
                            ? 'Account pehle se hai? Login karen'
                            : 'Pehli dafa hai? Admin account banayen',
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
