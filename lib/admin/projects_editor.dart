import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/form_field_def.dart';
import '../models/project_item.dart';
import '../services/admin_store.dart';
import 'entity_form_dialog.dart';

class ProjectsEditor extends StatelessWidget {
  const ProjectsEditor({super.key});

  Future<void> _edit(
    BuildContext context,
    AdminStore store, [
    ProjectItem? existing,
    int? index,
  ]) async {
    final Map<String, String>? values = await showDialog<Map<String, String>>(
      context: context,
      builder: (BuildContext context) => EntityFormDialog(
        title: existing == null ? 'Add project' : 'Edit project',
        fields: <FormFieldDef>[
          FormFieldDef(
            key: 'title',
            label: 'Title',
            initial: existing?.title ?? '',
          ),
          FormFieldDef(
            key: 'category',
            label: 'Category',
            initial: existing?.category ?? '',
            hint: 'E-Commerce',
          ),
          FormFieldDef(
            key: 'description',
            label: 'Description',
            initial: existing?.description ?? '',
            multiline: true,
          ),
          FormFieldDef(
            key: 'tech',
            label: 'Tech (comma separated)',
            initial: existing?.tech.join(', ') ?? '',
            hint: 'Flutter, Firebase, FastAPI',
          ),
          FormFieldDef(
            key: 'image',
            label: 'Image asset path (optional)',
            initial: existing?.image ?? '',
            hint: 'assets/images/shopnest_home.jpg',
          ),
          FormFieldDef(
            key: 'imageLabel',
            label: 'Image note',
            initial: existing?.imageLabel ?? '',
            hint: 'Real screenshot from the live site',
          ),
          FormFieldDef(
            key: 'liveUrl',
            label: 'Live URL (optional)',
            initial: existing?.liveUrl ?? '',
            hint: 'https://example.com',
          ),
        ],
      ),
    );
    if (values == null) {
      return;
    }
    final List<String> tech = values['tech']!
        .split(',')
        .map((String e) => e.trim())
        .where((String e) => e.isNotEmpty)
        .toList();
    final ProjectItem item =
        (existing ??
                ProjectItem(
                  title: '',
                  description: '',
                  tech: <String>[],
                  featured: false,
                  image: '',
                  image2: '',
                  imageLabel: '',
                  liveUrl: '',
                ))
            .copyWith(
              title: values['title'],
              category: values['category'],
              description: values['description'],
              tech: tech,
              image: values['image'],
              imageLabel: values['imageLabel'],
              liveUrl: values['liveUrl'],
            );
    if (index == null) {
      await store.addProject(item);
    } else {
      await store.updateProject(index, item);
    }
  }

  @override
  Widget build(BuildContext context) {
    final AdminStore store = context.watch<AdminStore>();
    final List<ProjectItem> projects = store.data?.projects ?? <ProjectItem>[];
    return Column(
      children: <Widget>[
        Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: <Widget>[
              Expanded(
                child: Text(
                  '${projects.length} projects',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
              ),
              ElevatedButton.icon(
                onPressed: () => _edit(context, store),
                icon: const Icon(Icons.add),
                label: const Text('Add project'),
              ),
            ],
          ),
        ),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: projects.length,
            itemBuilder: (BuildContext context, int index) {
              final ProjectItem project = projects[index];
              return Card(
                margin: const EdgeInsets.only(bottom: 12),
                child: ListTile(
                  leading: project.image.isEmpty
                      ? const CircleAvatar(child: Icon(Icons.apps))
                      : ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Image.asset(
                            project.image,
                            width: 56,
                            height: 56,
                            fit: BoxFit.cover,
                            errorBuilder:
                                (
                                  BuildContext context,
                                  Object e,
                                  StackTrace? s,
                                ) {
                                  return const CircleAvatar(
                                    child: Icon(Icons.apps),
                                  );
                                },
                          ),
                        ),
                  title: Text(project.title),
                  subtitle: Text(
                    project.description,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      IconButton(
                        tooltip: 'Move up',
                        icon: const Icon(Icons.arrow_upward),
                        onPressed: () => store.moveProject(index, -1),
                      ),
                      IconButton(
                        tooltip: 'Move down',
                        icon: const Icon(Icons.arrow_downward),
                        onPressed: () => store.moveProject(index, 1),
                      ),
                      IconButton(
                        tooltip: 'Edit',
                        icon: const Icon(Icons.edit),
                        onPressed: () => _edit(context, store, project, index),
                      ),
                      IconButton(
                        tooltip: 'Delete',
                        icon: const Icon(Icons.delete, color: Colors.redAccent),
                        onPressed: () => store.deleteProject(index),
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
