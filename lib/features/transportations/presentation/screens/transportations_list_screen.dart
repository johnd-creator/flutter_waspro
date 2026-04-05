import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/config/theme_config.dart';
import '../../../../shared/models/transportation_model.dart';
import '../providers/transportations_state.dart';
import 'transportation_detail_screen.dart';
import 'transportation_form_screen.dart';
import '../widgets/transportation_card.dart';

/// Transportations List Screen
///
/// Shows a list of transportations with filtering, search, and pagination
/// Supports offline mode with sync status indicators
class TransportationsListScreen extends ConsumerStatefulWidget {
  const TransportationsListScreen({super.key});

  @override
  ConsumerState<TransportationsListScreen> createState() => _TransportationsListScreenState();
}

class _TransportationsListScreenState extends ConsumerState<TransportationsListScreen> {
  final ScrollController _scrollController = ScrollController();
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    // Load initial data
    Future.microtask(() => ref.read(transportationsListNotifierProvider.notifier).loadTransportations());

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
      ref.read(transportationsListNotifierProvider.notifier).loadMoreTransportations();
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(transportationsListNotifierProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Transportations'),
        actions: [
          // Filter button
          PopupMenuButton<String?>(
            icon: const Icon(Icons.filter_list),
            onSelected: (status) {
              ref.read(transportationsListNotifierProvider.notifier).filterByStatus(status);
            },
            itemBuilder: (context) => [
              const PopupMenuItem(
                value: null,
                child: Text('All Transportations'),
              ),
              const PopupMenuItem(
                value: 'pending',
                child: Text('Pending'),
              ),
              const PopupMenuItem(
                value: 'dispatched',
                child: Text('Dispatched'),
              ),
              const PopupMenuItem(
                value: 'delivered',
                child: Text('Delivered'),
              ),
              const PopupMenuItem(
                value: 'cancelled',
                child: Text('Cancelled'),
              ),
            ],
          ),
          // Add new transportation button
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

          // Transportations list
          Expanded(
            child: RefreshIndicator(
              onRefresh: () => ref.read(transportationsListNotifierProvider.notifier).refresh(),
              child: state.isLoading
                  ? _buildLoading()
                  : state.errorMessage != null
                      ? _buildError(state.errorMessage!)
                      : state.transportations.isEmpty
                          ? _buildEmpty()
                          : _buildTransportationsList(state.transportations, state),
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
          hintText: 'Search transportations...',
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
              ref.read(transportationsListNotifierProvider.notifier).filterByStatus(null);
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

  Widget _buildTransportationsList(
    List<TransportationModel> transportations,
    TransportationsListState state,
  ) {
    return ListView.builder(
      controller: _scrollController,
      padding: EdgeInsets.all(16.w),
      itemCount: transportations.length + (state.hasMoreData ? 1 : 0),
      itemBuilder: (context, index) {
        if (index == transportations.length) {
          return _buildLoadingMore();
        }

        final transportation = transportations[index];
        return TransportationCard(
          transportation: transportation,
          onTap: () => _navigateToDetail(transportation.id),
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
              'Error loading transportations',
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
                ref.read(transportationsListNotifierProvider.notifier).loadTransportations();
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
              Icons.local_shipping_outlined,
              size: 64.sp,
              color: ThemeConfig.mediumGrayColor,
            ),
            SizedBox(height: 16.h),
            Text(
              'No transportations found',
              style: ThemeConfig.headline4,
            ),
            SizedBox(height: 8.h),
            Text(
              'Create your first transportation to get started',
              style: ThemeConfig.bodyMedium.copyWith(
                color: ThemeConfig.mediumGrayColor,
              ),
            ),
            SizedBox(height: 24.h),
            ElevatedButton.icon(
              onPressed: () => _navigateToForm(),
              icon: const Icon(Icons.add),
              label: const Text('Create Transportation'),
            ),
          ],
        ),
      ),
    );
  }

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'pending':
        return ThemeConfig.statusPendingColor;
      case 'dispatched':
        return ThemeConfig.statusDispatchedColor;
      case 'delivered':
        return ThemeConfig.statusApprovedColor;
      case 'cancelled':
        return ThemeConfig.statusRejectedColor;
      default:
        return ThemeConfig.mediumGrayColor;
    }
  }

  void _navigateToDetail(String transportationId) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => TransportationDetailScreen(transportationId: transportationId),
      ),
    );
  }

  void _navigateToForm() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => const TransportationFormScreen(),
      ),
    );
  }
}
