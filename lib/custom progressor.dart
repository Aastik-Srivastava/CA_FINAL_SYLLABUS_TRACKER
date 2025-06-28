import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

void main() {
  runApp(SyllabusTrackerApp());
}

class SyllabusTrackerApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CA Syllabus Tracker',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: SyllabusTracker(),
    );
  }
}

class SyllabusItem {
  String name;
  bool completed;

  SyllabusItem({
    required this.name,
    this.completed = false,
  });

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'completed': completed,
    };
  }

  factory SyllabusItem.fromJson(Map<String, dynamic> json) {
    return SyllabusItem(
      name: json['name'],
      completed: json['completed'] ?? false,
    );
  }
}

class SyllabusSection {
  String name;
  int marks;
  List<SyllabusItem> topics;

  SyllabusSection({
    required this.name,
    required this.marks,
    required this.topics,
  });

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'marks': marks,
      'topics': topics.map((topic) => topic.toJson()).toList(),
    };
  }

  factory SyllabusSection.fromJson(Map<String, dynamic> json) {
    return SyllabusSection(
      name: json['name'],
      marks: json['marks'],
      topics: (json['topics'] as List)
          .map((topic) => SyllabusItem.fromJson(topic))
          .toList(),
    );
  }
}

class Paper {
  String name;
  int marks;
  List<SyllabusSection> sections;

  Paper({
    required this.name,
    required this.marks,
    required this.sections,
  });

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'marks': marks,
      'sections': sections.map((section) => section.toJson()).toList(),
    };
  }

  factory Paper.fromJson(Map<String, dynamic> json) {
    return Paper(
      name: json['name'],
      marks: json['marks'],
      sections: (json['sections'] as List)
          .map((section) => SyllabusSection.fromJson(section))
          .toList(),
    );
  }
}

class SyllabusTracker extends StatefulWidget {
  @override
  _SyllabusTrackerState createState() => _SyllabusTrackerState();
}

class _SyllabusTrackerState extends State<SyllabusTracker> {
  List<Paper> syllabus = [];
  double progress = 0.0;

  @override
  void initState() {
    super.initState();
    _loadSyllabus();
  }

  Future<void> _loadSyllabus() async {
    final prefs = await SharedPreferences.getInstance();
    final syllabusJson = prefs.getString('syllabus');

    if (syllabusJson != null) {
      final List<dynamic> decodedSyllabus = json.decode(syllabusJson);
      setState(() {
        syllabus = decodedSyllabus
            .map((paperJson) => Paper.fromJson(paperJson))
            .toList();
        _calculateProgress();
      });
    } else {
      // Initialize with default syllabus if no saved data
      _initializeDefaultSyllabus();
    }
  }

  void _initializeDefaultSyllabus() {
    setState(() {
      syllabus = [
        Paper(
          name: 'Paper 1: Advanced Accounting',
          marks: 100,
          sections: [
            SyllabusSection(
              name: 'Process of formulation of Accounting Standards',
              marks: 10,
              topics: [
                SyllabusItem(name: 'Process of formulation of Accounting Standards including Indian Accounting Standards (IFRS converged standards) and IFRSs'),
                SyllabusItem(name: 'Convergence vs Adoption'),
                SyllabusItem(name: 'Objective and Concepts of carve outs'),
              ],
            ),
            SyllabusSection(
              name: 'Framework for Preparation and Presentation of Financial Statements',
              marks: 15,
              topics: [
                SyllabusItem(name: 'Framework for Preparation and Presentation of Financial Statements (as per Accounting Standards)'),
              ],
            ),
            SyllabusSection(
              name: 'Applicability of Accounting Standards',
              marks: 10,
              topics: [
                SyllabusItem(name: 'Applicability of Accounting Standards to various entities'),
              ],
            ),
            SyllabusSection(
              name: 'Application of Accounting Standards',
              marks: 40,
              topics: [
                SyllabusItem(name: 'AS 1: Disclosure of Accounting Policies'),
                SyllabusItem(name: 'AS 2: Valuation of Inventories'),
                // ... (rest of the existing AS topics remain the same)
              ],
            ),
            SyllabusSection(
              name: 'Company Accounts',
              marks: 15,
              topics: [
                SyllabusItem(name: 'Company Accounts (Preparation of financial statements, Buy back of securities, Reconstruction of companies)'),
              ],
            ),
            SyllabusSection(
              name: 'Accounting for Branches',
              marks: 10,
              topics: [
                SyllabusItem(name: 'Accounting for Branches including foreign branches'),
              ],
            ),
          ],
        ),
        Paper(
          name: 'Paper 2: Corporate and Other Laws',
          marks: 100,
          sections: [
            // ... (existing Paper 2 sections)
          ],
        ),
      ];
      _calculateProgress();
      _saveSyllabus();
    });
  }

