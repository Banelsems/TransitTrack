import 'package:flutter/material.dart';

class ReputationManagementScreen extends StatelessWidget {
  const ReputationManagementScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0B0E14),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Reputation Management', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 20)),
            Text('Monitor and moderate customer feedback for your logistics services.', style: TextStyle(color: Colors.grey[500], fontSize: 12)),
          ],
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 20),
            child: ElevatedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.download, size: 16),
              label: const Text('Export Report'),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF0EA5E9), // Light Blue
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              ),
            ),
          ),
        ],
      ),
      body: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Sidebar Filter
          Container(
            width: 280,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              border: Border(right: BorderSide(color: Colors.white.withValues(alpha: 0.05))),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('FILTER BY', style: TextStyle(color: Colors.grey[500], fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 1.2)),
                const SizedBox(height: 16),
                _buildFilterItem(Icons.schedule, 'Pending Approval', count: 12, isActive: true),
                _buildFilterItem(Icons.star_border, 'Top Rated'),
                _buildFilterItem(Icons.new_releases, 'Recent'),
                _buildFilterItem(Icons.warning_amber, 'Critical/Low'),
                _buildFilterItem(Icons.archive_outlined, 'Archived'),

                const SizedBox(height: 32),
                Text('SEARCH', style: TextStyle(color: Colors.grey[500], fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 1.2)),
                const SizedBox(height: 12),
                TextField(
                  decoration: InputDecoration(
                    hintText: 'Tracking ID or Client...',
                    hintStyle: TextStyle(color: Colors.grey[600], fontSize: 14),
                    prefixIcon: Icon(Icons.search, color: Colors.grey[600], size: 18),
                    filled: true,
                    fillColor: const Color(0xFF151A23),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: BorderSide.none),
                    contentPadding: const EdgeInsets.symmetric(vertical: 0),
                  ),
                  style: const TextStyle(color: Colors.white),
                ),
              ],
            ),
          ),

          // Main Content
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Stats Row
                  Row(
                    children: [
                      Expanded(child: _buildStatCard('AVERAGE RATING', '4.8', '/5.0', '+0.2 this month', Icons.star, const Color(0xFF0EA5E9))),
                      const SizedBox(width: 16),
                      Expanded(child: _buildStatCard('TOTAL REVIEWS', '1,240', '', '85% Approval rate', Icons.chat_bubble, const Color(0xFF0EA5E9))),
                      const SizedBox(width: 16),
                      Expanded(child: _buildStatCard('PENDING APPROVAL', '12', '', 'Action required today', Icons.assignment, const Color(0xFFF59E0B))),
                      const SizedBox(width: 16),
                      Expanded(child: _buildStatCard('PUBLIC VISIBILITY', '92%', '', 'Growth of 5% vs LY', Icons.visibility, const Color(0xFF10B981))),
                    ],
                  ),

                  const SizedBox(height: 32),

                  // Reviews List
                  _buildReviewItem(
                    'Global Logistics Co.',
                    '2 hours ago',
                    'Exceptional visibility on our last ocean freight shipment. The real-time tracking dashboard was incredibly accurate, and our customer was able to prepare their warehouse exactly on time. Best logistics tech we\'ve used this year.',
                    5,
                    'GL',
                    const Color(0xFF1E3A8A),
                    '#TT-9921-XF',
                    'PENDING',
                    const Color(0xFFF59E0B),
                  ),
                  _buildReviewItem(
                    'Swift Air Cargo',
                    'Yesterday',
                    'The automated notification system saved us hours of manual emailing. There was a slight delay in the API update for one of the transshipment points, but overall a solid 4.5 star experience.',
                    4,
                    'SA',
                    const Color(0xFF1E1C16),
                    '#TT-8842-LQ',
                    'APPROVED',
                    const Color(0xFF10B981),
                    reply: 'Thank you for the feedback, Swift Air. We are currently patching the API latency issue for the Southeast Asia route.',
                  ),
                  _buildReviewItem(
                    'Northern Maritime',
                    '3 days ago',
                    'Difficulty getting in touch with the local agent at the port. The platform showed the ship docked but no one was answering the logistics hotline.',
                    2,
                    'NM',
                    const Color(0xFF1E1C16),
                    '#TT-7710-BB',
                    'PENDING',
                    const Color(0xFFF59E0B),
                  ),

                  const SizedBox(height: 24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Showing 1 to 3 of 12 pending reviews', style: TextStyle(color: Colors.grey[600], fontSize: 12)),
                      Row(
                        children: [
                          _buildPaginationButton('<'),
                          const SizedBox(width: 8),
                          _buildPaginationButton('1', isActive: true),
                          const SizedBox(width: 8),
                          _buildPaginationButton('2'),
                          const SizedBox(width: 8),
                          _buildPaginationButton('3'),
                          const SizedBox(width: 8),
                          _buildPaginationButton('>'),
                        ],
                      ),
                    ],
                  ),

                  const SizedBox(height: 40),
                  const Divider(color: Colors.white10),
                  const SizedBox(height: 20),

                  // Footer Stats
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('GLOBAL REACH', style: TextStyle(color: Colors.grey[500], fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 1.2)),
                            const SizedBox(height: 8),
                            Text('Reputation scores across 14 global shipping hubs.', style: TextStyle(color: Colors.grey[400], fontSize: 12)),
                            const SizedBox(height: 16),
                            Container(
                              height: 100,
                              decoration: BoxDecoration(
                                color: Colors.black,
                                borderRadius: BorderRadius.circular(8),
                                // image: DecorationImage(...) // Placeholder for map
                              ),
                              child: Center(child: Icon(Icons.public, color: Colors.grey[800], size: 40)),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 40),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('QUICK STATS', style: TextStyle(color: Colors.grey[500], fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 1.2)),
                            const SizedBox(height: 16),
                            _buildQuickStatRow('Singapore Hub', '4.9/5'),
                            const SizedBox(height: 8),
                            _buildQuickStatRow('Rotterdam Hub', '4.7/5'),
                            const SizedBox(height: 8),
                            _buildQuickStatRow('Dubai Hub', '4.8/5'),
                          ],
                        ),
                      ),
                      const SizedBox(width: 40),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('HELP CENTER', style: TextStyle(color: Colors.grey[500], fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 1.2)),
                            const SizedBox(height: 16),
                            Text('Need help responding to a difficult review? Check our Reputation Playbook.', style: TextStyle(color: Colors.grey[400], fontSize: 12)),
                            const SizedBox(height: 12),
                            const Text('View Guidelines →', style: TextStyle(color: Color(0xFF0EA5E9), fontWeight: FontWeight.bold, fontSize: 12)),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterItem(IconData icon, String label, {int? count, bool isActive = false}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: isActive ? const Color(0xFF0EA5E9) : Colors.transparent,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Icon(icon, color: isActive ? Colors.white : Colors.grey[500], size: 16),
          const SizedBox(width: 12),
          Expanded(child: Text(label, style: TextStyle(color: isActive ? Colors.white : Colors.grey[400], fontWeight: isActive ? FontWeight.bold : FontWeight.normal, fontSize: 13))),
          if (count != null)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.2), borderRadius: BorderRadius.circular(4)),
              child: Text('$count', style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
            ),
        ],
      ),
    );
  }

  Widget _buildStatCard(String title, String mainValue, String subValue, String footer, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF151A23),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(title, style: TextStyle(color: Colors.grey[500], fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 1.2)),
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(color: color.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(4)),
                child: Icon(icon, color: color, size: 14),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text(mainValue, style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
              if (subValue.isNotEmpty)
                Text(subValue, style: TextStyle(color: Colors.grey[500], fontSize: 14)),
            ],
          ),
          const SizedBox(height: 4),
          Row(
            children: [
              Icon(Icons.star, color: color, size: 10),
              const SizedBox(width: 4),
              Text(footer, style: TextStyle(color: color, fontSize: 10, fontWeight: FontWeight.bold)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildReviewItem(String name, String time, String content, int rating, String initials, Color avatarColor, String trackingId, String status, Color statusColor, {String? reply}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFF151A23),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    backgroundColor: avatarColor == const Color(0xFF1E1C16) ? const Color(0xFF1F2937) : avatarColor,
                    radius: 20,
                    child: Text(initials, style: TextStyle(color: avatarColor == const Color(0xFF1E3A8A) ? Colors.white : const Color(0xFF0EA5E9), fontWeight: FontWeight.bold)),
                  ),
                  const SizedBox(width: 16),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(name, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          Row(
                            children: List.generate(5, (index) => Icon(
                              Icons.star,
                              color: index < rating ? const Color(0xFF0EA5E9) : Colors.grey[800],
                              size: 12,
                            ),),
                          ),
                          const SizedBox(width: 8),
                          Text(time, style: TextStyle(color: Colors.grey[500], fontSize: 12)),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
              Row(
                children: [
                  Text(trackingId, style: const TextStyle(color: Color(0xFF0EA5E9), fontSize: 12, fontWeight: FontWeight.bold)),
                  const SizedBox(width: 12),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(color: statusColor.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(4)),
                    child: Text(status, style: TextStyle(color: statusColor, fontSize: 10, fontWeight: FontWeight.bold)),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 20),
          Text(content, style: TextStyle(color: Colors.grey[300], fontSize: 14, height: 1.5)),

          if (reply != null) ...[
            const SizedBox(height: 20),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFF0B0E14),
                borderRadius: BorderRadius.circular(8),
                border: Border(left: BorderSide(color: const Color(0xFF0EA5E9).withValues(alpha: 0.5), width: 2)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('YOUR REPLY', style: TextStyle(color: Color(0xFF0EA5E9), fontSize: 10, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Text('"$reply"', style: TextStyle(color: Colors.grey[400], fontSize: 13, fontStyle: FontStyle.italic)),
                ],
              ),
            ),
          ],

          const SizedBox(height: 20),
          Row(
            children: [
              if (status == 'PENDING') ...[
                ElevatedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.check_circle, size: 16),
                  label: const Text('Approve for Public Portal'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF0EA5E9),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  ),
                ),
                const SizedBox(width: 12),
              ],
              if (reply != null)
                OutlinedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.edit, size: 16),
                  label: const Text('Edit Response'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.grey[400],
                    side: BorderSide(color: Colors.white.withValues(alpha: 0.1)),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  ),
                )
              else
                OutlinedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.reply, size: 16),
                  label: const Text('Reply'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.grey[400],
                    side: BorderSide(color: Colors.white.withValues(alpha: 0.1)),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  ),
                ),

              if (status == 'PENDING') ...[
                const SizedBox(width: 12),
                OutlinedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.chat_bubble_outline, size: 16),
                  label: const Text('Contact Client'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: const Color(0xFF0EA5E9),
                    side: const BorderSide(color: Color(0xFF0EA5E9)),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  ),
                ),
              ],

              const Spacer(),
              TextButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.archive_outlined, size: 16),
                label: const Text('Archive'),
                style: TextButton.styleFrom(foregroundColor: Colors.grey[600]),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPaginationButton(String label, {bool isActive = false}) {
    return Container(
      width: 32,
      height: 32,
      decoration: BoxDecoration(
        color: isActive ? const Color(0xFF0EA5E9) : const Color(0xFF151A23),
        borderRadius: BorderRadius.circular(8),
        border: isActive ? null : Border.all(color: Colors.white.withValues(alpha: 0.1)),
      ),
      child: Center(
        child: Text(label, style: TextStyle(color: isActive ? Colors.white : Colors.grey[400], fontWeight: FontWeight.bold)),
      ),
    );
  }

  Widget _buildQuickStatRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: TextStyle(color: Colors.grey[400], fontSize: 13)),
        Text(value, style: const TextStyle(color: Color(0xFF0EA5E9), fontWeight: FontWeight.bold, fontSize: 13)),
      ],
    );
  }
}
