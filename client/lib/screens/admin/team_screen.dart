import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../utils/constants.dart';
import '../../viewmodels/admin_viewmodel.dart';

class TeamScreen extends ConsumerWidget {
  const TeamScreen({super.key});

  Color _roleColor(String role) {
    switch (role.toUpperCase()) {
      case 'ADMIN': return Colors.blue;
      case 'MANAGER': return Colors.purple;
      case 'DRIVER': return Colors.teal;
      case 'STAFF': return Colors.amber;
      default: return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final usersAsync = ref.watch(usersListProvider(const {'page': 1, 'limit': 50}));
    return Scaffold(
      backgroundColor: const Color(0xFF0B0E14),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text('Team & Staff', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        actions: [
          IconButton(icon: const Icon(Icons.filter_list, color: AppColors.primary), onPressed: () {}),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search by name, email or role...',
                hintStyle: TextStyle(color: Colors.grey[600]),
                prefixIcon: Icon(Icons.search, color: Colors.grey[600]),
                filled: true,
                fillColor: const Color(0xFF151A23),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
                contentPadding: const EdgeInsets.symmetric(vertical: 0),
              ),
              style: const TextStyle(color: Colors.white),
            ),
          ),

          Expanded(
            child: usersAsync.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (err, _) => Center(
                child: Text('Failed to load team', style: TextStyle(color: Colors.grey[500])),
              ),
              data: (res) {
                final items = (res['data'] as List?) ?? [];
                if (items.isEmpty) {
                  return Center(
                    child: Text('No team members found', style: TextStyle(color: Colors.grey[500])),
                  );
                }
                return ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  itemCount: items.length,
                  itemBuilder: (context, index) {
                    final u = items[index] as Map<String, dynamic>;
                    final name = (u['full_name'] ?? u['fullName'] ?? u['email'] ?? '').toString();
                    final email = (u['email'] ?? '').toString();
                    final role = (u['role'] ?? 'STAFF').toString().toUpperCase();
                    final isActive = u['is_active'] ?? u['isActive'] ?? true;
                    final isPending = !isActive;
                    return _buildTeamMember(
                      name,
                      email,
                      role,
                      _roleColor(role),
                      'https://i.pravatar.cc/150?u=${u['id']}',
                      isActive == true,
                      isPending: isPending,
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: const Color(0xFF0B0E14),
        selectedItemColor: AppColors.primary,
        unselectedItemColor: Colors.grey,
        currentIndex: 2, // Team
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.grid_view), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.local_shipping), label: 'Fleet'),
          BottomNavigationBarItem(icon: Icon(Icons.people), label: 'Team'),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: 'Admin'),
        ],
      ),
    );
  }

  Widget _buildTeamMember(String name, String email, String role, Color roleColor, String imageUrl, bool isOnline, {bool isPending = false}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFF151A23),
        borderRadius: BorderRadius.circular(16),
        border: isPending ? Border.all(color: AppColors.primary.withValues(alpha: 0.3), style: BorderStyle.solid, width: 1) : null,
      ),
      child: Row(
        children: [
          Stack(
            children: [
              if (isPending)
                const CircleAvatar(
                  radius: 24,
                  backgroundColor: Color(0xFF1F2937),
                  child: Icon(Icons.mail_outline, color: Colors.grey),
                )
              else
                CircleAvatar(
                  radius: 24,
                  backgroundImage: NetworkImage(imageUrl),
                ),
              if (isOnline)
                Positioned(
                  bottom: 0,
                  right: 0,
                  child: Container(
                    width: 12,
                    height: 12,
                    decoration: BoxDecoration(
                      color: const Color(0xFF10B981),
                      shape: BoxShape.circle,
                      border: Border.all(color: const Color(0xFF151A23), width: 2),
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      name.toUpperCase(),
                      style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(
                        color: roleColor.withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        role,
                        style: TextStyle(color: roleColor, fontSize: 8, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(email, style: TextStyle(color: Colors.grey[500], fontSize: 12)),
              ],
            ),
          ),
          if (isPending) ...[
            IconButton(icon: const Icon(Icons.history, color: Colors.grey, size: 20), onPressed: () {}),
            IconButton(icon: const Icon(Icons.close, color: Colors.grey, size: 20), onPressed: () {}),
          ] else ...[
            IconButton(icon: const Icon(Icons.edit, color: Colors.grey, size: 20), onPressed: () {}),
            IconButton(icon: const Icon(Icons.delete_outline, color: Colors.grey, size: 20), onPressed: () {}),
          ],
        ],
      ),
    );
  }
}
