import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:provider/provider.dart' as legacy;
import 'package:go_router/go_router.dart';

import '../models/field_model.dart';
import '../providers/fields_notifier.dart';
import '../providers/farmer_profile_provider.dart';
import '../providers/auth_provider.dart';
import '../widgets/edit_field_dialog.dart';
import '../widgets/filter_bottom_sheet.dart';
import 'map_screen.dart';

class FieldListScreen extends ConsumerStatefulWidget {
  const FieldListScreen({super.key});

  @override
  ConsumerState<FieldListScreen> createState() => _FieldListScreenState();
}

class _FieldListScreenState extends ConsumerState<FieldListScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final user = ref.read(currentUserProvider);
      print('[FIELD_LIST_SCREEN] session user exists: ${user != null}');
      if (user == null) return;
      final farmerId = user['id'] as String?;
      if (farmerId == null || farmerId.isEmpty) {
        print('[FIELD_LIST_SCREEN] Invalid farmer id in session: $user');
        return;
      }
      print('[FIELD_LIST_SCREEN] Resolved farmer.id from session: $farmerId');
      context.read<FieldsNotifier>().fetchFields(farmerId);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0d0d0d),
      appBar: AppBar(
        title: legacy.Consumer<FieldsNotifier>(
          builder: (context, notifier, _) {
            return TextField(
              onChanged: notifier.setSearchQuery,
              style: const TextStyle(color: Colors.white, fontSize: 16),
              decoration: InputDecoration(
                hintText: 'Search fields...',
                hintStyle: const TextStyle(color: Colors.white54),
                prefixIcon:
                    const Icon(Icons.search_rounded, color: Colors.white54),
                suffixIcon: notifier.searchQuery.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear_rounded,
                            color: Colors.white54),
                        onPressed: () {
                          notifier.setSearchQuery('');
                          FocusScope.of(context).unfocus();
                        },
                      )
                    : null,
                filled: true,
                fillColor: Colors.white.withValues(alpha: 0.1),
                contentPadding:
                    const EdgeInsets.symmetric(vertical: 0, horizontal: 16),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(24),
                  borderSide: BorderSide.none,
                ),
              ),
            );
          },
        ),
        actions: [
          legacy.Consumer<FieldsNotifier>(
            builder: (context, notifier, _) {
              final isFiltered =
                  notifier.cropFilter != null || notifier.sortOrder != 'Newest';
              return Stack(
                alignment: Alignment.center,
                children: [
                  IconButton(
                    icon: const Icon(Icons.filter_list_rounded),
                    onPressed: () => FilterBottomSheet.show(context),
                  ),
                  if (isFiltered)
                    Positioned(
                      right: 12,
                      top: 12,
                      child: Container(
                        width: 8,
                        height: 8,
                        decoration: const BoxDecoration(
                          color: Colors.redAccent,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                ],
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.logout_rounded),
            onPressed: () async {
              ref.read(farmerProfileProvider.notifier).clear();
              await ref.read(currentUserProvider.notifier).clearSession();
              if (context.mounted) context.go('/login');
            },
          ),
          const SizedBox(width: 8),
        ],
        systemOverlayStyle: SystemUiOverlayStyle.light,
      ),
      body: legacy.Consumer<FieldsNotifier>(
        builder: (context, notifier, child) {
          if (notifier.isLoading && notifier.fields.isEmpty) {
            return const Center(
              child: CircularProgressIndicator(color: Color(0xFF00E676)),
            );
          }

          if (notifier.error != null && notifier.fields.isEmpty) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.error_outline_rounded,
                        color: Colors.redAccent, size: 48),
                    const SizedBox(height: 16),
                    Text(
                      'Failed to load fields',
                      style: const TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      notifier.error!,
                      style: const TextStyle(color: Colors.white70),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 24),
                    ElevatedButton(
                      onPressed: () {
                        final user = ref.read(currentUserProvider);
                        if (user == null) return;
                        final farmerId = user['id'] as String?;
                        if (farmerId == null || farmerId.isEmpty) return;
                        notifier.fetchFields(farmerId);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF2E7D32),
                        foregroundColor: Colors.white,
                      ),
                      child: const Text('Retry'),
                    ),
                  ],
                ),
              ),
            );
          }

          if (notifier.isEmpty) {
            return Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: const Color(0xFF2E7D32).withValues(alpha: 0.15),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.map_rounded,
                        size: 64, color: Color(0xFF66BB6A)),
                  ),
                  const SizedBox(height: 24),
                  const Text(
                    'No Fields Found',
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Tap the button below to map your first field.',
                    style: TextStyle(color: Colors.white70),
                  ),
                ],
              ),
            );
          }

          final filteredList = notifier.filteredFields;

          if (filteredList.isEmpty) {
            return Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.search_off_rounded,
                      size: 64, color: Colors.white54),
                  const SizedBox(height: 16),
                  const Text(
                    'No results found',
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Try adjusting your search or filters.',
                    style: TextStyle(color: Colors.white70),
                  ),
                  const SizedBox(height: 16),
                  TextButton.icon(
                    onPressed: () {
                      notifier.setSearchQuery('');
                      notifier.setCropFilter(null);
                    },
                    icon: const Icon(Icons.clear_all_rounded,
                        color: Color(0xFF69F0AE)),
                    label: const Text('Clear Filters',
                        style: TextStyle(color: Color(0xFF69F0AE))),
                  )
                ],
              ),
            );
          }

          return RefreshIndicator(
            onRefresh: () async {
              final user = ref.read(currentUserProvider);
              if (user == null) return;
              final farmerId = user['id'] as String?;
              if (farmerId == null || farmerId.isEmpty) return;
              await notifier.fetchFields(farmerId);
            },
            color: const Color(0xFF00E676),
            child: ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: filteredList.length,
              separatorBuilder: (_, __) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                final field = filteredList[index];
                return _FieldCard(field: field);
              },
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const MapScreen()),
          );
        },
        backgroundColor: const Color(0xFF00E676),
        foregroundColor: Colors.black,
        icon: const Icon(Icons.add_location_alt_rounded),
        label: const Text('Map New Field',
            style: TextStyle(fontWeight: FontWeight.bold)),
      ),
    );
  }
}

