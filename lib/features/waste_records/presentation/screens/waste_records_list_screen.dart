import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/config/theme_config.dart';
import '../../../../shared/models/waste_record_model.dart';
import '../providers/waste_records_state.dart';
import 'waste_record_detail_screen.dart';
import 'waste_record_form_screen.dart';
import '../widgets/waste_record_card.dart';

/// Waste Records List Screen
///
/// Shows a list of waste records with filtering, search, and pagination
/// Supports offline mode with sync status indicators
class WasteRecordsListScreen extends ConsumerStatefulWidget {
  const WasteRecordsListScreen({super.key});

  @override
  ConsumerState<WasteRecordsListScreen> createState() => _WasteRecordListScreenState();
}

class _WasteRecordListScreenState extends ConsumerState<WasteRecordsListScreen> {
  final ScrollController _scrollController = ScrollController();
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    // Load initial data
    Future.microtask(() => ref.read(wasteRecordsListNotifierProvider.notifier).loadWasteRecords());

    // Setup pagination listener
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent * 0.8) {
      ref.read(wasteRecordsListNotifierProvider.notifier).loadMoreRecords();
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(wasteRecordsListNotifierProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Waste Records'),
        actions: [
          // Filter button
          PopupMenuButton<String?>(
            icon: const Icon(Icons.filter_list),
            onSelected: (status) {
              ref.read(wasteRecordsListNotifierProvider.notifier).filterByStatus(status);
            },
            itemBuilder: (context) => [
              const PopupMenuItem(
                value: null,
                child: Text('All Records'),
              ),
              const PopupMenuItem(
                value: 'draft',
                child: Text('Draft'),
              ),
              const PopupMenuItem(
                value: 'submitted',
                child: Text('Submitted'),
              ),
              const PopupMenuItem(
                value: 'approved',
                child: Text('Approved'),
              ),
              const PopupMenuItem(
                value: 'rejected',
                child: Text('Rejected'),
              ),
            ],
          ),
          // Add new record button
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () => _navigateToForm(),
          ),
        ],
      ),
      body: Column(
        children: [
          // Search bar
          _buildSearchBar(state.selectedStatus),

          // Status filter chip (if selected)
          if (state.selectedStatus != null)
            _buildStatusFilterChip(state.selectedStatus!),

          // Records list
          Expanded(
            child: RefreshIndicator(
              onRefresh: () => ref.read(wasteRecordsListNotifierProvider.notifier).refresh(),
              child: state.isLoading
                  ? _buildLoading()
                  : state.errorMessage != null
                      ? _buildError(state.errorMessage!)
                      : state.records.isEmpty
                          ? _buildEmpty()
                          : _buildRecordsList(state.records, state),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar(String? selectedStatus) {
    return Container(
      padding: EdgeInsets.all(16.w),
      child: TextField(
        controller: _searchController,
        decoration: InputDecoration(
          hintText: 'Search waste records...',
          prefixIcon: const Icon(Icons.search),
          suffixIcon: _searchController.text.isNotEmpty
              ? IconButton(
                  icon: const Icon(Icons.clear),
                  onPressed: () {
                    _searchController.clear();
                    setState(() {});
                  },
                )
              : null,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12.r),
          ),
          filled: true,
          fillColor: Theme.of(context).colorScheme.surface,
        ),
        onChanged: (value) => setState(() {}),
      ),
    );
  }

  Widget _buildStatusFilterChip(String status) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
      child: Wrap(
        spacing: 8.w,
        children: [
          Chip(
            label: Text(status.toUpperCase()),
            deleteIcon: const Icon(Icons.close, size: 18),
            onDeleted: () {
              ref.read(wasteRecordsListNotifierProvider.notifier).filterByStatus(null);
            },
            backgroundColor: _getStatusColor(status).withValues(alpha: 0.1),
            labelStyle: TextStyle(
              color: _getStatusColor(status),
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRecordsList(
    List<WasteRecordModel> records,
    WasteRecordsListState state,
  ) {
    return ListView.builder(
      controller: _scrollController,
      padding: EdgeInsets.all(16.w),
      itemCount: records.length + (state.hasMoreData ? 1 : 0),
      itemBuilder: (context, index) {
        if (index == records.length) {
          return _buildLoadingMore();
        }

        final record = records[index];
        return WasteRecordCard(
          record: record,
          onTap: () => _navigateToDetail(record.id),
        );
      },
    );
  }

  Widget _buildLoading() {
    return const Center(
      child: CircularProgressIndicator(),
    );
  }

  Widget _buildLoadingMore() {
    return Container(
      padding: EdgeInsets.all(16.w),
      alignment: Alignment.center,
      child: const CircularProgressIndicator(),
    );
  }

  Widget _buildError(String error) {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(24.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.error_outline,
              size: 64.sp,
              color: ThemeConfig.errorColor,
            ),
            SizedBox(height: 16.h),
            Text(
              'Error loading records',
              style: ThemeConfig.headline4,
            ),
            SizedBox(height: 8.h),
            Text(
              error,
              style: ThemeConfig.bodyMedium,
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 24.h),
            ElevatedButton(
              onPressed: () {
                ref.read(wasteRecordsListNotifierProvider.notifier).loadWasteRecords();
              },
              child: const Text('Retry'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmpty() {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(24.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.inbox_outlined,
              size: 64.sp,
              color: ThemeConfig.mediumGrayColor,
            ),
            SizedBox(height: 16.h),
            Text(
              'No waste records found',
              style: ThemeConfig.headline4,
            ),
            SizedBox(height: 8.h),
            Text(
              'Create your first waste record to get started',
              style: ThemeConfig.bodyMedium.copyWith(
                color: ThemeConfig.mediumGrayColor,
              ),
            ),
            SizedBox(height: 24.h),
            ElevatedButton.icon(
              onPressed: () => _navigateToForm(),
              icon: const Icon(Icons.add),
              label: const Text('Create Record'),
            ),
          ],
        ),
      ),
    );
  }

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'draft':
        return ThemeConfig.statusDraftColor;
      case 'submitted':
        return ThemeConfig.statusSubmittedColor;
      case 'approved':
        return ThemeConfig.statusApprovedColor;
      case 'rejected':
        return ThemeConfig.statusRejectedColor;
      default:
        return ThemeConfig.mediumGrayColor;
    }
  }

  void _navigateToDetail(String recordId) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => WasteRecordDetailScreen(recordId: recordId),
      ),
    );
  }

  void _navigateToForm() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => const WasteRecordFormScreen(),
      ),
    );
  }
}
