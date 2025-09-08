import 'package:flutter/material.dart';
import 'package:percent_indicator/percent_indicator.dart';
import 'package:confetti/confetti.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import 'package:intl/intl.dart';

class StudyPlanScreen extends StatefulWidget {
  const StudyPlanScreen({super.key});

  @override
  State<StudyPlanScreen> createState() => _StudyPlanScreenState();
}

class _StudyPlanScreenState extends State<StudyPlanScreen> {
  final ConfettiController _confettiController = ConfettiController(
    duration: const Duration(seconds: 2),
  );
  List<Map<String, dynamic>> subjects = [];
  int _completedTasks = 0;
  int _totalTasks = 0;
  double _weeklyProgress = 0.0;

  // Predefined lists for icons and colors
  final List<IconData> _icons = [
    Icons.calculate,
    Icons.science,
    Icons.menu_book,
    Icons.eco,
    Icons.code,
    Icons.history_edu,
    Icons.language,
    Icons.music_note,
    Icons.brush,
    Icons.public,
  ];

  final List<Color> _colors = [
    Colors.blue,
    Colors.red,
    Colors.green,
    Colors.orange,
    Colors.purple,
    Colors.teal,
    Colors.pink,
    Colors.indigo,
    Colors.amber,
    Colors.brown,
  ];

  @override
  void initState() {
    super.initState();
    _confettiController.stop();
    _loadSubjects();
  }

  // Load subjects from shared preferences
  Future<void> _loadSubjects() async {
    final prefs = await SharedPreferences.getInstance();
    final String? subjectsString = prefs.getString('subjects');

    if (subjectsString != null) {
      List<dynamic> decodedList = json.decode(subjectsString);

      setState(() {
        subjects = decodedList.map<Map<String, dynamic>>((item) {
          List<Map<String, dynamic>> tasks = [];
          if (item['tasks'] != null && item['tasks'] is List) {
            tasks = (item['tasks'] as List).map<Map<String, dynamic>>((task) {
              return {
                'description': task['description'] ?? '',
                'completed': task['completed'] ?? false,
              };
            }).toList();
          }

          return {
            'name': item['name'] ?? '',
            'iconIndex': (item['iconIndex'] as int?) ?? 0,
            'colorIndex': (item['colorIndex'] as int?) ?? 0,
            'tasks': tasks,
            'targetDate': item['targetDate'] != null
                ? DateTime.parse(item['targetDate'])
                : null,
          };
        }).toList();

        // Recalculate totals
        _totalTasks = 0;
        _completedTasks = 0;
        for (var subject in subjects) {
          for (var task in subject['tasks']) {
            if (task['completed']) {
              _completedTasks++;
            }
          }
          _totalTasks += subject['tasks'].length as int;
        }
        _updateWeeklyProgress();
      });
    }
  }

  // Save subjects to shared preferences
  Future<void> _saveSubjects() async {
    final prefs = await SharedPreferences.getInstance();
    final String encodedData = json.encode(
      subjects.map((subject) {
        return {
          'name': subject['name'],
          'iconIndex': subject['iconIndex'],
          'colorIndex': subject['colorIndex'],
          'tasks': subject['tasks'],
          'targetDate': subject['targetDate'] != null
              ? (subject['targetDate'] as DateTime).toIso8601String()
              : null,
        };
      }).toList(),
    );
    await prefs.setString('subjects', encodedData);
  }

