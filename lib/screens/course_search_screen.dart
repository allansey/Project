import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:university_course_finder/models/program.dart';
import '../models/knust_program.dart';
import '../providers/favourites_provider.dart';

class CourseSearchScreen extends StatefulWidget {
  const CourseSearchScreen({super.key});

  @override
  State<CourseSearchScreen> createState() => _CourseSearchScreenState();
}

class _CourseSearchScreenState extends State<CourseSearchScreen> {
  final TextEditingController _programController = TextEditingController();
  final TextEditingController _collegeController = TextEditingController();
  final TextEditingController _facultyController = TextEditingController();
  double _tuitionValue = 50000;
  List<Department> _filteredDepartments = [];
  double _maxTuition = 100000;

  // Modern color palette
  final Color _primaryColor = const Color(0xFF4361EE);
  final Color _secondaryColor = const Color(0xFF3F37C9);
  final Color _accentColor = const Color(0xFF4CC9F0);
  final Color _cardColor = const Color(0xFFF8F9FA);
  final Color _textColor = const Color(0xFF212529);

  @override
  void initState() {
    super.initState();
    _calculateMaxTuition();
    _filterPrograms();
  }

  void _calculateMaxTuition() {
    double max = 0;
    for (final college in knustPrograms) {
      for (final faculty in college.faculties) {
        for (final department in faculty.departments) {
          if (department.tuition > max) {
            max = department.tuition;
          }
        }
      }
    }
    setState(() {
      _maxTuition = max;
      _tuitionValue = max;
    });
  }

  void _filterPrograms() {
    final List<Department> allDepartments = [];
    for (final college in knustPrograms) {
      for (final faculty in college.faculties) {
        for (final department in faculty.departments) {
          allDepartments.add(department);
        }
      }
    }

    setState(() {
      _filteredDepartments = allDepartments.where((dept) {
        final programMatch =
            _programController.text.isEmpty ||
            dept.name.toLowerCase().contains(
              _programController.text.toLowerCase(),
            );
        final collegeMatch =
            _collegeController.text.isEmpty ||
            dept.college.toLowerCase().contains(
              _collegeController.text.toLowerCase(),
            );
        final facultyMatch =
            _facultyController.text.isEmpty ||
            dept.faculty.toLowerCase().contains(
              _facultyController.text.toLowerCase(),
            );
        final tuitionMatch = dept.tuition <= _tuitionValue;

        return programMatch && collegeMatch && facultyMatch && tuitionMatch;
      }).toList();
    });
  }

