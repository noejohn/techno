import 'package:flutter/material.dart';
import '../widgets/admin_sidebar.dart';

class AdminReports extends StatefulWidget {
  const AdminReports({super.key});

  @override
  State<AdminReports> createState() => _AdminReportsState();
}

class _AdminReportsState extends State<AdminReports> {
  String _selectedDepartment = 'All Departments';

  @override
  Widget build(BuildContext context) {
    final departments = [
      'All Departments',
      'College of Arts and Sciences',
      'College of Business and Accountancy',
      'College of Engineering and Information Technology',
      'College of Education',
      'College of Law',
    ];

    final sanctionsByDepartment = {
      'All Departments': [
        {'label': 'Jan', 'value': 5},
        {'label': 'Feb', 'value': 8},
        {'label': 'Mar', 'value': 12},
        {'label': 'Apr', 'value': 7},
        {'label': 'May', 'value': 9},
        {'label': 'Jun', 'value': 3},
      ],
      'College of Arts and Sciences': [
        {'label': 'Jan', 'value': 2},
        {'label': 'Feb', 'value': 4},
        {'label': 'Mar', 'value': 6},
        {'label': 'Apr', 'value': 4},
        {'label': 'May', 'value': 5},
        {'label': 'Jun', 'value': 2},
      ],
      'College of Business and Accountancy': [
        {'label': 'Jan', 'value': 3},
        {'label': 'Feb', 'value': 6},
        {'label': 'Mar', 'value': 9},
        {'label': 'Apr', 'value': 5},
        {'label': 'May', 'value': 7},
        {'label': 'Jun', 'value': 3},
      ],
      'College of Engineering and Information Technology': [
        {'label': 'Jan', 'value': 4},
        {'label': 'Feb', 'value': 7},
        {'label': 'Mar', 'value': 11},
        {'label': 'Apr', 'value': 6},
        {'label': 'May', 'value': 8},
        {'label': 'Jun', 'value': 4},
      ],
      'College of Education': [
        {'label': 'Jan', 'value': 1},
        {'label': 'Feb', 'value': 3},
        {'label': 'Mar', 'value': 5},
        {'label': 'Apr', 'value': 3},
        {'label': 'May', 'value': 4},
        {'label': 'Jun', 'value': 1},
      ],
      'College of Law': [
        {'label': 'Jan', 'value': 2},
        {'label': 'Feb', 'value': 4},
        {'label': 'Mar', 'value': 7},
        {'label': 'Apr', 'value': 4},
        {'label': 'May', 'value': 6},
        {'label': 'Jun', 'value': 2},
      ],
    };

    final topStudentsByDepartment = {
      'All Departments': [
        {'label': 'John D.', 'value': 42},
        {'label': 'Jane S.', 'value': 36},
        {'label': 'Peter J.', 'value': 29},
        {'label': 'Mary M.', 'value': 24},
        {'label': 'Alex R.', 'value': 19},
      ],
      'College of Arts and Sciences': [
        {'label': 'Nina P.', 'value': 18},
        {'label': 'John D.', 'value': 16},
        {'label': 'Trish L.', 'value': 14},
        {'label': 'Omar K.', 'value': 12},
        {'label': 'Luna C.', 'value': 11},
      ],
      'College of Business and Accountancy': [
        {'label': 'Jane S.', 'value': 21},
        {'label': 'Alex R.', 'value': 19},
        {'label': 'Paul V.', 'value': 17},
        {'label': 'Iris W.', 'value': 14},
        {'label': 'Kris T.', 'value': 13},
      ],
      'College of Engineering and Information Technology': [
        {'label': 'Peter J.', 'value': 24},
        {'label': 'Mary M.', 'value': 20},
        {'label': 'Eli Z.', 'value': 18},
        {'label': 'Rae U.', 'value': 16},
        {'label': 'Ben Q.', 'value': 15},
      ],
      'College of Education': [
        {'label': 'Tina B.', 'value': 15},
        {'label': 'Noel H.', 'value': 13},
        {'label': 'Gwen F.', 'value': 12},
        {'label': 'Mark J.', 'value': 10},
        {'label': 'Seth Y.', 'value': 9},
      ],
      'College of Law': [
        {'label': 'Rico D.', 'value': 17},
        {'label': 'Nora P.', 'value': 15},
        {'label': 'Sam I.', 'value': 13},
        {'label': 'Kara V.', 'value': 11},
        {'label': 'Dee O.', 'value': 10},
      ],
    };

    final monthlySanctions = sanctionsByDepartment[_selectedDepartment] ?? sanctionsByDepartment['All Departments']!;
    final topStudents = topStudentsByDepartment[_selectedDepartment] ?? topStudentsByDepartment['All Departments']!;

    Widget _chartCard(String title, Widget child) => Card(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          child: Padding(
            padding: const EdgeInsets.all(18.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
                const SizedBox(height: 12),
                Container(
                  height: 260,
                  decoration: BoxDecoration(borderRadius: BorderRadius.circular(8), color: Colors.white),
                  child: child,
                ),
              ],
            ),
          ),
        );