  void _addNewSubject() {
    final TextEditingController nameController = TextEditingController();
    final TextEditingController taskController = TextEditingController();
    List<Map<String, dynamic>> newTasks = [];
    DateTime? selectedDate;

    showDialog(
      context: context,
      builder: (context) => AddSubjectDialog(
        nameController: nameController,
        taskController: taskController,
        icons: _icons,
        colors: _colors,
        tasks: newTasks,
        selectedDate: selectedDate,
        onDateSelected: (date) {
          selectedDate = date;
        },
        onAdd: (name, iconIndex, colorIndex, tasks, targetDate) {
          if (name.isNotEmpty) {
            setState(() {
              subjects.add({
                'name': name,
                'iconIndex': iconIndex,
                'colorIndex': colorIndex,
                'tasks': tasks,
                'targetDate': targetDate,
              });
              _totalTasks += tasks.length;
              _updateWeeklyProgress();
              _saveSubjects();
            });
          }
          // Clear tasks for next use
          newTasks.clear();
          Navigator.pop(context);
        },
      ),
    ).then((_) {
      // Ensure tasks are cleared even if dialog is dismissed
      newTasks.clear();
    });
  }

  // Delete a subject
  void _deleteSubject(int index) {
    setState(() {
      final subject = subjects[index];
      _totalTasks -= subject['tasks'].length as int;
      int completed = 0;
      for (var task in subject['tasks']) {
        if (task['completed']) {
          completed++;
        }
      }
      _completedTasks -= completed;
      subjects.removeAt(index);
      _updateWeeklyProgress();
      _saveSubjects();
    });
  }

  void _updateTaskProgress(int subjectIndex, int taskIndex, bool completed) {
    setState(() {
      bool wasCompleted =
          subjects[subjectIndex]['tasks'][taskIndex]['completed'];
      subjects[subjectIndex]['tasks'][taskIndex]['completed'] = completed;

      // Update global counts
      if (wasCompleted && !completed) {
        _completedTasks--;
      } else if (!wasCompleted && completed) {
        _completedTasks++;
      }
      _updateWeeklyProgress();
      _saveSubjects();

      // Show confetti if subject is completed
      bool allTasksCompleted = true;
      for (var task in subjects[subjectIndex]['tasks']) {
        if (!task['completed']) {
          allTasksCompleted = false;
          break;
        }
      }

      if (allTasksCompleted && subjects[subjectIndex]['tasks'].isNotEmpty) {
        _confettiController
          ..stop()
          ..play();
      }
    });
  }

  void _addTaskToSubject(int subjectIndex, String description) {
    if (description.isEmpty) return;

    setState(() {
      subjects[subjectIndex]['tasks'].add({
        'description': description,
        'completed': false,
      });
      _totalTasks++;
      _updateWeeklyProgress();
      _saveSubjects();
    });
  }

  void _deleteTaskFromSubject(int subjectIndex, int taskIndex) {
    setState(() {
      if (subjects[subjectIndex]['tasks'][taskIndex]['completed']) {
        _completedTasks--;
      }
      subjects[subjectIndex]['tasks'].removeAt(taskIndex);
      _totalTasks--;
      _updateWeeklyProgress();
      _saveSubjects();
    });
  }

  void _updateTargetDate(int subjectIndex, DateTime? newDate) {
    setState(() {
      subjects[subjectIndex]['targetDate'] = newDate;
      _saveSubjects();
    });
  }

  void _updateWeeklyProgress() {
    setState(() {
      _weeklyProgress = _totalTasks > 0 ? _completedTasks / _totalTasks : 0.0;
    });
  }

