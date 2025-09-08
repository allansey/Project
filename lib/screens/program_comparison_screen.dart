import 'package:flutter/material.dart';
import '../models/knust_program.dart';
import '../models/program.dart';

class ProgramComparisonScreen extends StatelessWidget {
  final List<Department> programs;

  const ProgramComparisonScreen({super.key, required this.programs});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Compare Programs')),
      body: ListView(
        children: [
          _buildComparisonTable(),
          const SizedBox(height: 20),
          _buildKeyDifferences(),
        ],
      ),
    );
  }

  Widget _buildComparisonTable() {
    return DataTable(
      columns: [
        const DataColumn(label: Text('Feature')),
        ...programs.map((p) => DataColumn(label: Text(p.name))),
      ],
      rows: [
        _buildRow('College', programs.map((p) => p.college).toList()),
        _buildRow('Faculty', programs.map((p) => p.faculty).toList()),
        _buildRow(
          'Duration',
          programs.map((p) => '${p.years ?? 4} years').toList(),
        ),
        _buildRow(
          'Cut-off',
          programs.map((p) => p.cutOff?.toString() ?? 'N/A').toList(),
        ),
        _buildRow(
          'Sample Courses',
          programs.map((p) => p.sampleCourses.take(3).join(', ')).toList(),
        ),
      ],
    );
  }

  DataRow _buildRow(String label, List<String> values) {
    return DataRow(
      cells: [DataCell(Text(label)), ...values.map((v) => DataCell(Text(v)))],
    );
  }

  Widget _buildKeyDifferences() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Key Differences',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          ..._findDifferences().map((diff) => Text('• $diff')),
        ],
      ),
    );
  }

  List<String> _findDifferences() {
    final differences = <String>[];

    // Compare durations
    final durations = programs.map((p) => p.years).toSet();
    if (durations.length > 1) {
      differences.add('Duration varies: ${durations.join(', ')} years');
    }

    // Compare cut-offs
    final cutOffs = programs.map((p) => p.cutOff).toSet();
    if (cutOffs.length > 1) {
      differences.add('Cut-off scores differ significantly');
    }

    // Compare faculties
    final faculties = programs.map((p) => p.faculty).toSet();
    if (faculties.length > 1) {
      differences.add('Different faculties: ${faculties.join(', ')}');
    }

    return differences;
  }
}
