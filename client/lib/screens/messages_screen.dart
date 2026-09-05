import 'package:flutter/material.dart';

class MessagesScreen extends StatelessWidget {
  const MessagesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1E1C16), // Dark brown/black theme
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text('Messages', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24, color: Colors.white)),
        actions: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(color: const Color(0xFF292524), borderRadius: BorderRadius.circular(12)),
            child: const Icon(Icons.search, color: Color(0xFFF59E0B)),
          ),
          const SizedBox(width: 12),
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(color: const Color(0xFF292524), borderRadius: BorderRadius.circular(12)),
            child: const Icon(Icons.tune, color: Color(0xFFF59E0B)),
          ),
          const SizedBox(width: 20),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              children: [
                Expanded(child: _buildTab('My Chats', true)),
                const SizedBox(width: 12),
                Expanded(child: _buildTab('Unassigned', false, count: 4)),
                const SizedBox(width: 12),
                Expanded(child: _buildTab('Closed', false)),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              children: [
                _buildMessageCard(
                  name: 'Metro Transit Authority',
                  sender: 'Alex Johnson (Admin)',
                  message: 'We need urgent assistance with the API integration for the new route...',
                  time: '2m ago',
                  unreadCount: 3,
                  isOnline: true,
                  highlight: true,
                  color: const Color(0xFF064E3B),
                ),
                _buildMessageCard(
                  name: 'CityLink Express',
                  sender: 'Sarah Miller (Support)',
                  message: 'Thank you for the update on the driver dashboard. We\'ll monitor it for the next few hours.',
                  time: '15m ago',
                  isRead: true,
                  isOnline: false, // Idle
                  color: const Color(0xFF1F2937),
                ),
                _buildMessageCard(
                  name: 'Global Logistics Corp',
                  sender: 'Waiting for Assignee...',
                  message: 'SYSTEM ALERT: Primary server connection lost for Tenant #882. All GPS pings are...',
                  time: '',
                  isUrgent: true,
                  color: const Color(0xFF064E3B),
                ),
                _buildMessageCard(
                  name: 'Pacific Freight',
                  sender: 'Mark Thompson (Admin)',
                  message: 'Can you send the documentation for the bulk upload feature again?',
                  time: '1h ago',
                  isOnline: true,
                  color: const Color(0xFF1F2937),
                ),
                _buildMessageCard(
                  name: 'Skyline Transit',
                  sender: 'Linda Chen (Manager)',
                  message: 'The billing cycle has been updated for...',
                  time: '3h ago',
                  color: const Color(0xFF1F2937),
                ),
              ],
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
        backgroundColor: const Color(0xFF1E1C16),
        selectedItemColor: const Color(0xFFF59E0B),
        unselectedItemColor: Colors.grey,
        currentIndex: 1, // Inbox
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.dashboard), label: 'Dashboard'),
          BottomNavigationBarItem(icon: Icon(Icons.chat_bubble), label: 'Inbox'),
          BottomNavigationBarItem(icon: Icon(Icons.analytics), label: 'Analytics'),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: 'Settings'),
        ],
      ),
    );
  }

  Widget _buildTab(String label, bool isActive, {int? count}) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        color: isActive ? const Color(0xFFF59E0B) : const Color(0xFF292524),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            label,
            style: TextStyle(
              color: isActive ? Colors.black : Colors.grey,
              fontWeight: FontWeight.bold,
              fontSize: 12,
            ),
          ),
          if (count != null) ...[
            const SizedBox(width: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                color: const Color(0xFF78350F),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text('$count', style: const TextStyle(color: Color(0xFFF59E0B), fontSize: 10, fontWeight: FontWeight.bold)),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildMessageCard({
    required String name,
    required String sender,
    required String message,
    required String time,
    int unreadCount = 0,
    bool isRead = false,
    bool isOnline = false,
    bool isUrgent = false,
    bool highlight = false,
    required Color color,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF292524),
        borderRadius: BorderRadius.circular(16),
        border: highlight ? Border.all(color: const Color(0xFFF59E0B), width: 1) : Border.all(color: Colors.white.withValues(alpha: 0.05)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              CircleAvatar(
                radius: 24,
                backgroundColor: color,
                child: const Icon(Icons.business, color: Colors.white70, size: 20), // Placeholder icon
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
                      border: Border.all(color: const Color(0xFF292524), width: 2),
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
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        name,
                        style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    if (isUrgent)
                      const Text('URGENT', style: TextStyle(color: Color(0xFFF59E0B), fontSize: 10, fontWeight: FontWeight.bold, fontStyle: FontStyle.italic))
                    else if (time.isNotEmpty)
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(time, style: TextStyle(color: highlight ? const Color(0xFFF59E0B) : Colors.grey[500], fontSize: 10)),
                        ],
                      ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(sender, style: TextStyle(color: Colors.grey[300], fontSize: 13, fontWeight: FontWeight.w500)),
                const SizedBox(height: 4),
                Text(
                  message,
                  style: TextStyle(color: Colors.grey[500], fontSize: 12),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          if (unreadCount > 0)
            Container(
              margin: const EdgeInsets.only(left: 8, top: 20),
              width: 20,
              height: 20,
              decoration: const BoxDecoration(
                color: Color(0xFFF59E0B),
                shape: BoxShape.circle,
              ),
              child: Center(child: Text('$unreadCount', style: const TextStyle(color: Colors.black, fontSize: 10, fontWeight: FontWeight.bold))),
            ),
          if (isRead)
             Padding(
               padding: const EdgeInsets.only(left: 8, top: 20),
               child: Icon(Icons.done_all, color: Colors.grey[600], size: 16),
             ),
        ],
      ),
    );
  }
}