class _FieldCard extends StatelessWidget {
  final FieldModel field;

  const _FieldCard({required this.field});

  void _confirmDelete(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: const Color(0xFF1a1a2e),
        title:
            const Text('Delete Field', style: TextStyle(color: Colors.white)),
        content: Text(
          'Are you sure you want to delete "${field.fieldName}"? This action cannot be undone.',
          style: const TextStyle(color: Colors.white70),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child:
                const Text('Cancel', style: TextStyle(color: Colors.white54)),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(ctx);
              context.read<FieldsNotifier>().deleteField(field);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Field deleted'),
                  backgroundColor: Color(0xFFB71C1C),
                ),
              );
            },
            child:
                const Text('Delete', style: TextStyle(color: Colors.redAccent)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      color: const Color(0xFF1a1a2e),
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(
          color: const Color(0xFF4CAF50).withValues(alpha: 0.3),
          width: 1,
        ),
      ),
      margin: EdgeInsets.zero,
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => MapScreen(viewField: field),
            ),
          );
        },
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Placeholder for Map Preview/Icon
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  color: const Color(0xFF00E676).withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: const Color(0xFF00E676).withValues(alpha: 0.3),
                  ),
                ),
                child: const Icon(Icons.map_outlined,
                    color: Color(0xFF00E676), size: 32),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            field.fieldName,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        PopupMenuButton<String>(
                          icon: const Icon(Icons.more_vert_rounded,
                              color: Colors.white70),
                          color: const Color(0xFF1a1a2e),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12)),
                          onSelected: (value) {
                            if (value == 'edit') {
                              EditFieldDialog.show(context, field);
                            } else if (value == 'delete') {
                              _confirmDelete(context);
                            }
                          },
                          itemBuilder: (context) => [
                            const PopupMenuItem(
                              value: 'edit',
                              child: Row(
                                children: [
                                  Icon(Icons.edit_rounded,
                                      color: Colors.white70, size: 20),
                                  SizedBox(width: 12),
                                  Text('Edit',
                                      style: TextStyle(color: Colors.white)),
                                ],
                              ),
                            ),
                            const PopupMenuItem(
                              value: 'delete',
                              child: Row(
                                children: [
                                  Icon(Icons.delete_outline_rounded,
                                      color: Colors.redAccent, size: 20),
                                  SizedBox(width: 12),
                                  Text('Delete',
                                      style:
                                          TextStyle(color: Colors.redAccent)),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    if (field.cropType != null && field.cropType!.isNotEmpty)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 8.0),
                        child: Row(
                          children: [
                            const Icon(Icons.eco_rounded,
                                size: 16, color: Color(0xFF757575)),
                            const SizedBox(width: 6),
                            Text(
                              field.cropType!,
                              style: const TextStyle(
                                color: Colors.white70,
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                      ),
                    Row(
                      children: [
                        const Icon(Icons.landscape_rounded,
                            size: 16, color: Color(0xFF00E676)),
                        const SizedBox(width: 6),
                        Text(
                          field.areaSummary,
                          style: const TextStyle(
                            color: Color(0xFF00E676),
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: const Color(0xFF2E7D32).withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        'Mapped on ${field.formattedDate}',
                        style: const TextStyle(
                          color: Color(0xFF69F0AE),
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
