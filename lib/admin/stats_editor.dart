import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/form_field_def.dart';
import '../models/stat_item.dart';
import '../services/admin_store.dart';
import 'entity_form_dialog.dart';

class StatsEditor extends StatelessWidget {
  const StatsEditor({super.key});

  Future<void> _edit(
    BuildContext context,
    AdminStore store, [
    StatItem? existing,
    int? index,
  ]) async {
    final Map<String, String>? values = await showDialog<Map<String, String>>(
      context: context,
      builder: (BuildContext context) => EntityFormDialog(
        title: existing == null ? 'Add stat' : 'Edit stat',
        fields: <FormFieldDef>[
          FormFieldDef(
            key: 'value',
            label: 'Value',
            initial: existing == null
                ? ''
                : (existing.decimals > 0
                      ? existing.value.toStringAsFixed(existing.decimals)
                      : existing.value.toStringAsFixed(0)),
            number: true,
          ),
          FormFieldDef(
            key: 'label',
            label: 'Label',
            initial: existing?.label ?? '',
          ),
          FormFieldDef(
            key: 'suffix',
            label: 'Suffix (optional)',
            initial: existing?.suffix ?? '',
            hint: '%',
          ),
          FormFieldDef(
            key: 'decimals',
            label: 'Decimals (0 for whole numbers)',
            initial: (existing?.decimals ?? 0).toString(),
            number: true,
          ),
        ],
      ),
    );
    if (values == null) {
      return;
    }
    final double value = double.tryParse(values['value'] ?? '') ?? 0;
    final int decimals = int.tryParse(values['decimals'] ?? '') ?? 0;
    final StatItem item =
        (existing ?? StatItem(value: 0, label: '', suffix: '', decimals: 0))
            .copyWith(
              value: value,
              label: values['label'],
              suffix: values['suffix'],
              decimals: decimals.clamp(0, 2),
            );
    if (index == null) {
      await store.addStat(item);
    } else {
      await store.updateStat(index, item);
    }
  }

  @override
  Widget build(BuildContext context) {
    final AdminStore store = context.watch<AdminStore>();
    final List<StatItem> stats = store.data?.stats ?? <StatItem>[];
    return Column(
      children: <Widget>[
        Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: <Widget>[
              Expanded(
                child: Text(
                  '${stats.length} stats',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
              ),
              ElevatedButton.icon(
                onPressed: () => _edit(context, store),
                icon: const Icon(Icons.add),
                label: const Text('Add stat'),
              ),
            ],
          ),
        ),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: stats.length,
            itemBuilder: (BuildContext context, int index) {
              final StatItem stat = stats[index];
              return Card(
                margin: const EdgeInsets.only(bottom: 12),
                child: ListTile(
                  title: Text(
                    '${stat.value.toStringAsFixed(stat.decimals)}${stat.suffix}',
                  ),
                  subtitle: Text(stat.label),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      IconButton(
                        tooltip: 'Edit',
                        icon: const Icon(Icons.edit),
                        onPressed: () => _edit(context, store, stat, index),
                      ),
                      IconButton(
                        tooltip: 'Delete',
                        icon: const Icon(Icons.delete, color: Colors.redAccent),
                        onPressed: () => store.deleteStat(index),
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
