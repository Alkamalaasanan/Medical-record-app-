import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:medical_records/domain/entities/medical_record.dart';
import 'package:medical_records/presentation/records/records_bloc.dart';

class RecordDetailScreen extends StatelessWidget {
  const RecordDetailScreen({super.key, required this.recordId});

  final String recordId;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<RecordsListBloc, RecordsListState>(
      builder: (context, state) {
        MedicalRecord? record;
        for (final r in state.records) {
          if (r.id == recordId) {
            record = r;
            break;
          }
        }

        return Scaffold(
          appBar: AppBar(
            title: Text(record?.title ?? 'Record'),
            actions: record == null
                ? null
                : [
                    IconButton(
                      icon: const Icon(Icons.edit),
                      onPressed: () => context.push('/record/$recordId/edit'),
                    ),
                    IconButton(
                      icon: const Icon(Icons.delete),
                      onPressed: () async {
                        final ok = await showDialog<bool>(
                          context: context,
                          builder: (dialogContext) => AlertDialog(
                            title: const Text('Delete this record?'),
                            content: const Text('This cannot be undone.'),
                            actions: [
                              TextButton(
                                onPressed: () =>
                                    Navigator.of(dialogContext).pop(false),
                                child: const Text('Cancel'),
                              ),
                              TextButton(
                                onPressed: () =>
                                    Navigator.of(dialogContext).pop(true),
                                child: const Text('Delete'),
                              ),
                            ],
                          ),
                        );
                        if (ok == true && context.mounted) {
                          context
                              .read<RecordsListBloc>()
                              .add(RecordsDeleteRequested(recordId));
                          context.pop();
                        }
                      },
                    ),
                  ],
          ),
          body: record == null
              ? const Center(child: Text('Record not found.'))
              : _DetailBody(record: record),
        );
      },
    );
  }
}

class _DetailBody extends StatelessWidget {
  const _DetailBody({required this.record});

  final MedicalRecord record;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final photoPath = record.photoPath;
    final notes = record.notes;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        if (photoPath != null) ...[
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.file(File(photoPath)),
          ),
          const SizedBox(height: 16),
        ],
        Text('Date', style: theme.textTheme.labelSmall),
        Text(
          DateFormat.yMMMd().format(record.recordDate),
          style: const TextStyle(fontSize: 20),
        ),
        if (notes != null && notes.isNotEmpty) ...[
          const SizedBox(height: 16),
          Text('Notes', style: theme.textTheme.labelSmall),
          Text(notes, style: const TextStyle(fontSize: 18)),
        ],
      ],
    );
  }
}