  void _clearFilters() {
    _programController.clear();
    _collegeController.clear();
    _facultyController.clear();
    setState(() {
      _tuitionValue = _maxTuition;
    });
    _filterPrograms();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Filters Section (Left Side)
              Container(
                width: 280,
                padding: const EdgeInsets.all(16.0),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Search Filters",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Program Name Filter
                    _buildFilterField(
                      controller: _programController,
                      label: "Program Name",
                      hint: "e.g. Computer Engineering",
                      icon: Icons.school,
                    ),
                    const SizedBox(height: 16),

                    // College Filter
                    _buildFilterField(
                      controller: _collegeController,
                      label: "College",
                      hint: "e.g. College of Engineering",
                      icon: Icons.account_balance,
                    ),
                    const SizedBox(height: 16),

                    // Faculty Filter
                    _buildFilterField(
                      controller: _facultyController,
                      label: "Faculty",
                      hint: "e.g. Faculty of Civil and Geo-Engineering",
                      icon: Icons.groups,
                    ),
                    const SizedBox(height: 16),

                    // Tuition Range Filter
                    const Text(
                      "Tuition Range",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Text(
                          "GH₵0",
                          style: TextStyle(color: _textColor.withOpacity(0.7)),
                        ),
                        Expanded(
                          child: Slider(
                            value: _tuitionValue,
                            min: 0,
                            max: _maxTuition,
                            divisions: 20,
                            label: "GH₵${_tuitionValue.round()}",
                            onChanged: (value) {
                              setState(() {
                                _tuitionValue = value;
                              });
                              _filterPrograms();
                            },
                            activeColor: _primaryColor,
                            inactiveColor: _primaryColor.withOpacity(0.3),
                          ),
                        ),
                        Text(
                          "GH₵${_maxTuition.round()}",
                          style: TextStyle(color: _textColor.withOpacity(0.7)),
                        ),
                      ],
                    ),
                    Text(
                      "Current max: GH₵${_tuitionValue.round()}",
                      style: TextStyle(
                        fontSize: 14,
                        color: _primaryColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Action Buttons
                    Row(
                      children: [
                        Expanded(
                          child: ElevatedButton(
                            onPressed: _filterPrograms,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: _primaryColor,
                              padding: const EdgeInsets.symmetric(vertical: 14),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                            child: const Text(
                              "Search",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: OutlinedButton(
                            onPressed: _clearFilters,
                            style: OutlinedButton.styleFrom(
                              padding: const EdgeInsets.symmetric(vertical: 14),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                            child: const Text("Clear"),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 24),

              // Results Section (Right Side)
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Found ${_filteredDepartments.length} programs",
                      style: TextStyle(
                        fontSize: 16,
                        color: _textColor.withOpacity(0.8),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Expanded(
                      child: _filteredDepartments.isEmpty
                          ? Center(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    Icons.search_off,
                                    size: 64,
                                    color: Colors.grey.shade400,
                                  ),
                                  const SizedBox(height: 16),
                                  Text(
                                    "No programs found",
                                    style: TextStyle(
                                      fontSize: 18,
                                      color: Colors.grey.shade600,
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    "Try adjusting your filters",
                                    style: TextStyle(
                                      fontSize: 14,
                                      color: Colors.grey.shade500,
                                    ),
                                  ),
                                ],
                              ),
                            )
                          : ListView.builder(
                              itemCount: _filteredDepartments.length,
                              itemBuilder: (context, index) {
                                return _buildProgramCard(
                                  _filteredDepartments[index],
                                );
                              },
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

  Widget _buildFilterField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required IconData icon,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: controller,
          onChanged: (value) => _filterPrograms(),
          decoration: InputDecoration(
            hintText: hint,
            prefixIcon: Icon(icon, color: _primaryColor),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: Colors.grey.shade300),
            ),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 14,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildProgramCard(Department dept) {
    final favoritesProvider = Provider.of<FavoritesProvider>(context);
    final isSaved = favoritesProvider.isFavorite(dept);

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            dept.name,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            dept.college,
            style: TextStyle(fontSize: 16, color: _textColor.withOpacity(0.8)),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              _buildInfoChip("${dept.years ?? 4} years", _primaryColor),
              const SizedBox(width: 8),
              _buildInfoChip("Bachelor", _secondaryColor),
            ],
          ),
          const SizedBox(height: 12),
          ..._buildEntryRequirementsPreview(dept.entryRequirements),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "GH₵${dept.tuition.round()}",
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              Row(
                children: [
                  IconButton(
                    icon: Icon(
                      isSaved ? Icons.bookmark : Icons.bookmark_border,
                      color: isSaved ? _accentColor : Colors.grey,
                    ),
                    onPressed: () => _handleSaveToggle(dept, favoritesProvider),
                  ),
                  const SizedBox(width: 12),
                  ElevatedButton(
                    onPressed: () => _showProgramDetails(context, dept),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: _primaryColor,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 10,
                      ),
                    ),
                    child: const Text(
                      "View Details",
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _handleSaveToggle(Department dept, FavoritesProvider provider) {
    if (provider.isFavorite(dept)) {
      provider.removeFavorite(dept);
    } else {
      provider.addFavorite(dept);
    }
  }

  List<Widget> _buildEntryRequirementsPreview(String requirements) {
    final lines = requirements.split('\n');
    final previewLines = lines.take(3).toList();

    return [
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: previewLines.map((line) {
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 4),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text("• ", style: TextStyle(fontSize: 16)),
                Expanded(
                  child: Text(
                    line,
                    style: TextStyle(
                      fontSize: 15,
                      color: _textColor.withOpacity(0.8),
                    ),
                  ),
                ),
              ],
            ),
          );
        }).toList(),
      ),
      if (lines.length > 3)
        const Padding(
          padding: EdgeInsets.only(top: 4),
          child: Text("...", style: TextStyle(fontSize: 16)),
        ),
    ];
  }

  Widget _buildInfoChip(String text, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: color,
        ),
      ),
    );
  }

  void _showProgramDetails(BuildContext context, Department dept) {
    final favoritesProvider = Provider.of<FavoritesProvider>(
      context,
      listen: false,
    );
    final isSaved = favoritesProvider.isFavorite(dept);
    final requirementsLines = dept.entryRequirements.split('\n');

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        height: MediaQuery.of(context).size.height * 0.85,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(24),
            topRight: Radius.circular(24),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.2),
              blurRadius: 12,
              spreadRadius: 2,
            ),
          ],
        ),
        child: Column(
          children: [
            // Header
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: _primaryColor.withOpacity(0.05),
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(24),
                  topRight: Radius.circular(24),
                ),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      dept.name,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF212529),
                      ),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () => Navigator.pop(context),
                    color: _textColor.withOpacity(0.6),
                  ),
                ],
              ),
            ),

            // Content
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // College info
                    Row(
                      children: [
                        Icon(
                          Icons.account_balance,
                          size: 20,
                          color: _primaryColor,
                        ),
                        const SizedBox(width: 12),
                        Text(
                          dept.college,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),

                    // Faculty info
                    Row(
                      children: [
                        Icon(Icons.groups, size: 20, color: _primaryColor),
                        const SizedBox(width: 12),
                        Text(
                          dept.faculty,
                          style: TextStyle(
                            fontSize: 16,
                            color: _textColor.withOpacity(0.8),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),

                    // Program info
                    Row(
                      children: [
                        _buildDetailChip(
                          "${dept.years ?? 4} years",
                          _primaryColor,
                        ),
                        const SizedBox(width: 12),
                        _buildDetailChip("Bachelor", _secondaryColor),
                        const SizedBox(width: 12),
                        if (dept.cutOff != null)
                          _buildDetailChip(
                            "Cut-off: ${dept.cutOff}",
                            _accentColor,
                          ),
                      ],
                    ),
                    const SizedBox(height: 24),

                    // Entry Requirements
                    const Text(
                      'Entry Requirements',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF212529),
                      ),
                    ),
                    const SizedBox(height: 12),
                    ...requirementsLines.map((line) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 6),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text("• ", style: TextStyle(fontSize: 16)),
                            Expanded(
                              child: Text(
                                line,
                                style: TextStyle(
                                  fontSize: 15,
                                  color: _textColor,
                                  height: 1.4,
                                ),
                              ),
                            ),
                          ],
                        ),
                      );
                    }).toList(),
                    const SizedBox(height: 24),

                    // Tuition Information
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          "Estimated Tuition:",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Text(
                          "GH₵${dept.tuition.round()}",
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),

                    // Action buttons at bottom
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton(
                            onPressed: () => _handleDetailsSaveToggle(
                              dept,
                              favoritesProvider,
                            ),
                            style: OutlinedButton.styleFrom(
                              padding: const EdgeInsets.symmetric(vertical: 16),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            child: Text(
                              isSaved ? "Unsave Program" : "Save Program",
                              style: const TextStyle(fontSize: 16),
                            ),
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: ElevatedButton(
                            onPressed: () {},
                            style: ElevatedButton.styleFrom(
                              backgroundColor: _primaryColor,
                              padding: const EdgeInsets.symmetric(vertical: 16),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            child: const Text(
                              "Apply Now",
                              style: TextStyle(
                                fontSize: 16,
                                color: Colors.white,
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
          ],
        ),
      ),
    );
  }

  void _handleDetailsSaveToggle(Department dept, FavoritesProvider provider) {
    if (provider.isFavorite(dept)) {
      provider.removeFavorite(dept);
    } else {
      provider.addFavorite(dept);
    }
    Navigator.pop(context);
  }

  Widget _buildDetailChip(String text, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: color,
        ),
      ),
    );
  }
}
