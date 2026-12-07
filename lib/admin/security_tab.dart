import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../services/admin_auth_service.dart';

class SecurityTab extends StatefulWidget {
  const SecurityTab({super.key});

  @override
  State<SecurityTab> createState() => _SecurityTabState();
}

class _SecurityTabState extends State<SecurityTab> {
  final TextEditingController _current = TextEditingController();
  final TextEditingController _next = TextEditingController();
  final TextEditingController _confirm = TextEditingController();
  bool _busy = false;
  String _result = '';

  @override
  void dispose() {
    _current.dispose();
    _next.dispose();
    _confirm.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final AdminAuthService auth = context.watch<AdminAuthService>();
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Text(
            'Change password',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _current,
            obscureText: true,
            decoration: const InputDecoration(labelText: 'Current password'),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _next,
            obscureText: true,
            decoration: const InputDecoration(
              labelText: 'New password',
              hintText: 'Kam az kam 8 characters',
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _confirm,
            obscureText: true,
            decoration: const InputDecoration(
              labelText: 'Confirm new password',
            ),
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: _busy
                ? null
                : () async {
                    setState(() => _busy = true);
                    final bool ok = await auth.changePassword(
                      _current.text,
                      _next.text,
                      _confirm.text,
                    );
                    if (mounted) {
                      setState(() {
                        _busy = false;
                        _result = ok
                            ? 'Password change ho gaya.'
                            : (auth.error ?? 'Password change nahi hua.');
                      });
                    }
                  },
            child: const Text('Change password'),
          ),
          if (auth.error != null || _result.isNotEmpty) ...<Widget>[
            const SizedBox(height: 12),
            Text(_result.isNotEmpty ? _result : auth.error!),
          ],
          const SizedBox(height: 32),
          const Divider(),
          const SizedBox(height: 16),
          OutlinedButton.icon(
            onPressed: () => auth.logout(),
            icon: const Icon(Icons.logout),
            label: const Text('Log out'),
          ),
          const SizedBox(height: 12),
          const Text(
            'Login 7 din tak yaad rehta hai. Log out karne ke baad dobara password likhna hoga.',
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
