import 'package:flutter/material.dart';
import '../widgets/student_sidebar.dart';

class StudentPanel extends StatelessWidget {
  const StudentPanel({super.key});

  Widget _statCard(String title, String value, String subtitle, IconData icon, Color iconColor) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(title, style: TextStyle(color: Colors.grey[700])),
                Icon(icon, color: iconColor, size: 18),
              ],
            ),
            const SizedBox(height: 8),
            Text(value, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 6),
            Text(subtitle, style: TextStyle(color: Colors.grey[500], fontSize: 12)),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final monthlyHours = [
      {'label': 'Aug', 'value': 0},
      {'label': 'Sep', 'value': 2},
      {'label': 'Oct', 'value': 5},
      {'label': 'Nov', 'value': 4},
    ];
    final activities = [
      {
        'title': 'Submitted 3 hours for "Donation sorting".',
        'time': '1 day ago',
        'icon': Icons.timer_outlined,
        'color': const Color(0xFF9C27B0),
      },
      {
        'title': '2 hours for "Library volunteering" were approved.',
        'time': '3 days ago',
        'icon': Icons.check_circle_outline,
        'color': const Color(0xFFEC4899),
      },
      {
        'title': 'New sanction assigned: "Vandalism".',
        'time': '1 week ago',
        'icon': Icons.gavel,
        'color': const Color(0xFFE53935),
      },
    ];

    return Scaffold(
      body: Row(
        children: [
          const StudentSidebar(active: 'dashboard'),
          Expanded(
            child: Container(
              color: const Color(0xFFF6F8FA),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 18.0, vertical: 14.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 6),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            const Icon(Icons.menu),
                            const SizedBox(width: 8),
                            const Text('Sanction', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                          ],
                        ),
                        Container(),
                      ],
                    ),
                    const SizedBox(height: 16),
                    const Text('Welcome back, John!', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 6),
                    Text("Here's a summary of your sanction status and service hours.", style: TextStyle(color: Colors.grey[600])),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: _statCard('Active Sanctions', '1', 'Currently active', Icons.gavel, const Color(0xFFE53935)),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _statCard('Required Hours', '10', 'Total for all sanctions', Icons.hourglass_bottom, const Color(0xFF7C3AED)),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _statCard('Completed Hours', '4', 'Keep up the good work!', Icons.check_circle_outline, const Color(0xFFEC4899)),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _statCard('Remaining Hours', '6', 'Almost there!', Icons.access_time, const Color(0xFF8B5CF6)),
                        ),
                      ],
                    ),
                    const SizedBox(height: 18),
                    Row(
                      children: [
                        Expanded(
                          child: Card(
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                            child: Padding(
                              padding: const EdgeInsets.all(16.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text('Monthly Hours Progress', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
                                  const SizedBox(height: 6),
                                  Text('A summary of your submitted service hours by month.', style: TextStyle(color: Colors.grey[600])),
                                  const SizedBox(height: 12),
                                  SizedBox(
                                    height: 180,
                                    child: _MiniBarChart(data: monthlyHours, barColor: const Color(0xFFEC4899)),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Card(
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                            child: Padding(
                              padding: const EdgeInsets.all(16.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text('Recent Activity', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
                                  const SizedBox(height: 6),
                                  Text('A log of your recent submissions and sanction updates.', style: TextStyle(color: Colors.grey[600])),
                                  const SizedBox(height: 12),
                                  for (final a in activities)
                                    Padding(
                                      padding: const EdgeInsets.only(bottom: 14.0),
                                      child: Row(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Container(
                                            width: 30,
                                            height: 30,
                                            decoration: BoxDecoration(
                                              color: (a['color'] as Color).withOpacity(0.15),
                                              shape: BoxShape.circle,
                                            ),
                                            child: Icon(a['icon'] as IconData, color: a['color'] as Color, size: 16),
                                          ),
                                          const SizedBox(width: 10),
                                          Expanded(
                                            child: Column(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                Text(a['title'] as String, style: const TextStyle(fontWeight: FontWeight.w600)),
                                                const SizedBox(height: 2),
                                                Text(a['time'] as String, style: TextStyle(color: Colors.grey[600], fontSize: 12)),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _MiniBarChart extends StatelessWidget {
  const _MiniBarChart({required this.data, required this.barColor});

  final List<Map<String, dynamic>> data;
  final Color barColor;

  @override
  Widget build(BuildContext context) {
    final maxValue = data.map((e) => e['value'] as int).fold<int>(0, (a, b) => a > b ? a : b);

    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        for (final item in data)
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Expanded(
                  child: Align(
                    alignment: Alignment.bottomCenter,
                    child: FractionallySizedBox(
                      heightFactor: maxValue == 0 ? 0 : (item['value'] as int) / maxValue,
                      widthFactor: 0.6,
                      child: Container(
                        decoration: BoxDecoration(
                          color: barColor,
                          borderRadius: BorderRadius.circular(6),
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  item['label'] as String,
                  style: TextStyle(color: Colors.grey[600], fontSize: 11),
                ),
              ],
            ),
          ),
      ],
    );
  }
}