  void _showSubjectDetails(int index) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) => SubjectDetailsSheet(
        subject: subjects[index],
        subjectIndex: index,
        icons: _icons,
        colors: _colors,
        onProgressUpdate: (taskIndex, completed) =>
            _updateTaskProgress(index, taskIndex, completed),
        onTaskAdd: (description) => _addTaskToSubject(index, description),
        onTaskDelete: (taskIndex) => _deleteTaskFromSubject(index, taskIndex),
        onDateUpdate: (newDate) => _updateTargetDate(index, newDate),
      ),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.menu_book, size: 80, color: Colors.grey),
          const SizedBox(height: 20),
          Text(
            'No subjects yet!',
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: 10),
          const Text('Start by adding your first subject'),
          const SizedBox(height: 20),
          ElevatedButton.icon(
            onPressed: _addNewSubject,
            icon: const Icon(Icons.add),
            label: const Text('Add Subject'),
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Helper method to calculate days remaining
  String _getDaysRemaining(DateTime? targetDate) {
    if (targetDate == null) return 'No deadline';

    final now = DateTime.now();
    final difference = targetDate.difference(now);
    final days = difference.inDays;

    if (days < 0) {
      return '${days.abs()} days overdue';
    } else if (days == 0) {
      return 'Due today';
    } else {
      return '$days days remaining';
    }
  }

  // Helper method to calculate urgency color
  Color _getUrgencyColor(DateTime? targetDate) {
    if (targetDate == null) return Colors.grey;

    final now = DateTime.now();
    final difference = targetDate.difference(now);
    final days = difference.inDays;

    if (days < 0) {
      return Colors.red; // Overdue
    } else if (days <= 3) {
      return Colors.orange; // Urgent
    } else if (days <= 7) {
      return Colors.amber; // Approaching
    } else {
      return Colors.green; // Plenty of time
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      body: Stack(
        children: [
          CustomScrollView(
            slivers: [
              SliverAppBar(
                expandedHeight: 220.0,
                floating: true,
                pinned: true,
                flexibleSpace: FlexibleSpaceBar(
                  title: Text(
                    'Study Plan',
                    style: TextStyle(
                      color: Colors.grey[900],
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  background: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Colors.blue.shade800,
                          Colors.lightBlue.shade400,
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                    ),
                    child: Stack(
                      children: [
                        Positioned(
                          right: -50,
                          top: -20,
                          child: Container(
                            width: 150,
                            height: 150,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.white.withOpacity(0.1),
                            ),
                          ),
                        ),
                        Positioned(
                          left: -30,
                          bottom: -30,
                          child: Container(
                            width: 120,
                            height: 120,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.white.withOpacity(0.1),
                            ),
                          ),
                        ),
                        Align(
                          alignment: Alignment.topCenter,
                          child: Padding(
                            padding: const EdgeInsets.only(top: 40),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Text(
                                  'Weekly Progress',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 18,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                const SizedBox(height: 10),
                                Stack(
                                  alignment: Alignment.center,
                                  children: [
                                    CircularPercentIndicator(
                                      radius: 50.0,
                                      lineWidth: 8.0,
                                      percent: _weeklyProgress,
                                      center: Text(
                                        "${(_weeklyProgress * 100).toStringAsFixed(0)}%",
                                        style: const TextStyle(
                                          fontSize: 20,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.white,
                                        ),
                                      ),
                                      progressColor: Colors.white,
                                      backgroundColor: Colors.white.withOpacity(
                                        0.3,
                                      ),
                                      circularStrokeCap:
                                          CircularStrokeCap.round,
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
                ),
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 10),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'My Subjects',
                            style: Theme.of(context).textTheme.titleLarge
                                ?.copyWith(
                                  fontWeight: FontWeight.bold,
                                  color: Colors.grey[800],
                                ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              if (subjects.isEmpty)
                SliverFillRemaining(child: _buildEmptyState())
              else
                SliverList(
                  delegate: SliverChildBuilderDelegate(
                    (context, index) => _buildSubjectCard(index),
                    childCount: subjects.length,
                  ),
                ),
            ],
          ),
          ConfettiWidget(
            confettiController: _confettiController,
            blastDirectionality: BlastDirectionality.explosive,
            shouldLoop: false,
            colors: const [
              Colors.green,
              Colors.blue,
              Colors.purple,
              Colors.orange,
              Colors.pink,
            ],
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _addNewSubject,
        backgroundColor: Colors.blue,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }

  Widget _buildSubjectCard(int index) {
    final subject = subjects[index];
    final icon = _icons[subject['iconIndex'] as int];
    final color = _colors[subject['colorIndex'] as int];
    int completedTasks = 0;
    for (var task in subject['tasks']) {
      if (task['completed']) {
        completedTasks++;
      }
    }
    final double progress = subject['tasks'].isNotEmpty
        ? completedTasks / subject['tasks'].length
        : 0.0;

    final DateTime? targetDate = subject['targetDate'] as DateTime?;
    final daysRemaining = _getDaysRemaining(targetDate);
    final urgencyColor = _getUrgencyColor(targetDate);

    return Dismissible(
      key: Key('${subject['name']}_$index'),
      direction: DismissDirection.endToStart,
      background: Container(
        color: Colors.red,
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 30),
        child: const Icon(Icons.delete, color: Colors.white, size: 30),
      ),
      onDismissed: (direction) => _deleteSubject(index),
      child: GestureDetector(
        onTap: () => _showSubjectDetails(index),
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(18),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.1),
                spreadRadius: 2,
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.2),
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, color: color),
              ),
              const SizedBox(width: 15),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      subject['name'] as String,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    LinearProgressIndicator(
                      value: progress,
                      backgroundColor: color.withOpacity(0.2),
                      color: color,
                      minHeight: 6,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Icon(
                          Icons.assignment,
                          size: 16,
                          color: Colors.grey[600],
                        ),
                        const SizedBox(width: 5),
                        Text(
                          '$completedTasks/${subject['tasks'].length} tasks',
                          style: TextStyle(
                            color: progress == 1.0
                                ? Colors.green
                                : Colors.grey[600],
                          ),
                        ),
                        const Spacer(),
                        if (targetDate != null)
                          Row(
                            children: [
                              Icon(
                                Icons.calendar_today,
                                size: 14,
                                color: urgencyColor,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                daysRemaining,
                                style: TextStyle(
                                  color: urgencyColor,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        if (progress == 1.0 && subject['tasks'].isNotEmpty)
                          const Row(
                            children: [
                              Icon(
                                Icons.check_circle,
                                color: Colors.green,
                                size: 16,
                              ),
                              SizedBox(width: 4),
                              Text(
                                'Completed',
                                style: TextStyle(color: Colors.green),
                              ),
                            ],
                          ),
                      ],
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
}

class AddSubjectDialog extends StatefulWidget {
  final TextEditingController nameController;
  final TextEditingController taskController;
  final Function(String, int, int, List<Map<String, dynamic>>, DateTime?) onAdd;
  final List<IconData> icons;
  final List<Color> colors;
  final List<Map<String, dynamic>> tasks;
  final DateTime? selectedDate;
  final Function(DateTime?) onDateSelected;

  const AddSubjectDialog({
    super.key,
    required this.nameController,
    required this.taskController,
    required this.onAdd,
    required this.icons,
    required this.colors,
    required this.tasks,
    required this.selectedDate,
    required this.onDateSelected,
  });

  @override
  State<AddSubjectDialog> createState() => _AddSubjectDialogState();
}

class _AddSubjectDialogState extends State<AddSubjectDialog> {
  int _selectedIconIndex = 0;
  int _selectedColorIndex = 0;
  final _taskFormKey = GlobalKey<FormState>();
  final _subjectFormKey = GlobalKey<FormState>();
  DateTime? _selectedDate;

  @override
  void initState() {
    super.initState();
    _selectedDate = widget.selectedDate;
  }

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate ?? DateTime.now().add(const Duration(days: 7)),
      firstDate: DateTime.now(),
      lastDate: DateTime(2101),
    );
    if (picked != null && picked != _selectedDate) {
      setState(() {
        _selectedDate = picked;
        widget.onDateSelected(picked);
      });
    }
  }

  @override
  void dispose() {
    // Clear tasks when dialog is closed
    widget.tasks.clear();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Add New Subject'),
      content: SingleChildScrollView(
        child: Form(
          key: _subjectFormKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: widget.nameController,
                decoration: const InputDecoration(
                  labelText: 'Subject Name',
                  border: OutlineInputBorder(),
                ),
                autofocus: true,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter subject name';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),
              // Target Date Picker
              Row(
                children: [
                  const Text('Target Completion Date:'),
                  const SizedBox(width: 10),
                  TextButton(
                    onPressed: () => _selectDate(context),
                    child: Text(
                      _selectedDate != null
                          ? DateFormat('MMM dd, yyyy').format(_selectedDate!)
                          : 'Select Date',
                      style: TextStyle(
                        color: _selectedDate != null
                            ? Colors.blue
                            : Colors.grey,
                      ),
                    ),
                  ),
                  if (_selectedDate != null)
                    IconButton(
                      icon: const Icon(Icons.clear, size: 18),
                      onPressed: () {
                        setState(() {
                          _selectedDate = null;
                          widget.onDateSelected(null);
                        });
                      },
                    ),
                ],
              ),
              const SizedBox(height: 20),
              const Text(
                'Add Tasks:',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              Form(
                key: _taskFormKey,
                child: Row(
                  children: [
                    Expanded(
                      child: TextFormField(
                        controller: widget.taskController,
                        decoration: const InputDecoration(
                          hintText: 'Task description',
                          border: OutlineInputBorder(),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter task';
                          }
                          return null;
                        },
                      ),
                    ),
                    const SizedBox(width: 10),
                    IconButton(
                      icon: const Icon(Icons.add),
                      onPressed: () {
                        if (_taskFormKey.currentState!.validate()) {
                          setState(() {
                            widget.tasks.add({
                              'description': widget.taskController.text,
                              'completed': false,
                            });
                            widget.taskController.clear();
                          });
                        }
                      },
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 10),
              if (widget.tasks.isNotEmpty)
                SizedBox(
                  height: 150,
                  child: ListView.builder(
                    itemCount: widget.tasks.length,
                    itemBuilder: (context, index) {
                      return ListTile(
                        leading: const Icon(Icons.task, size: 20),
                        title: Text(widget.tasks[index]['description']),
                        trailing: IconButton(
                          icon: const Icon(Icons.delete, size: 18),
                          onPressed: () {
                            setState(() {
                              widget.tasks.removeAt(index);
                            });
                          },
                        ),
                      );
                    },
                  ),
                ),
              const SizedBox(height: 20),
              const Text(
                'Select Icon:',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              Wrap(
                spacing: 10,
                children: widget.icons.asMap().entries.map((entry) {
                  final index = entry.key;
                  final icon = entry.value;
                  return IconChoice(
                    icon: icon,
                    selected: _selectedIconIndex == index,
                    onSelect: () => setState(() => _selectedIconIndex = index),
                  );
                }).toList(),
              ),
              const SizedBox(height: 20),
              const Text(
                'Select Color:',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              Wrap(
                spacing: 10,
                children: widget.colors.asMap().entries.map((entry) {
                  final index = entry.key;
                  final color = entry.value;
                  return ColorChoice(
                    color: color,
                    selected: _selectedColorIndex == index,
                    onSelect: () => setState(() => _selectedColorIndex = index),
                  );
                }).toList(),
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () {
            // Clear tasks when canceled
            widget.tasks.clear();
            Navigator.pop(context);
          },
          child: const Text('Cancel'),
        ),
        ElevatedButton(
          onPressed: () {
            if (_subjectFormKey.currentState!.validate()) {
              widget.onAdd(
                widget.nameController.text,
                _selectedIconIndex,
                _selectedColorIndex,
                List.from(widget.tasks),
                _selectedDate,
              );
            }
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: widget.colors[_selectedColorIndex],
            foregroundColor: Colors.white,
          ),
          child: const Text('Add Subject'),
        ),
      ],
    );
  }
}

class IconChoice extends StatelessWidget {
  final IconData icon;
  final bool selected;
  final VoidCallback onSelect;

  const IconChoice({
    super.key,
    required this.icon,
    required this.selected,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onSelect,
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: selected ? Colors.blue.withOpacity(0.2) : Colors.grey[200],
          shape: BoxShape.circle,
          border: selected ? Border.all(color: Colors.blue, width: 2) : null,
        ),
        child: Icon(icon, color: selected ? Colors.blue : Colors.grey[700]),
      ),
    );
  }
}

class ColorChoice extends StatelessWidget {
  final Color color;
  final bool selected;
  final VoidCallback onSelect;

  const ColorChoice({
    super.key,
    required this.color,
    required this.selected,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onSelect,
      child: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: color,
          shape: BoxShape.circle,
          border: selected ? Border.all(color: Colors.white, width: 3) : null,
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.5),
              spreadRadius: 1,
              blurRadius: 2,
              offset: const Offset(0, 2),
            ),
          ],
        ),
      ),
    );
  }
}

class SubjectDetailsSheet extends StatefulWidget {
  final Map<String, dynamic> subject;
  final int subjectIndex;
  final Function(int, bool) onProgressUpdate;
  final Function(String) onTaskAdd;
  final Function(int) onTaskDelete;
  final Function(DateTime?) onDateUpdate;
  final List<IconData> icons;
  final List<Color> colors;

  const SubjectDetailsSheet({
    super.key,
    required this.subject,
    required this.subjectIndex,
    required this.onProgressUpdate,
    required this.onTaskAdd,
    required this.onTaskDelete,
    required this.onDateUpdate,
    required this.icons,
    required this.colors,
  });

  @override
  State<SubjectDetailsSheet> createState() => _SubjectDetailsSheetState();
}

class _SubjectDetailsSheetState extends State<SubjectDetailsSheet> {
  final TextEditingController _taskController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  DateTime? _selectedDate;

  @override
  void initState() {
    super.initState();
    _selectedDate = widget.subject['targetDate'] as DateTime?;
  }

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate ?? DateTime.now().add(const Duration(days: 7)),
      firstDate: DateTime.now(),
      lastDate: DateTime(2101),
    );
    if (picked != null && picked != _selectedDate) {
      setState(() {
        _selectedDate = picked;
        widget.onDateUpdate(picked);
      });
    }
  }

  String _getDaysRemaining(DateTime? targetDate) {
    if (targetDate == null) return 'No deadline set';

    final now = DateTime.now();
    final difference = targetDate.difference(now);
    final days = difference.inDays;

    if (days < 0) {
      return '${days.abs()} days overdue';
    } else if (days == 0) {
      return 'Due today';
    } else {
      return '$days days remaining';
    }
  }

  Color _getUrgencyColor(DateTime? targetDate) {
    if (targetDate == null) return Colors.grey;

    final now = DateTime.now();
    final difference = targetDate.difference(now);
    final days = difference.inDays;

    if (days < 0) {
      return Colors.red; // Overdue
    } else if (days <= 3) {
      return Colors.orange; // Urgent
    } else if (days <= 7) {
      return Colors.amber; // Approaching
    } else {
      return Colors.green; // Plenty of time
    }
  }

  @override
  Widget build(BuildContext context) {
    // Properly cast tasks to List<Map<String, dynamic>>
    final List<Map<String, dynamic>> tasks = (widget.subject['tasks'] as List)
        .cast<Map<String, dynamic>>();

    final int completedTasks = tasks
        .where((task) => task['completed'] as bool? ?? false)
        .length;

    final int totalTasks = tasks.length;
    final double progress = totalTasks > 0 ? completedTasks / totalTasks : 0.0;

    // Get subject's actual icon and color
    final icon = widget.icons[widget.subject['iconIndex'] as int];
    final color = widget.colors[widget.subject['colorIndex'] as int];

    final urgencyColor = _getUrgencyColor(_selectedDate);
    final daysRemaining = _getDaysRemaining(_selectedDate);

    return SingleChildScrollView(
      child: Container(
        padding: const EdgeInsets.all(25),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 60,
                height: 5,
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.2),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(icon, size: 30, color: color),
                ),
                const SizedBox(width: 15),
                Expanded(
                  child: Text(
                    widget.subject['name'] as String,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 25),
            // Target Date Section
            Row(
              children: [
                const Icon(Icons.calendar_today, size: 20),
                const SizedBox(width: 10),
                const Text('Target Date:'),
                const SizedBox(width: 10),
                TextButton(
                  onPressed: () => _selectDate(context),
                  child: Text(
                    _selectedDate != null
                        ? DateFormat('MMM dd, yyyy').format(_selectedDate!)
                        : 'Set Date',
                    style: TextStyle(
                      color: _selectedDate != null ? Colors.blue : Colors.grey,
                    ),
                  ),
                ),
                if (_selectedDate != null)
                  IconButton(
                    icon: const Icon(Icons.clear, size: 18),
                    onPressed: () {
                      setState(() {
                        _selectedDate = null;
                        widget.onDateUpdate(null);
                      });
                    },
                  ),
              ],
            ),
            if (_selectedDate != null)
              Padding(
                padding: const EdgeInsets.only(left: 34),
                child: Text(
                  daysRemaining,
                  style: TextStyle(
                    color: urgencyColor,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildDetailItem(
                  Icons.assignment,
                  'Tasks',
                  '$completedTasks/$totalTasks',
                ),
                _buildDetailItem(
                  Icons.percent,
                  'Progress',
                  '${(progress * 100).toInt()}%',
                ),
              ],
            ),
            const SizedBox(height: 30),
            LinearProgressIndicator(
              value: progress,
              backgroundColor: Colors.grey[300],
              color: color,
              minHeight: 10,
              borderRadius: BorderRadius.circular(10),
            ),
            const SizedBox(height: 30),
            Row(
              children: [
                const Text(
                  'Tasks',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const Spacer(),
                Text(
                  '$completedTasks/$totalTasks completed',
                  style: TextStyle(
                    color: progress == 1.0 ? Colors.green : color,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            if (tasks.isEmpty)
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 20),
                child: Center(
                  child: Text(
                    'No tasks yet. Add your first task!',
                    style: TextStyle(color: Colors.grey),
                  ),
                ),
              )
            else
              SizedBox(
                height: 300,
                child: ListView.builder(
                  itemCount: tasks.length,
                  itemBuilder: (context, index) {
                    final task = tasks[index];
                    return TaskItem(
                      description:
                          task['description'] as String? ?? 'Untitled Task',
                      completed: task['completed'] as bool? ?? false,
                      onChanged: (value) {
                        widget.onProgressUpdate(index, value!);
                      },
                      onDelete: () {
                        widget.onTaskDelete(index);
                      },
                    );
                  },
                ),
              ),
            const SizedBox(height: 15),
            Form(
              key: _formKey,
              child: Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: _taskController,
                      decoration: const InputDecoration(
                        hintText: 'Add new task',
                        border: OutlineInputBorder(),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter task';
                        }
                        return null;
                      },
                    ),
                  ),
                  const SizedBox(width: 10),
                  IconButton(
                    icon: const Icon(Icons.add),
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        widget.onTaskAdd(_taskController.text);
                        _taskController.clear();
                      }
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailItem(IconData icon, String title, String value) {
    return Column(
      children: [
        Icon(icon, size: 30, color: Colors.grey[600]),
        const SizedBox(height: 5),
        Text(title, style: const TextStyle(color: Colors.grey)),
        Text(
          value,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }
}

class TaskItem extends StatelessWidget {
  final String description;
  final bool completed;
  final Function(bool?) onChanged;
  final Function() onDelete;

  const TaskItem({
    super.key,
    required this.description,
    required this.completed,
    required this.onChanged,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 5),
      child: ListTile(
        leading: Checkbox(
          value: completed,
          onChanged: onChanged,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
        ),
        title: Text(
          description,
          style: TextStyle(
            decoration: completed ? TextDecoration.lineThrough : null,
            color: completed ? Colors.grey : Colors.black,
          ),
        ),
        trailing: IconButton(
          icon: const Icon(Icons.delete, color: Colors.red),
          onPressed: onDelete,
        ),
      ),
    );
  }
}
