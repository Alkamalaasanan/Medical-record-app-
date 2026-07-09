import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:medical_records/presentation/records/records_bloc.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Medical Records')),
      body: const _RecordsView(),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.push('/add'),
        child: const Icon(Icons.add, size: 32),
      ),
    );
  }
}

class _RecordsView extends StatelessWidget {
  const _RecordsView();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<RecordsListBloc, RecordsListState>(
      builder: (context, state) {
        if (state.status == RecordsStatus.loading) {
          return const Center(child: CircularProgressIndicator());
        }
        if (state.records.isEmpty) {
          return const Center(
            child: Padding(
              padding: EdgeInsets.all(24),
              child: Text(
                'No records yet.\nTap + to add one.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 22),
              ),
            ),
          );
        }
        return ListView.separated(
          padding: const EdgeInsets.all(16),
          itemCount: state.records.length,
          separatorBuilder: (_, __) => const SizedBox(height: 12),
          itemBuilder: (context, i) {
            final r = state.records[i];
            return Card(
              child: ListTile(
                leading: r.photoPath != null
                    ? ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.file(
                          File(r.photoPath!),
                          width: 56,
                          height: 56,
                          fit: BoxFit.cover,
                        ),
                      )
                    : null,
                title: Text(
                  r.title,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                subtitle: Text(
                  '${DateFormat.yMMMd().format(r.recordDate)}'
                  '${r.notes != null ? '\n${r.notes}' : ''}',
                  style: const TextStyle(fontSize: 16),
                ),
                trailing: IconButton(
                  icon: const Icon(Icons.delete, size: 28),
                  onPressed: () => context
                      .read<RecordsListBloc>()
                      .add(RecordsDeleteRequested(r.id)),
                ),
                onTap: () => context.push('/record/${r.id}'),
              ),
            );
          },
        );
      },
    );
  }
}
