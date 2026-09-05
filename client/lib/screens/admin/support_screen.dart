import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../viewmodels/admin_viewmodel.dart';

class SupportScreen extends ConsumerWidget {
  const SupportScreen({super.key});

  Color _priorityColor(String priority) {
    switch (priority.toUpperCase()) {
      case 'HIGH':
      case 'URGENT':
        return const Color(0xFFEF4444);
      case 'MEDIUM':
        return const Color(0xFFF59E0B);
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ticketsAsync = ref.watch(supportTicketsProvider(const {'page': 1, 'limit': 50}));
    final totalLabel = ticketsAsync.whenOrNull(
      data: (d) => '${d['meta']?['total'] ?? (d['data'] as List?)?.length ?? 0} Active Requests',
    ) ?? 'Loading...';

    return Scaffold(
      backgroundColor: const Color(0xFF1C1917),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Support', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24, color: Colors.white)),
            Text(totalLabel, style: const TextStyle(fontSize: 12, color: Color(0xFFF59E0B))),
          ],
        ),
        actions: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: const Color(0xFF292524),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.white10),
            ),
            child: const Icon(Icons.bar_chart, color: Color(0xFFF59E0B), size: 20),
          ),
          const SizedBox(width: 16),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: TextField(
              style: const TextStyle(color: Colors.white),
              decoration: InputDecoration(
                hintText: 'Search tickets, tenants, or IDs...',
                hintStyle: const TextStyle(color: Colors.grey),
                prefixIcon: const Icon(Icons.search, color: Colors.grey),
                filled: true,
                fillColor: const Color(0xFF292524),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
                contentPadding: const EdgeInsets.symmetric(vertical: 14),
              ),
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: 40,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              children: [
                _buildFilterChip('All Tickets', true, const Color(0xFFF59E0B)),
                const SizedBox(width: 8),
                _buildFilterChip('Urgent', false, const Color(0xFFEF4444)),
                const SizedBox(width: 8),
                _buildFilterChip('Medium', false, const Color(0xFFF59E0B)),
                const SizedBox(width: 8),
                _buildFilterChip('Tenant', false, Colors.grey),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Expanded(
            child: ticketsAsync.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (err, _) => Center(
                child: Text('Failed to load tickets', style: TextStyle(color: Colors.grey[500])),
              ),
              data: (res) {
                final items = (res['data'] as List?) ?? [];
                if (items.isEmpty) {
                  return Center(
                    child: Text('No tickets found', style: TextStyle(color: Colors.grey[500])),
                  );
                }
                return ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  itemCount: items.length + 1,
                  itemBuilder: (context, index) {
                    if (index == items.length) return const SizedBox(height: 80);
                    final t = items[index] as Map<String, dynamic>;
                    final subject = (t['subject'] ?? '').toString();
                    final priority = (t['priority'] ?? 'MEDIUM').toString();
                    final status = (t['status'] ?? 'OPEN').toString();
                    final createdAt = (t['created_at'] ?? t['createdAt'] ?? '').toString();
                    final requester = t['requester'] as Map<String, dynamic>?;
                    final requesterName = requester?['full_name'] ?? requester?['fullName'] ?? t['requester_email'] ?? '';
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: _buildTicketCard(
                        id: '#${t['id']}',
                        title: subject,
                        tenant: requesterName.toString(),
                        description: (t['description'] ?? subject).toString(),
                        status: priority.toUpperCase(),
                        statusColor: _priorityColor(priority),
                        time: createdAt,
                        borderColor: status == 'OPEN' ? _priorityColor(priority) : null,
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: const Color(0xFFF59E0B),
        child: const Icon(Icons.add_comment, color: Colors.black),
      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: const Color(0xFF1C1917),
        selectedItemColor: const Color(0xFFF59E0B),
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.confirmation_number), label: 'TICKETS'),
          BottomNavigationBarItem(icon: Icon(Icons.dns), label: 'TENANTS'),
          BottomNavigationBarItem(icon: Icon(Icons.history), label: 'HISTORY'),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: 'CONFIG'),
        ],
      ),
    );
  }

  Widget _buildFilterChip(String label, bool isSelected, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: isSelected ? color : const Color(0xFF292524),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: isSelected ? color : Colors.transparent),
      ),
      child: Center(
        child: Row(
          children: [
            if (!isSelected && label != 'All Tickets') ...[
              Container(width: 6, height: 6, decoration: BoxDecoration(color: color, shape: BoxShape.circle)),
              const SizedBox(width: 8),
            ],
            Text(
              label,
              style: TextStyle(
                color: isSelected ? Colors.black : Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 12,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTicketCard({
    required String id,
    required String title,
    required String tenant,
    required String description,
    required String status,
    required Color statusColor,
    required String time,
    String? assigned,
    String? messages,
    bool hasUser = false,
    Color? borderColor,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF292524),
        borderRadius: BorderRadius.circular(16),
        border: Border(
          left: BorderSide(color: borderColor ?? Colors.grey, width: 4),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Icon(Icons.store, color: Colors.white70),
                  ),
                  const SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14)),
                      const SizedBox(height: 2),
                      RichText(
                        text: TextSpan(
                          children: [
                            TextSpan(text: tenant, style: const TextStyle(color: Color(0xFFF59E0B), fontSize: 12)),
                            TextSpan(text: ' • ID: $id', style: const TextStyle(color: Colors.grey, fontSize: 12)),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: statusColor.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(status, style: TextStyle(color: statusColor, fontSize: 10, fontWeight: FontWeight.bold)),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(description, style: const TextStyle(color: Colors.grey, fontSize: 12, height: 1.4)),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              if (assigned != null)
                Text(assigned, style: TextStyle(color: assigned == 'Admin Assigned' ? const Color(0xFFF59E0B) : Colors.grey, fontSize: 12, fontStyle: FontStyle.italic))
              else if (messages != null)
                Row(
                  children: [
                    const Icon(Icons.flag, color: Color(0xFFF59E0B), size: 14),
                    const SizedBox(width: 4),
                    Text(messages, style: const TextStyle(color: Color(0xFFF59E0B), fontSize: 12, fontWeight: FontWeight.bold)),
                  ],
                )
              else if (hasUser)
                const CircleAvatar(radius: 10, backgroundColor: Color(0xFF44403C), child: Icon(Icons.person, size: 12, color: Colors.grey))
              else
                const SizedBox(),
              Row(
                children: [
                  const Icon(Icons.access_time, size: 12, color: Colors.grey),
                  const SizedBox(width: 4),
                  Text(time, style: const TextStyle(color: Colors.grey, fontSize: 12)),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
