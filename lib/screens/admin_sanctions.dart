import 'package:flutter/material.dart';
import '../widgets/admin_sidebar.dart';

class AdminSanctions extends StatefulWidget {
  const AdminSanctions({super.key});

  @override
  State<AdminSanctions> createState() => _AdminSanctionsState();
}

class _AdminSanctionsState extends State<AdminSanctions> {
  bool _existing = true;
  String? _selectedStudent;
  // New-student fields
  final TextEditingController _studentIdController = TextEditingController();
  final TextEditingController _fullNameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  String? _selectedDepartment;
  final TextEditingController _violationController = TextEditingController();
  final TextEditingController _hoursController = TextEditingController();
  DateTime? _issuedDate;
  DateTime? _dueDate;

  @override
  void dispose() {
    _studentIdController.dispose();
    _fullNameController.dispose();
    _emailController.dispose();
    _violationController.dispose();
    _hoursController.dispose();
    super.dispose();
  }

  Future<void> _pickDate(BuildContext context, bool isIssued) async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: now,
      firstDate: DateTime(now.year - 5),
      lastDate: DateTime(now.year + 5),
    );
    if (picked == null) return;
    setState(() {
      if (isIssued) {
        _issuedDate = picked;
      } else {
        _dueDate = picked;
      }
    });
  }

  void _addSanction() {
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Sanction added (placeholder)')));
  }

  void _createStudentAndAddSanction() {
    // Placeholder: in a real app you'd validate and send to backend
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text('Created ${_studentIdController.text} — assigned sanction (placeholder)'),
    ));
    // Optionally clear fields
    _studentIdController.clear();
    _fullNameController.clear();
    _emailController.clear();
    setState(() {
      _selectedDepartment = null;
      _existing = true; // switch back to existing view after creation
    });
  }

  @override
  Widget build(BuildContext context) {
    final students = ['S001 - John Doe', 'S002 - Jane Smith', 'S003 - Peter Jones'];

    InputDecoration _field(String hint) => InputDecoration(
          hintText: hint,
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: BorderSide.none),
          contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
        );

    // Build two alternate forms and pick one based on `_existing`.
    final existingCard = Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      child: Padding(
        padding: const EdgeInsets.all(22.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Assign Sanction to Existing Student', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 6),
            const Text('Select a student and assign a new sanction.'),
            const SizedBox(height: 18),
            // Student dropdown
            const Text('Student', style: TextStyle(fontWeight: FontWeight.w600)),
            const SizedBox(height: 8),
            DropdownButtonFormField<String>(
              decoration: _field('Select a student'),
              items: students.map((s) => DropdownMenuItem(value: s, child: Text(s))).toList(),
              value: _selectedStudent,
              onChanged: (v) => setState(() => _selectedStudent = v),
            ),
            const SizedBox(height: 18),
            // Dates
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Date Issued', style: TextStyle(fontWeight: FontWeight.w600)),
                      const SizedBox(height: 8),
                      InkWell(
                        onTap: () => _pickDate(context, true),
                        child: Container(
                          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(8)),
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
                          child: Row(
                            children: [
                              Text(_issuedDate == null ? 'mm/dd/yyyy' : '${_issuedDate!.month}/${_issuedDate!.day}/${_issuedDate!.year}'),
                              const Spacer(),
                              const Icon(Icons.calendar_month, size: 18),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Due Date', style: TextStyle(fontWeight: FontWeight.w600)),
                      const SizedBox(height: 8),
                      InkWell(
                        onTap: () => _pickDate(context, false),
                        child: Container(
                          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(8)),
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
                          child: Row(
                            children: [
                              Text(_dueDate == null ? 'mm/dd/yyyy' : '${_dueDate!.month}/${_dueDate!.day}/${_dueDate!.year}'),
                              const Spacer(),
                              const Icon(Icons.calendar_month, size: 18),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 18),
            const Text('Violation', style: TextStyle(fontWeight: FontWeight.w600)),
            const SizedBox(height: 8),
            TextField(
              controller: _violationController,
              maxLines: 5,
              decoration: _field('e.g. Vandalism, disrespect to faculty, etc.'),
            ),
            const SizedBox(height: 18),
            const Text('Required Community Service Hours', style: TextStyle(fontWeight: FontWeight.w600)),
            const SizedBox(height: 8),
            TextField(
              controller: _hoursController,
              keyboardType: TextInputType.number,
              decoration: _field('e.g. 10'),
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                ElevatedButton(
                  onPressed: _addSanction,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF9C4DFF),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  ),
                  child: const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 18.0, vertical: 12.0),
                    child: Text('Add Sanction', style: TextStyle(color: Colors.white)),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );

    final departments = ['Science', 'Mathematics', 'Humanities', 'Arts', 'Sports'];

    final newStudentCard = Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      child: Padding(
        padding: const EdgeInsets.all(22.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Create New Student & Assign Sanction', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 6),
            const Text("Enter the new student's details, generate their welcome email, and assign their first sanction."),
            const SizedBox(height: 18),
            // Student details row
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _studentIdController,
                    decoration: _field('e.g. S005'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: TextField(
                    controller: _fullNameController,
                    decoration: _field('e.g. Alex Ray'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: TextField(
                    controller: _emailController,
                    decoration: _field('e.g. alex.ray@school.edu'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            const Text('Department', style: TextStyle(fontWeight: FontWeight.w600)),
            const SizedBox(height: 8),
            DropdownButtonFormField<String>(
              decoration: _field('Select a department'),
              items: departments.map((d) => DropdownMenuItem(value: d, child: Text(d))).toList(),
              value: _selectedDepartment,
              onChanged: (v) => setState(() => _selectedDepartment = v),
            ),
            const SizedBox(height: 20),
            const Text('Sanction Details', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: InkWell(
                    onTap: () => _pickDate(context, true),
                    child: Container(
                      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(8)),
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
                      child: Row(
                        children: [
                          Text(_issuedDate == null ? 'mm/dd/yyyy' : '${_issuedDate!.month}/${_issuedDate!.day}/${_issuedDate!.year}'),
                          const Spacer(),
                          const Icon(Icons.calendar_month, size: 18),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: InkWell(
                    onTap: () => _pickDate(context, false),
                    child: Container(
                      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(8)),
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
                      child: Row(
                        children: [
                          Text(_dueDate == null ? 'mm/dd/yyyy' : '${_dueDate!.month}/${_dueDate!.day}/${_dueDate!.year}'),
                          const Spacer(),
                          const Icon(Icons.calendar_month, size: 18),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: TextField(
                    controller: _hoursController,
                    keyboardType: TextInputType.number,
                    decoration: _field('e.g. 10'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 18),
            const Text('Violation', style: TextStyle(fontWeight: FontWeight.w600)),
            const SizedBox(height: 8),
            TextField(
              controller: _violationController,
              maxLines: 5,
              decoration: _field('e.g. Vandalism, disrespect to faculty, etc.'),
            ),
            const SizedBox(height: 18),
            Row(
              children: [
                ElevatedButton(
                  onPressed: _createStudentAndAddSanction,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF9C4DFF),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  ),
                  child: const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 18.0, vertical: 12.0),
                    child: Text('Create Student, Generate Email & Add Sanction', style: TextStyle(color: Colors.white)),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );

    return Scaffold(
      body: Row(
        children: [
          const AdminSidebar(active: 'sanctions'),
          Expanded(
            child: Container(
              color: const Color(0xFFF6F8FA),
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(18.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Tabs
                    Row(
                      children: [
                        Expanded(
                          child: GestureDetector(
                            onTap: () => setState(() => _existing = true),
                            child: Container(
                              padding: const EdgeInsets.symmetric(vertical: 12),
                              decoration: BoxDecoration(
                                color: _existing ? Colors.white : Colors.grey[200],
                                borderRadius: BorderRadius.circular(6),
                                border: Border.all(color: Colors.grey.shade200),
                              ),
                              alignment: Alignment.center,
                              child: const Text('Existing Student', style: TextStyle(fontWeight: FontWeight.w600)),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: GestureDetector(
                            onTap: () => setState(() => _existing = false),
                            child: Container(
                              padding: const EdgeInsets.symmetric(vertical: 12),
                              decoration: BoxDecoration(
                                color: !_existing ? Colors.white : Colors.grey[200],
                                borderRadius: BorderRadius.circular(6),
                                border: Border.all(color: Colors.grey.shade200),
                              ),
                              alignment: Alignment.center,
                              child: const Text('New Student', style: TextStyle(fontWeight: FontWeight.w600)),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 18),
                    // Show either existing or new student card
                    _existing ? existingCard : newStudentCard,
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
