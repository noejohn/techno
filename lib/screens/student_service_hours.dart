import 'package:flutter/material.dart';
import '../widgets/student_sidebar.dart';

class StudentServiceHours extends StatelessWidget {
  const StudentServiceHours({super.key});

  static const Color _brand = Color(0xFF9C4DFF);
  static const Color _pageBg = Color(0xFFF6F8FA);
  static const Color _cardBorder = Color(0xFFD6D9E0);

  @override
  Widget build(BuildContext context) {
    final submissions = [
      const _SubmissionRow(date: '11/18/2023', hours: '3', description: 'Donation sorting', status: 'pending', color: Color(0xFF9CA3AF)),
      const _SubmissionRow(date: '11/5/2023', hours: '2', description: 'Campus cleanup drive', status: 'rejected', color: Color(0xFFEF4444)),
      const _SubmissionRow(date: '11/12/2023', hours: '2', description: 'Library volunteering', status: 'approved', color: _brand),
    ];

    return Scaffold(
      body: Row(
        children: [
          const StudentSidebar(active: 'hours'),
          Expanded(
            child: Container(
              color: _pageBg,
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 18.0, vertical: 14.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 6),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: const [
                            Icon(Icons.menu),
                            SizedBox(width: 8),
                            Text('Sanction', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                          ],
                        ),
                        const SizedBox.shrink(),
                      ],
                    ),
                    const SizedBox(height: 16),
                    const Text('My Service Hours', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 4),
                    Text(
                      'Track your progress and submit your completed service hours for validation.',
                      style: TextStyle(color: Colors.grey[600]),
                    ),
                    const SizedBox(height: 16),
                    _overallProgressCard(),
                    const SizedBox(height: 16),
                    LayoutBuilder(
                      builder: (context, constraints) {
                        final isWide = constraints.maxWidth >= 980;
                        return Wrap(
                          spacing: 16,
                          runSpacing: 16,
                          children: [
                            SizedBox(
                              width: isWide ? (constraints.maxWidth - 16) / 2 : constraints.maxWidth,
                              child: _logServiceHoursCard(),
                            ),
                            SizedBox(
                              width: isWide ? (constraints.maxWidth - 16) / 2 : constraints.maxWidth,
                              child: _submissionHistoryCard(submissions),
                            ),
                          ],
                        );
                      },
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

  Widget _overallProgressCard() {
    return Card(
      elevation: 0,
      color: const Color(0xFFF0F1F3),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: Padding(
        padding: const EdgeInsets.all(18.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Overall Progress', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                _ProgressStat(label: 'Required', value: '15 hrs', highlight: false),
                _ProgressStat(label: 'Completed', value: '2 hrs', highlight: true),
                _ProgressStat(label: 'Remaining', value: '13 hrs', highlight: false),
              ],
            ),
            const SizedBox(height: 12),
            ClipRRect(
              borderRadius: BorderRadius.circular(6),
              child: const LinearProgressIndicator(
                value: 2 / 15,
                minHeight: 8,
                backgroundColor: Color(0xFFE3E6EB),
                valueColor: AlwaysStoppedAnimation<Color>(_brand),
              ),
            ),
            const SizedBox(height: 8),
            Align(
              alignment: Alignment.centerRight,
              child: Text(
                'You have completed 13% of your required hours.',
                style: TextStyle(color: Colors.grey[600], fontSize: 12),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _logServiceHoursCard() {
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
        side: BorderSide(color: _cardBorder),
      ),
      child: Padding(
        padding: const EdgeInsets.all(18.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Log Service Hours', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
            const SizedBox(height: 4),
            Text('Submit your completed hours for validation.', style: TextStyle(color: Colors.grey[600], fontSize: 12)),
            const SizedBox(height: 16),
            const Text('Sanction', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
            const SizedBox(height: 6),
            DropdownButtonFormField<String>(
              value: null,
              decoration: _fieldDecoration(),
              hint: const Text('Select a sanction to log hours for'),
              items: const [
                DropdownMenuItem(value: 'vandalism', child: Text('Vandalism')),
                DropdownMenuItem(value: 'disrespect', child: Text('Disrespect to faculty')),
              ],
              onChanged: (_) {},
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Date', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
                      const SizedBox(height: 6),
                      TextFormField(
                        decoration: _fieldDecoration(hintText: 'mm/dd/yyyy', suffixIcon: Icons.calendar_today_outlined),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Hours', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
                      const SizedBox(height: 6),
                      TextFormField(
                        decoration: _fieldDecoration(hintText: 'e.g., 2'),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            const Text('Description', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
            const SizedBox(height: 6),
            TextFormField(
              maxLines: 3,
              decoration: _fieldDecoration(hintText: 'Describe the work you performed...'),
            ),
            const SizedBox(height: 14),
            const Text('Proof of Completion', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
            const SizedBox(height: 6),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
              decoration: BoxDecoration(
                border: Border.all(color: _cardBorder),
                borderRadius: BorderRadius.circular(8),
                color: Colors.white,
              ),
              child: Row(
                children: [
                  OutlinedButton(
                    onPressed: () {},
                    style: OutlinedButton.styleFrom(
                      foregroundColor: _brand,
                      side: const BorderSide(color: _brand),
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                    ),
                    child: const Text('Choose File'),
                  ),
                  const SizedBox(width: 12),
                  Text('No file chosen', style: TextStyle(color: Colors.grey[600], fontSize: 12)),
                ],
              ),
            ),
            const SizedBox(height: 6),
            Text('Upload a photo or a scanned document as proof.', style: TextStyle(color: Colors.grey[600], fontSize: 11)),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.cloud_upload_outlined, size: 18),
                label: const Text('Submit for Validation'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: _brand,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _submissionHistoryCard(List<_SubmissionRow> submissions) {
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
        side: BorderSide(color: _cardBorder),
      ),
      child: Padding(
        padding: const EdgeInsets.all(18.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Submission History', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
            const SizedBox(height: 4),
            Text('A log of all your submissions.', style: TextStyle(color: Colors.grey[600], fontSize: 12)),
            const SizedBox(height: 12),
            Container(
              decoration: BoxDecoration(
                border: Border.all(color: _cardBorder),
                borderRadius: BorderRadius.circular(8),
                color: Colors.white,
              ),
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                    child: Row(
                      children: const [
                        Expanded(flex: 3, child: Text('Date', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600))),
                        Expanded(flex: 2, child: Text('Hours', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600))),
                        Expanded(flex: 5, child: Text('Description', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600))),
                        Expanded(flex: 3, child: Align(alignment: Alignment.centerRight, child: Text('Status', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600)))),
                      ],
                    ),
                  ),
                  const Divider(height: 1),
                  for (final row in submissions) _SubmissionRowWidget(data: row),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  static InputDecoration _fieldDecoration({String? hintText, IconData? suffixIcon}) {
    return InputDecoration(
      hintText: hintText,
      suffixIcon: suffixIcon == null ? null : Icon(suffixIcon, size: 16, color: Colors.grey[600]),
      filled: true,
      fillColor: Colors.white,
      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide(color: _cardBorder),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: _brand),
      ),
    );
  }
}

class _ProgressStat extends StatelessWidget {
  final String label;
  final String value;
  final bool highlight;

  const _ProgressStat({required this.label, required this.value, required this.highlight});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: TextStyle(color: Colors.grey[600], fontSize: 12)),
        const SizedBox(height: 2),
        Text(
          value,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: highlight ? StudentServiceHours._brand : Colors.black,
          ),
        ),
      ],
    );
  }
}

class _SubmissionRow {
  final String date;
  final String hours;
  final String description;
  final String status;
  final Color color;

  const _SubmissionRow({
    required this.date,
    required this.hours,
    required this.description,
    required this.status,
    required this.color,
  });
}

class _SubmissionRowWidget extends StatelessWidget {
  final _SubmissionRow data;
  const _SubmissionRowWidget({required this.data});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: Colors.grey.shade200)),
      ),
      child: Row(
        children: [
          Expanded(flex: 3, child: Text(data.date, style: const TextStyle(fontSize: 12))),
          Expanded(flex: 2, child: Text(data.hours, style: const TextStyle(fontSize: 12))),
          Expanded(flex: 5, child: Text(data.description, style: const TextStyle(fontSize: 12))),
          Expanded(
            flex: 3,
            child: Align(
              alignment: Alignment.centerRight,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: data.color,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  data.status,
                  style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w600),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
