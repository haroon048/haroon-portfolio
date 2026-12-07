import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/form_field_def.dart';
import '../models/skill_item.dart';
import '../services/admin_store.dart';
import 'entity_form_dialog.dart';

class SkillsEditor extends StatelessWidget {
  const SkillsEditor({super.key});

  Future<void> _edit(
    BuildContext context,
    AdminStore store, [
    SkillItem? existing,
    int? index,
  ]) async {
    final Map<String, String>? values = await showDialog<Map<String, String>>(
      context: context,
      builder: (BuildContext context) => EntityFormDialog(
        title: existing == null ? 'Add skill' : 'Edit skill',
        fields: <FormFieldDef>[
          FormFieldDef(
            key: 'name',
            label: 'Skill',
            initial: existing?.name ?? '',
          ),
          FormFieldDef(
            key: 'category',
            label: 'Category',
            initial: existing?.category ?? '',
            hint: 'Mobile Development',
          ),
          FormFieldDef(
            key: 'level',
            label: 'Level (0–100)',
            initial: (existing?.level ?? 80).toString(),
            number: true,
          ),
        ],
      ),
    );
    if (values == null) {
      return;
    }
    final int level = int.tryParse(values['level'] ?? '') ?? 80;
    final SkillItem item =
        (existing ?? SkillItem(name: '', category: '', level: 0)).copyWith(
          name: values['name'],
          category: values['category'],
          level: level.clamp(0, 100),
        );
    if (index == null) {
      await store.addSkill(item);
    } else {
      await store.updateSkill(index, item);
    }
  }

  @override
  Widget build(BuildContext context) {
    final AdminStore store = context.watch<AdminStore>();
    final List<SkillItem> skills = store.data?.skills ?? <SkillItem>[];
    return Column(
      children: <Widget>[
        Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: <Widget>[
              Expanded(
                child: Text(
                  '${skills.length} skills',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
              ),
              ElevatedButton.icon(
                onPressed: () => _edit(context, store),
                icon: const Icon(Icons.add),
                label: const Text('Add skill'),
              ),
            ],
          ),
        ),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: skills.length,
            itemBuilder: (BuildContext context, int index) {
              final SkillItem skill = skills[index];
              return Card(
                margin: const EdgeInsets.only(bottom: 12),
                child: ListTile(
                  title: Text(skill.name),
                  subtitle: Text('${skill.category} · ${skill.level}%'),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      IconButton(
                        tooltip: 'Edit',
                        icon: const Icon(Icons.edit),
                        onPressed: () => _edit(context, store, skill, index),
                      ),
                      IconButton(
                        tooltip: 'Delete',
                        icon: const Icon(Icons.delete, color: Colors.redAccent),
                        onPressed: () => store.deleteSkill(index),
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
