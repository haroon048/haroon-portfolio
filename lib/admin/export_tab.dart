import 'dart:js_interop';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:web/web.dart' as web;

import '../services/admin_store.dart';

class ExportTab extends StatelessWidget {
  const ExportTab({super.key});

  void _download(String json) {
    final web.Blob blob = web.Blob(
      <web.BlobPart>[json.toJS].toJS,
      web.BlobPropertyBag(type: 'application/json'),
    );
    final String url = web.URL.createObjectURL(blob);
    final web.HTMLAnchorElement anchor = web.HTMLAnchorElement()
      ..href = url
      ..download = AdminStore.exportFileName();
    anchor.click();
    web.URL.revokeObjectURL(url);
  }

  @override
  Widget build(BuildContext context) {
    final AdminStore store = context.watch<AdminStore>();
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Text(
            'Save your changes permanently',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 12),
          const Text(
            'Admin me ki gayi har change is browser me save rehti hai aur — jab portfolio aur admin aik hi website par hon — portfolio me foran nazar aati hai.\n\nPermanent save ke liye neeche Export dabayen. Download hui portfolio.json ko is project ke assets/data/portfolio.json se replace kar den, phir portfolio dobara build/run karen. Us ke baad changes har jagah, har browser me nazar aayengi.',
          ),
          const SizedBox(height: 20),
          ElevatedButton.icon(
            onPressed: () {
              final String json = store.exportJson();
              if (json.isNotEmpty) {
                _download(json);
              }
            },
            icon: const Icon(Icons.download),
            label: const Text('Export portfolio.json'),
          ),
          const SizedBox(height: 32),
          const Divider(),
          const SizedBox(height: 16),
          Text(
            'Reset to original',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 8),
          const Text(
            'Ye admin me ki gayi sab changes mita kar data ko wapas original portfolio.json par le aata hai.',
          ),
          const SizedBox(height: 16),
          OutlinedButton.icon(
            onPressed: () async {
              final bool? confirm = await showDialog<bool>(
                context: context,
                builder: (BuildContext context) => AlertDialog(
                  title: const Text('Reset to original?'),
                  content: const Text(
                    'Admin me ki gayi sab changes delete ho jayengi.',
                  ),
                  actions: <Widget>[
                    TextButton(
                      onPressed: () => Navigator.of(context).pop(false),
                      child: const Text('Cancel'),
                    ),
                    ElevatedButton(
                      onPressed: () => Navigator.of(context).pop(true),
                      child: const Text('Reset'),
                    ),
                  ],
                ),
              );
              if (confirm == true) {
                await store.resetToDefault();
              }
            },
            icon: const Icon(Icons.restore),
            label: const Text('Reset to original data'),
          ),
          if (store.message != null) ...<Widget>[
            const SizedBox(height: 16),
            Text(store.message!),
          ],
        ],
      ),
    );
  }
}