  Future<void> _saveSyllabus() async {
    final prefs = await SharedPreferences.getInstance();
    final syllabusJson = json.encode(
      syllabus.map((paper) => paper.toJson()).toList(),
    );
    await prefs.setString('syllabus', syllabusJson);
  }

  void _calculateProgress() {
    int totalTopics = 0;
    int completedTopics = 0;

    for (var paper in syllabus) {
      for (var section in paper.sections) {
        for (var topic in section.topics) {
          totalTopics++;
          if (topic.completed) completedTopics++;
        }
      }
    }

    setState(() {
      progress = totalTopics > 0 ? completedTopics / totalTopics : 0.0;
    });
  }

  void _toggleTopic(Paper paper, SyllabusSection section, SyllabusItem topic) {
    setState(() {
      topic.completed = !topic.completed;
      _calculateProgress();
      _saveSyllabus();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('CA Inter Syllabus Tracker'),
        actions: [
          IconButton(
            icon: Icon(Icons.add),
            onPressed: _addNewPaper,
          )
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Overall Progress: ${(progress * 100).toStringAsFixed(1)}%',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 10),
                LinearProgressIndicator(value: progress),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: syllabus.length,
              itemBuilder: (context, index) {
                final paper = syllabus[index];
                return _buildPaperCard(paper);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPaperCard(Paper paper) {
    return Card(
      margin: EdgeInsets.all(10),
      child: ExpansionTile(
        title: Text(
          '${paper.name} (${paper.marks} Marks)',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        children: paper.sections.map((section) {
          return _buildSectionTile(paper, section);
        }).toList(),
      ),
    );
  }

  Widget _buildSectionTile(Paper paper, SyllabusSection section) {
    return ExpansionTile(
      title: Text(
        '${section.name} (${section.marks} Marks)',
        style: TextStyle(fontWeight: FontWeight.bold),
      ),
      children: section.topics.map((topic) {
        return _buildTopicTile(paper, section, topic);
      }).toList(),
    );
  }

  Widget _buildTopicTile(Paper paper, SyllabusSection section, SyllabusItem topic) {
    return ListTile(
      title: Text(
        topic.name,
        style: TextStyle(
          decoration: topic.completed ? TextDecoration.lineThrough : null,
        ),
      ),
      leading: Checkbox(
        value: topic.completed,
        onChanged: (_) => _toggleTopic(paper, section, topic),
      ),
    );
  }

  void _addNewPaper() {
    final TextEditingController nameController = TextEditingController();
    final TextEditingController marksController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text('Add New Paper'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameController,
                decoration: InputDecoration(
                  labelText: 'Paper Name',
                  hintText: 'Enter paper name',
                ),
              ),
              TextField(
                controller: marksController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: 'Total Marks',
                  hintText: 'Enter total marks',
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              child: Text('Cancel'),
              onPressed: () => Navigator.of(context).pop(),
            ),
            ElevatedButton(
              child: Text('Add'),
              onPressed: () {
                if (nameController.text.isNotEmpty && marksController.text.isNotEmpty) {
                  setState(() {
                    syllabus.add(Paper(
                      name: nameController.text,
                      marks: int.parse(marksController.text),
                      sections: [],
                    ));
                    _saveSyllabus();
                    Navigator.of(context).pop();
                  });
                }
              },
            ),
          ],
        );
      },
    );
  }
}