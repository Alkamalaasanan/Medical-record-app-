import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:medical_records/app/dependencies.dart';
import 'package:medical_records/data/services/photo_storage_service.dart';
import 'package:medical_records/domain/entities/medical_record.dart';
import 'package:medical_records/presentation/records/records_bloc.dart';

class RecordFormScreen extends StatefulWidget {
  const RecordFormScreen({super.key, this.recordId});

  /// When null the screen is in "add" mode, otherwise "edit" mode.
  final String? recordId;

  bool get isEditing => recordId != null;

  @override
  State<RecordFormScreen> createState() => _RecordFormScreenState();
}

class _RecordFormScreenState extends State<RecordFormScreen> {
  final _titleCtl = TextEditingController();
  final _notesCtl = TextEditingController();
  DateTime _recordDate = DateTime.now();
  String? _photoPath;
  MedicalRecord? _original;

  @override
  void initState() {
    super.initState();
    if (widget.isEditing) {
      for (final r in context.read<RecordsListBloc>().state.records) {
        if (r.id == widget.recordId) {
          _original = r;
          break;
        }
      }
      if (_original != null) {
        _titleCtl.text = _original!.title;
        _notesCtl.text = _original!.notes ?? '';
        _recordDate = _original!.recordDate;
        _photoPath = _original!.photoPath;
      }
    }
  }

  @override
  void dispose() {
    _titleCtl.dispose();
    _notesCtl.dispose();
    super.dispose();
  }

  Future<void> _pickPhoto(ImageSource source) async {
    final picked = await ImagePicker().pickImage(
      source: source,
      imageQuality: 80,
    );
    if (picked == null) return;
    final saved = await getIt<PhotoStorageService>().savePhoto(picked.path);
    if (mounted) setState(() => _photoPath = saved);
  }

  void _save() {
    final title = _titleCtl.text.trim();
    if (title.isEmpty) return;
    final notes = _notesCtl.text.trim();
    final bloc = context.read<RecordsListBloc>();

    if (widget.isEditing && _original != null) {
      bloc.add(
        RecordsUpdateRequested(
          _original!.copyWith(
            title: title,
            notes: notes.isEmpty ? null : notes,
            photoPath: _photoPath,
            recordDate: _recordDate,
          ),
        ),
      );
    } else {
      bloc.add(
        RecordsAddRequested(
          MedicalRecord.create(
            title: title,
            notes: notes.isEmpty ? null : notes,
            photoPath: _photoPath,
            recordDate: _recordDate,
          ),
        ),
      );
    }
    if (mounted) context.pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.isEditing ? 'Edit Record' : 'Add Record'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: _titleCtl,
              decoration: const InputDecoration(
                labelText: 'Title',
                hintText: 'e.g. Blood Test',
              ),
              style: const TextStyle(fontSize: 20),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _notesCtl,
              decoration: const InputDecoration(labelText: 'Notes'),
              style: const TextStyle(fontSize: 18),
              maxLines: 3,
            ),
            const SizedBox(height: 12),
            OutlinedButton.icon(
              onPressed: () async {
                final picked = await showDatePicker(
                  context: context,
                  initialDate: _recordDate,
                  firstDate: DateTime(2000),
                  lastDate: DateTime.now().add(const Duration(days: 365)),
                );
                if (picked != null) setState(() => _recordDate = picked);
              },
              icon: const Icon(Icons.calendar_today),
              label: Text(
                'Date: ${DateFormat.yMMMd().format(_recordDate)}',
                style: const TextStyle(fontSize: 18),
              ),
            ),
            const SizedBox(height: 16),
            if (_photoPath != null) ...[
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.file(File(_photoPath!)),
              ),
              const SizedBox(height: 8),
              TextButton.icon(
                onPressed: () => setState(() => _photoPath = null),
                icon: const Icon(Icons.delete_outline),
                label: const Text('Remove photo'),
              ),
            ] else ...[
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () => _pickPhoto(ImageSource.camera),
                      icon: const Icon(Icons.camera_alt),
                      label: const Text('Camera'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () => _pickPhoto(ImageSource.gallery),
                      icon: const Icon(Icons.photo_library),
                      label: const Text('Gallery'),
                    ),
                  ),
                ],
              ),
            ],
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: _save,
              child: const Text('Save', style: TextStyle(fontSize: 20)),
            ),
          ],
        ),
      ),
    );
  }
}
