import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/config/theme_config.dart';
import '../../../../shared/models/waste_record_model.dart';

/// Waste Record Form Screen
///
/// Form for creating or editing waste records
/// Includes validation, date picker, dropdowns, and offline support
class WasteRecordFormScreen extends ConsumerStatefulWidget {
  final String? recordId; // If null, creating new record

  const WasteRecordFormScreen({super.key, this.recordId});

  @override
  ConsumerState<WasteRecordFormScreen> createState() => _WasteRecordFormScreenState();
}

class _WasteRecordFormScreenState extends ConsumerState<WasteRecordFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _dateController = TextEditingController();
  final _quantityController = TextEditingController();
  final _unitController = TextEditingController();
  final _sourceController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _notesController = TextEditingController();

  DateTime? _selectedDate;
  String? _selectedWasteTypeId;
  bool _isSaving = false;

  // Mock waste types - will be fetched from API
  final List<Map<String, String>> _wasteTypes = [
    {'id': '1', 'name': 'Fly Ash'},
    {'id': '2', 'name': 'Bottom Ash'},
    {'id': '3', 'name': 'Slag'},
    {'id': '4', 'name': 'Dust'},
    {'id': '5', 'name': 'Other'},
  ];

  @override
  void initState() {
    super.initState();
    if (widget.recordId != null) {
      // Load existing record for editing
      _loadRecord();
    } else {
      // Set default date to today
      _selectedDate = DateTime.now();
      _dateController.text = _formatDate(_selectedDate!);
    }
  }

  @override
  void dispose() {
    _dateController.dispose();
    _quantityController.dispose();
    _unitController.dispose();
    _sourceController.dispose();
    _descriptionController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  Future<void> _loadRecord() async {
    // TODO: Load record from provider for editing
    // For now, show a coming soon message
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Edit mode coming soon!')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.recordId == null ? 'New Waste Record' : 'Edit Waste Record'),
        actions: [
          // Save as draft button
          if (widget.recordId == null)
            TextButton(
              onPressed: _isSaving ? null : () => _saveRecord(true),
              child: const Text('Save Draft'),
            ),
          // Submit button
          ElevatedButton(
            onPressed: _isSaving ? null : () => _saveRecord(false),
            child: _isSaving
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                  )
                : const Text('Submit'),
          ),
        ],
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: EdgeInsets.all(16.w),
          children: [
            // Date picker
            _buildDatePicker(),

            SizedBox(height: 16.h),

            // Waste type dropdown
            _buildWasteTypeDropdown(),

            SizedBox(height: 16.h),

            // Quantity and Unit
            Row(
              children: [
                Expanded(child: _buildQuantityField()),
                SizedBox(width: 12.w),
                Expanded(child: _buildUnitField()),
              ],
            ),

            SizedBox(height: 16.h),

            // Source field
            _buildSourceField(),

            SizedBox(height: 16.h),

            // Description field
            _buildDescriptionField(),

            SizedBox(height: 16.h),

            // Notes field
            _buildNotesField(),

            SizedBox(height: 16.h),

            // Offline warning
            _buildOfflineWarning(),

            SizedBox(height: 80.h), // Bottom padding
          ],
        ),
      ),
    );
  }

  Widget _buildDatePicker() {
    return Card(
      child: ListTile(
        leading: const Icon(Icons.calendar_today),
        title: const Text('Date'),
        subtitle: Text(_dateController.text.isEmpty ? 'Select date' : _dateController.text),
        trailing: const Icon(Icons.arrow_drop_down),
        onTap: _pickDate,
      ),
    );
  }

  Widget _buildWasteTypeDropdown() {
    return Card(
      child: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Waste Type',
              style: ThemeConfig.bodyMedium.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: 12.h),
            DropdownButtonFormField<String>(
              initialValue: _selectedWasteTypeId,
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8.r),
                ),
                contentPadding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
              ),
              items: _wasteTypes.map((type) {
                return DropdownMenuItem<String>(
                  value: type['id'],
                  child: Text(type['name']!),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  _selectedWasteTypeId = value;
                });
              },
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please select waste type';
                }
                return null;
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuantityField() {
    return Card(
      child: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Quantity',
              style: ThemeConfig.bodyMedium.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: 12.h),
            TextFormField(
              controller: _quantityController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8.r),
                ),
                contentPadding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                hintText: 'Enter quantity',
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter quantity';
                }
                if (double.tryParse(value) == null) {
                  return 'Please enter a valid number';
                }
                return null;
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildUnitField() {
    return Card(
      child: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Unit',
              style: ThemeConfig.bodyMedium.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: 12.h),
            TextFormField(
              controller: _unitController,
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8.r),
                ),
                contentPadding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                hintText: 'kg, tons, etc.',
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Required';
                }
                return null;
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSourceField() {
    return Card(
      child: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Source',
              style: ThemeConfig.bodyMedium.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: 12.h),
            TextFormField(
              controller: _sourceController,
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8.r),
                ),
                contentPadding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                hintText: 'e.g., Plant A, Boiler 1',
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter source';
                }
                return null;
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDescriptionField() {
    return Card(
      child: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Description',
              style: ThemeConfig.bodyMedium.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: 12.h),
            TextFormField(
              controller: _descriptionController,
              maxLines: 3,
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8.r),
                ),
                contentPadding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                hintText: 'Enter description (optional)',
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNotesField() {
    return Card(
      child: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Notes',
              style: ThemeConfig.bodyMedium.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: 12.h),
            TextFormField(
              controller: _notesController,
              maxLines: 4,
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8.r),
                ),
                contentPadding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                hintText: 'Additional notes (optional)',
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOfflineWarning() {
    return Card(
      color: ThemeConfig.warningColor.withValues(alpha: 0.1),
      child: ListTile(
        leading: Icon(
          Icons.cloud_off,
          color: ThemeConfig.warningColor,
        ),
        title: Text(
          'Offline Mode',
          style: ThemeConfig.bodyMedium.copyWith(
            fontWeight: FontWeight.w600,
            color: ThemeConfig.warningColor,
          ),
        ),
        subtitle: const Text(
          'This record will be saved locally and synced when you\'re back online.',
        ),
      ),
    );
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime.now().add(const Duration(days: 30)),
    );

    if (picked != null) {
      setState(() {
        _selectedDate = picked;
        _dateController.text = _formatDate(picked);
      });
    }
  }

  Future<void> _saveRecord(bool asDraft) async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() {
      _isSaving = true;
    });

    try {
      // Create request object
      CreateWasteRecordRequest(
        date: _selectedDate!,
        quantity: double.parse(_quantityController.text),
        unit: _unitController.text,
        source: _sourceController.text,
        description: _descriptionController.text.isNotEmpty
            ? _descriptionController.text
            : null,
        notes: _notesController.text.isNotEmpty ? _notesController.text : null,
        wasteTypeId: _selectedWasteTypeId!,
      );

      // TODO: Call repository to save record
      // For now, just show success message
      await Future.delayed(const Duration(seconds: 1));

      if (mounted) {
        String message;
        if (asDraft) {
          message = 'Draft saved successfully';
        } else {
          message = 'Waste record submitted for approval';
        }

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(message),
            backgroundColor: ThemeConfig.successColor,
          ),
        );

        Navigator.of(context).pop(true); // Return success
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error saving record: ${e.toString()}'),
            backgroundColor: ThemeConfig.errorColor,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isSaving = false;
        });
      }
    }
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }
}
