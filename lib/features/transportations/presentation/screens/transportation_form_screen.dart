import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/config/theme_config.dart';
import '../../../../shared/models/transportation_model.dart';

/// Transportation Form Screen
///
/// Form for creating or editing transportations
/// Includes validation, waste record selection, vendor selection
class TransportationFormScreen extends ConsumerStatefulWidget {
  final String? transportationId; // If null, creating new transportation

  const TransportationFormScreen({super.key, this.transportationId});

  @override
  ConsumerState<TransportationFormScreen> createState() => _TransportationFormScreenState();
}

class _TransportationFormScreenState extends ConsumerState<TransportationFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _dateController = TextEditingController();
  final _quantityController = TextEditingController();
  final _unitController = TextEditingController();

  DateTime? _selectedDate;
  String? _selectedWasteRecordId;
  String? _selectedVendorId;
  bool _isSaving = false;

  // Mock data - will be fetched from API
  final List<Map<String, dynamic>> _wasteRecords = [
    {
      'id': '1',
      'record_number': 'WR-2024-001',
      'waste_type': {'name': 'Fly Ash'},
      'quantity': 500.0,
      'remaining_quantity': 300.0,
      'unit': 'kg',
    },
    {
      'id': '2',
      'record_number': 'WR-2024-002',
      'waste_type': {'name': 'Bottom Ash'},
      'quantity': 1000.0,
      'remaining_quantity': 800.0,
      'unit': 'kg',
    },
  ];

  final List<Map<String, String>> _vendors = [
    {'id': '1', 'name': 'Vendor ABC'},
    {'id': '2', 'name': 'Vendor XYZ'},
    {'id': '3', 'name': 'Vendor PQR'},
  ];

  @override
  void initState() {
    super.initState();
    if (widget.transportationId != null) {
      // Load existing transportation for editing
      _loadTransportation();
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
    super.dispose();
  }

  Future<void> _loadTransportation() async {
    // TODO: Load transportation from provider for editing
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
        title: Text(widget.transportationId == null ? 'New Transportation' : 'Edit Transportation'),
        actions: [
          ElevatedButton(
            onPressed: _isSaving ? null : () => _saveTransportation(),
            child: _isSaving
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                  )
                : const Text('Create'),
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

            // Waste record dropdown
            _buildWasteRecordDropdown(),

            SizedBox(height: 16.h),

            // Vendor dropdown
            _buildVendorDropdown(),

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

  Widget _buildWasteRecordDropdown() {
    return Card(
      child: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Waste Record',
              style: ThemeConfig.bodyMedium.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: 12.h),
            DropdownButtonFormField<String>(
              initialValue: _selectedWasteRecordId,
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8.r),
                ),
                contentPadding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
              ),
              items: _wasteRecords.map((record) {
                return DropdownMenuItem<String>(
                  value: record['id'],
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(record['record_number']),
                      Text(
                        '${record['waste_type']['name']} - ${record['remaining_quantity']} ${record['unit']} remaining',
                        style: ThemeConfig.bodySmall.copyWith(
                          color: ThemeConfig.mediumGrayColor,
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  _selectedWasteRecordId = value;
                  // Auto-fill quantity and unit
                  if (value != null) {
                    final record = _wasteRecords.firstWhere((r) => r['id'] == value);
                    _quantityController.text = record['remaining_quantity'].toString();
                    _unitController.text = record['unit'];
                  }
                });
              },
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please select waste record';
                }
                return null;
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildVendorDropdown() {
    return Card(
      child: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Vendor',
              style: ThemeConfig.bodyMedium.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: 12.h),
            DropdownButtonFormField<String>(
              initialValue: _selectedVendorId,
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8.r),
                ),
                contentPadding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
              ),
              items: _vendors.map((vendor) {
                return DropdownMenuItem<String>(
                  value: vendor['id'],
                  child: Text(vendor['name']!),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  _selectedVendorId = value;
                });
              },
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please select vendor';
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
          'This transportation will be saved locally and synced when you\'re back online.',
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

  Future<void> _saveTransportation() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() {
      _isSaving = true;
    });

    try {
      // Create request object
      CreateTransportationRequest(
        date: _selectedDate!,
        quantity: double.parse(_quantityController.text),
        unit: _unitController.text,
        wasteRecordId: _selectedWasteRecordId!,
        vendorId: _selectedVendorId!,
      );

      // TODO: Call repository to save transportation
      await Future.delayed(const Duration(seconds: 1));

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Transportation created successfully'),
            backgroundColor: ThemeConfig.successColor,
          ),
        );

        Navigator.of(context).pop(true); // Return success
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error saving transportation: ${e.toString()}'),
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