    return Scaffold(
      body: Row(
        children: [
          const AdminSidebar(active: 'reports'),
          Expanded(
            child: Container(
              color: const Color(0xFFF6F8FA),
              padding: const EdgeInsets.all(18.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      const Expanded(
                        child: Text('Reports & Analytics', style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
                      ),
                      SizedBox(
                        width: 280,
                        child: DropdownButtonFormField<String>(
                          value: _selectedDepartment,
                          items: [
                            for (final dept in departments) DropdownMenuItem(value: dept, child: Text(dept)),
                          ],
                          onChanged: (value) {
                            if (value == null) return;
                            setState(() => _selectedDepartment = value);
                          },
                          decoration: InputDecoration(
                            contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                            border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: _chartCard(
                          'Sanctions by Month',
                          _BarChart(
                            data: monthlySanctions,
                            barColor: const Color(0xFF8D4CF6),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _chartCard(
                          'Top Students by Service Hours',
                          _HorizontalBarChart(
                            data: topStudents,
                            barColor: const Color(0xFFEF5DA8),
                          ),
                        ),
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
                            padding: const EdgeInsets.all(18.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text('Student Sanction Records', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
                                const SizedBox(height: 8),
                                const Text('Generate a detailed report of all sanctions for a specific student or all students.'),
                                const SizedBox(height: 12),
                                Row(children: [
                                  ElevatedButton.icon(
                                    onPressed: () {},
                                    icon: const Icon(Icons.print),
                                    label: const Text('Print Report'),
                                  ),
                                  const SizedBox(width: 12),
                                  OutlinedButton.icon(onPressed: () {}, icon: const Icon(Icons.download), label: const Text('Download as PDF')),
                                ]),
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
                            padding: const EdgeInsets.all(18.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text('Community Service Hour Summary', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
                                const SizedBox(height: 8),
                                const Text('Get a summary of completed and remaining community service hours for all students.'),
                                const SizedBox(height: 12),
                                Row(children: [
                                  ElevatedButton.icon(
                                    onPressed: () {},
                                    icon: const Icon(Icons.print),
                                    label: const Text('Print Summary'),
                                  ),
                                  const SizedBox(width: 12),
                                  OutlinedButton.icon(onPressed: () {}, icon: const Icon(Icons.download), label: const Text('Download as CSV')),
                                ]),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 18),
                  Card(
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                    child: Padding(
                      padding: const EdgeInsets.all(18.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('Email Department Report', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
                          const SizedBox(height: 6),
                          const Text("Generate a summary email of the selected department's report to send to the dean."),
                          const SizedBox(height: 12),
                          ElevatedButton.icon(
                            onPressed: _selectedDepartment == 'All Departments' ? null : () {},
                            icon: const Icon(Icons.email),
                            label: const Text('Generate Email for Dean'),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            _selectedDepartment == 'All Departments'
                                ? 'Please select a specific department to generate a report.'
                                : 'Ready to generate report for $_selectedDepartment.',
                            style: TextStyle(color: Colors.grey[700]),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _BarChart extends StatelessWidget {
  const _BarChart({required this.data, required this.barColor});

  final List<Map<String, dynamic>> data;
  final Color barColor;

  @override
  Widget build(BuildContext context) {
    final maxValue = data.map((e) => e['value'] as int).fold<int>(0, (a, b) => a > b ? a : b);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          for (var i = 0; i < data.length; i++)
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Text(
                    '${data[i]['value']}',
                    style: const TextStyle(color: Colors.black54, fontSize: 11),
                  ),
                  const SizedBox(height: 6),
                  Expanded(
                    child: Align(
                      alignment: Alignment.bottomCenter,
                      child: FractionallySizedBox(
                        heightFactor: maxValue == 0 ? 0 : (data[i]['value'] as int) / maxValue,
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
                    data[i]['label'] as String,
                    style: const TextStyle(color: Colors.black54, fontSize: 11),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class _HorizontalBarChart extends StatelessWidget {
  const _HorizontalBarChart({required this.data, required this.barColor});

  final List<Map<String, dynamic>> data;
  final Color barColor;

  @override
  Widget build(BuildContext context) {
    final maxValue = data.map((e) => e['value'] as int).fold<int>(0, (a, b) => a > b ? a : b);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      child: Column(
        children: [
          for (var i = 0; i < data.length; i++)
            Expanded(
              child: Row(
                children: [
                  SizedBox(
                    width: 70,
                    child: Text(
                      data[i]['label'] as String,
                      style: const TextStyle(color: Colors.black54, fontSize: 11),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Stack(
                      children: [
                        Container(
                          height: 28,
                          decoration: BoxDecoration(
                            color: const Color(0xFFF2F3F7),
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        FractionallySizedBox(
                          widthFactor: maxValue == 0 ? 0 : (data[i]['value'] as int) / maxValue,
                          child: Container(
                            height: 28,
                            decoration: BoxDecoration(
                              color: barColor,
                              borderRadius: BorderRadius.circular(14),
                            ),
                          ),
                        ),
                        Positioned(
                          right: 8,
                          top: 6,
                          child: Text(
                            '${data[i]['value']} hrs',
                            style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w600),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
