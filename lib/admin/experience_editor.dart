import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/experience_item.dart';
import '../models/form_field_def.dart';
import '../services/admin_store.dart';
import 'entity_form_dialog.dart';

class ExperienceEditor extends StatelessWidget {
  const ExperienceEditor({super.key});

  Future<void> _edit(
    BuildContext context,
    AdminStore store, [
    ExperienceItem? existing,
    int? index,
  ]) async {
    final Map<String, String>? values = await showDialog<Map<String, String>>(
      context: context,
      builder: (BuildContext context) => EntityFormDialog(
        title: existing == null ? 'Add experience' : 'Edit experience',
        fields: <FormFieldDef>[
          FormFieldDef(
            key: 'role',
            label: 'Role',
            initial: existing?.role ?? '',
          ),
          FormFieldDef(
            key: 'place',
            label: 'Place',
            initial: existing?.place ?? '',
          ),
          FormFieldDef(
            key: 'period',
            label: 'Period',
            initial: existing?.period ?? '',
            hint: 'Ongoing',
          ),
          FormFieldDef(
            key: 'description',
            label: 'Description',
            initial: existing?.description ?? '',
            multiline: true,
          ),
        ],
      ),
    );
    if (values == null) {
      return;
    }
    final ExperienceItem item =
        (existing ??
                ExperienceItem(
                  role: '',
                  place: '',
                  period: '',
                  description: '',
                ))
            .copyWith(
              role: values['role'],
              place: values['place'],
              period: values['period'],
              description: values['description'],
            );
    if (index == null) {
      await store.addExperience(item);
    } else {
      await store.updateExperience(index, item);
    }
  }

  @override
  Widget build(BuildContext context) {
    final AdminStore store = context.watch<AdminStore>();
    final List<ExperienceItem> items =
        store.data?.experience ?? <ExperienceItem>[];
    return Column(
      children: <Widget>[
        Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: <Widget>[
              Expanded(
                child: Text(
                  '${items.length} entries',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
              ),
              ElevatedButton.icon(
                onPressed: () => _edit(context, store),
                icon: const Icon(Icons.add),
                label: const Text('Add experience'),
              ),
            ],
          ),
        ),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: items.length,
            itemBuilder: (BuildContext context, int index) {
              final ExperienceItem item = items[index];
              return Card(
                margin: const EdgeInsets.only(bottom: 12),
                child: ListTile(
                  title: Text(item.role),
                  subtitle: Text(
                    '${item.place} · ${item.period}',
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      IconButton(
                        tooltip: 'Edit',
                        icon: const Icon(Icons.edit),
                        onPressed: () => _edit(context, store, item, index),
                      ),
                      IconButton(
                        tooltip: 'Delete',
                        icon: const Icon(Icons.delete, color: Colors.redAccent),
                        onPressed: () => store.deleteExperience(index),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
