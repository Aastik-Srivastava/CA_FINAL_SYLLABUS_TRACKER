import 'dart:math';
import 'package:flutter/material.dart';
import 'preferences_helper.dart';
import 'package:url_launcher/url_launcher.dart';
import 'splash_screen.dart';

void main() {
  runApp(SyllabusTrackerApp());
}

class SyllabusTrackerApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Syllabus Tracker',
      theme: ThemeData(

        brightness: Brightness.light,

        primarySwatch: Colors.blue,

      ), // Light Theme
      darkTheme: ThemeData(

        brightness: Brightness.dark,

        primarySwatch: Colors.grey,

      ), // Dark Theme
      themeMode: ThemeMode.system, // Use system settings
      home: SplashScreen(),
    );
  }
}

class SyllabusTracker extends StatefulWidget {
  @override
  _SyllabusTrackerState createState() => _SyllabusTrackerState();
}

class _SyllabusTrackerState extends State<SyllabusTracker> {
  List<Map<String, dynamic>> syllabus = [
  {
    'paper': 'Paper-1: Advanced Accounting',
    'marks': 100,
    'progress': 0.0,
    'sections': [
      {
        'section': 'Process of formulation of Accounting Standards...',
        'marks': 0,
        'topics': [
          {'name': 'Process of formulation of Accounting Standards including Indian Accounting Standards (IFRS converged standards) and IFRSs; Convergence vs Adoption; Objective and Concepts of carve outs.', 'completed': false},
        ]
      },
      {
        'section': 'Framework for Preparation and Presentation of Financial Statements...',
        'marks': 0,
        'topics': [
          {'name': 'Framework for Preparation and Presentation of Financial Statements (as per Accounting Standards).', 'completed': false},
        ]
      },
      {
        'section': 'Applicability of Accounting Standards...',
        'marks': 0,
        'topics': [
          {'name': 'Applicability of Accounting Standards to various entities.', 'completed': false},
        ]
      },
      {
        'section': 'Application of Accounting Standards',
        'marks': 0,
        'topics': [
          {'name': 'AS 1: Disclosure of Accounting Policies', 'completed': false},
          {'name': 'AS 2: Valuation of Inventories', 'completed': false},
          {'name': 'AS 3: Cash Flow Statements', 'completed': false},
          {'name': 'AS 4: Contingencies and Events Occurring After the Balance Sheet Date', 'completed': false},
          {'name': 'AS 5: Net Profit or Loss for the Period, Prior Period Items and Changes in Accounting Policies', 'completed': false},
          {'name': 'AS 7: Construction Contracts', 'completed': false},
          {'name': 'AS 9: Revenue Recognition', 'completed': false},
          {'name': 'AS 10: Property, Plant and Equipment', 'completed': false},
          {'name': 'AS 11: The Effects of Changes in Foreign Exchange Rates', 'completed': false},
          {'name': 'AS 12: Accounting for Government Grants', 'completed': false},
          {'name': 'AS 13: Accounting for Investments', 'completed': false},
          {'name': 'AS 14: Accounting for Amalgamations (excluding inter-company holdings)', 'completed': false},
          {'name': 'AS 15: Employee Benefits', 'completed': false},
          {'name': 'AS 16: Borrowing Costs', 'completed': false},
          {'name': 'AS 17: Segment Reporting', 'completed': false},
          {'name': 'AS 18: Related Party Disclosures', 'completed': false},
          {'name': 'AS 19: Leases', 'completed': false},
          {'name': 'AS 20: Earnings Per Share', 'completed': false},
          {'name': 'AS 21: Consolidated Financial Statements of single subsidiaries', 'completed': false},
          {'name': 'AS 22: Accounting for Taxes on Income', 'completed': false},
          {'name': 'AS 23: Accounting for Investment in Associates in Consolidated Financial Statements', 'completed': false},
          {'name': 'AS 24: Discontinuing Operations', 'completed': false},
          {'name': 'AS 25: Interim Financial Reporting', 'completed': false},
          {'name': 'AS 26: Intangible Assets', 'completed': false},
          {'name': 'AS 27: Financial Reporting of Interests in Joint Ventures', 'completed': false},
          {'name': 'AS 28: Impairment of Assets', 'completed': false},
          {'name': 'AS 29: Provisions, Contingent Liabilities and Contingent Assets', 'completed': false}
        ]
      },
      {
        'section': 'Company Accounts...',
        'marks': 0,
        'topics': [
          {'name': 'Schedule III to the Companies Act, 2013', 'completed': false},
          {'name': 'Preparation of financial statements - Statement of Profit and Loss, Balance Sheet and Cash Flow Statement', 'completed': false},
          {'name': 'Buy back of securities', 'completed': false},
          {'name': 'Accounting for reconstruction of companies', 'completed': false},
        ]
      },
      {
        'section': 'Accounting for Branches including foreign branches.',
        'marks': 0,
        'topics': [
          {'name': 'Accounting for Branches including foreign branches.', 'completed': false},
        ]
      },
    ]
  },
  {
    'paper': 'Paper-2: Corporate and Other Laws',
    'marks': 100,
    'progress': 0.0,
    'sections': [
      {
        'section': 'Part I - Company Law and LLP',
        'marks': 70,
        'topics': [
          {'name': 'The Companies Act, 2013: including important rules and drafting of notices, resolutions , etc.', 'completed': false},
          {'name': 'The Limited Liability Partnership Act, 2008: including important rules', 'completed': false}
        ]
      },
      {
        'section': 'Part II - Other Laws',
        'marks': 30,
        'topics': [
          {'name': 'The General Clauses Act, 1897', 'completed': false},
          {'name': 'Interpretation of Statutes', 'completed': false},
          {'name': 'The Foreign Exchange Management Act, 1999', 'completed': false}
        ]
      }
    ]
  },
  {
    "paper": "Paper-3: Taxation",
    "marks": 100,
    'progress': 0.0,
    "sections": [
      {
        "section": "Section A: Income Tax Law",
        "marks": 50,
        "topics": [
          {"name": "Basic Concepts of Income Tax", "completed": false},
          {"name": "Residential Status and Scope of Total Income", "completed": false},
          {"name": "Heads of Income", "completed": false},
          {"name": "Clubbing of Income, Set-Off and Carry Forward of Losses", "completed": false},
          {"name": "Advance Tax and TDS", "completed": false},
          {"name": "Filing Returns and Self-Assessment", "completed": false},
          {"name": "Alternative Tax Regimes under the income-tax Act, 1961", "completed": false}
        ]
      },
      {
        "section": "Section B: Goods and Services Tax (GST)",
        "marks": 50,
        "topics": [
          {"name": "GST Laws", "completed": false},
          {"name": "Levy and Collection of CGST and IGST", "completed": false},
          {"name": "Classification, Place of supply, Time of supply, Value of Supply, and Input tax credit", "completed": false},
          {"name": "GST Liability Computation", "completed": false},
          {"name": "Registration,", "completed": false},
          {"name": "Tax Invoices: Credit and Debit Notes; Electronic way bill", "completed": false},
          {"name": "Accounts and Records", "completed": false},
          {"name": "Returns", "completed": false},
          {"name": "Payment of Tax", "completed": false}
        ]
      }
    ]
  },
  {
    "paper": "Paper-4: Cost and Management Accounting",
    "marks": 100,
    'progress': 0.0,
    "topics": [
      {"name": "Overview of Cost and Management Accounting", "completed": false},
      {"name": "Ascertainment of Cost and Cost Accounting System", "completed": false},
      {"name": "Methods of Costing", "completed": false},
      {"name": "Cost Control and Analysis (Standard and Marginal Costing, Budgetary Control)", "completed": false},
    ]
  },
  {
    "paper": "Paper-5: Auditing and Ethics",
    "marks": 100,
    'progress': 0.0,
    "topics": [
      {"name": "Nature, Objective, and Scope of Audit", "completed": false},
      {"name": "Audit Strategy, Audit Planning, and Audit Program", "completed": false},
      {"name": "Rish Assessment and Internal Control", "completed": false},
      {"name": "Audit Evidence", "completed": false},
      {"name": "Audit of items of Financial Statements", "completed": false},
      {"name": "Audit Documentation", "completed": false},
      {"name": "Completion and Review", "completed": false},
      {"name": "Audit Report", "completed": false},
      {"name": "Special Audits (Banks, LLPs, NPOs, etc.)", "completed": false},
      {"name": "Audit of Banks", "completed": false},
      {"name": "Ethics and Terms of Audit Engagements", "completed": false}
    ]
  },
  {
    "paper": "Paper-6: Financial and Strategic Management",
    "marks": 100,
    'progress': 0.0,
    "sections": [
      {
        "section": "Section A: Financial Management",
        "marks": 50,
        "topics": [
          {"name": "Financial Management and Analysis through Ratios", "completed": false},
          {"name": "Financing Decisions and Cost of Capital", "completed": false},
          {"name": "Capital Investment and Dividend Decisions", "completed": false},
          {"name": "Management of Working Capital", "completed": false}
        ]
      },
      {
        "section": "Section B: Strategic Management",
        "marks": 50,
        "topics": [
          {"name": "Introduction to Strategic Management", "completed": false},
          {"name": "Strategic Analysis: External Environment", "completed": false},
          {"name": "Strategic Analysis: Internal Environment", "completed": false},
          {"name": "Strategic choices", "completed": false},
          {"name": "Strategy Implementation and Evaluation", "completed": false}
        ]
      }
    ]
  }
];

  
  double progress = 0;
  

  
  @override
  void initState() {
    super.initState();
    loadSyllabus();
    
  }

  Future<void> loadSyllabus() async {
    List<Map<String, dynamic>>? savedSyllabus = await PreferencesHelper.loadSyllabus();
    if (savedSyllabus != null) {
      setState(() {
        syllabus = savedSyllabus;
        calculateProgress(); // Recalculate progress after loading syllabus
      });
    }
    // If no saved syllabus, initialize with default data (replace this with your syllabus data)
    else {
      setState(() {
       syllabus = [
    {
    'paper': 'Paper-1: Advanced Accounting',
    'marks': 100,
    'progress': 0.0,
    'sections': [
      {
        'section': 'Process of formulation of Accounting Standards...',
        'topics': [
          {'name': 'Process of formulation of Accounting Standards including Indian Accounting Standards (IFRS converged standards) and IFRSs; Convergence vs Adoption; Objective and Concepts of carve outs.', 'completed': false},
        ]
      },
      {
        'section': 'Framework for Preparation and Presentation of Financial Statements...',
        'topics': [
          {'name': 'Framework for Preparation and Presentation of Financial Statements (as per Accounting Standards).', 'completed': false},
        ]
      },
      {
        'section': 'Applicability of Accounting Standards...',
        'topics': [
          {'name': 'Applicability of Accounting Standards to various entities.', 'completed': false},
        ]
      },
      {
        'section': 'Application of Accounting Standards',
        'topics': [
          {'name': 'AS 1: Disclosure of Accounting Policies', 'completed': false},
          {'name': 'AS 2: Valuation of Inventories', 'completed': false},
          {'name': 'AS 3: Cash Flow Statements', 'completed': false},
          {'name': 'AS 4: Contingencies and Events Occurring After the Balance Sheet Date', 'completed': false},
          {'name': 'AS 5: Net Profit or Loss for the Period, Prior Period Items and Changes in Accounting Policies', 'completed': false},
          {'name': 'AS 7: Construction Contracts', 'completed': false},
          {'name': 'AS 9: Revenue Recognition', 'completed': false},
          {'name': 'AS 10: Property, Plant and Equipment', 'completed': false},
          {'name': 'AS 11: The Effects of Changes in Foreign Exchange Rates', 'completed': false},
          {'name': 'AS 12: Accounting for Government Grants', 'completed': false},
          {'name': 'AS 13: Accounting for Investments', 'completed': false},
          {'name': 'AS 14: Accounting for Amalgamations (excluding inter-company holdings)', 'completed': false},
          {'name': 'AS 15: Employee Benefits', 'completed': false},
          {'name': 'AS 16: Borrowing Costs', 'completed': false},
          {'name': 'AS 17: Segment Reporting', 'completed': false},
          {'name': 'AS 18: Related Party Disclosures', 'completed': false},
          {'name': 'AS 19: Leases', 'completed': false},
          {'name': 'AS 20: Earnings Per Share', 'completed': false},
          {'name': 'AS 21: Consolidated Financial Statements of single subsidiaries', 'completed': false},
          {'name': 'AS 22: Accounting for Taxes on Income', 'completed': false},
          {'name': 'AS 23: Accounting for Investment in Associates in Consolidated Financial Statements', 'completed': false},
          {'name': 'AS 24: Discontinuing Operations', 'completed': false},
          {'name': 'AS 25: Interim Financial Reporting', 'completed': false},
          {'name': 'AS 26: Intangible Assets', 'completed': false},
          {'name': 'AS 27: Financial Reporting of Interests in Joint Ventures', 'completed': false},
          {'name': 'AS 28: Impairment of Assets', 'completed': false},
          {'name': 'AS 29: Provisions, Contingent Liabilities and Contingent Assets', 'completed': false}
        ]
      },
      {
        'section': 'Company Accounts...',
        'topics': [
          {'name': 'Schedule III to the Companies Act, 2013', 'completed': false},
          {'name': 'Preparation of financial statements - Statement of Profit and Loss, Balance Sheet and Cash Flow Statement', 'completed': false},
          {'name': 'Buy back of securities', 'completed': false},
          {'name': 'Accounting for reconstruction of companies', 'completed': false},
        ]
      },
      {
        'section': 'Accounting for Branches including foreign branches.',
        'topics': [
          {'name': 'Accounting for Branches including foreign branches.', 'completed': false},
        ]
      },
    ]
  },
  {
    'paper': 'Paper-2: Corporate and Other Laws',
    'marks': 100,
    'progress': 0.0,
    'sections': [
      {
        'section': 'Part I - Company Law and LLP',
        'marks': 70,
        'topics': [
          {'name': 'The Companies Act, 2013: including important rules and drafting of notices, resolutions , etc.', 'completed': false},
          {'name': 'The Limited Liability Partnership Act, 2008: including important rules', 'completed': false}
        ]
      },
      {
        'section': 'Part II - Other Laws',
        'marks': 30,
        'topics': [
          {'name': 'The General Clauses Act, 1897', 'completed': false},
          {'name': 'Interpretation of Statutes', 'completed': false},
          {'name': 'The Foreign Exchange Management Act, 1999', 'completed': false}
        ]
      }
    ]
  },
  {
    "paper": "Paper-3: Taxation",
    "marks": 100,
    'progress': 0.0,
    "sections": [
      {
        "section": "Section A: Income Tax Law",
        "marks": 50,
        "topics": [
          {"name": "Basic Concepts of Income Tax", "completed": false},
          {"name": "Residential Status and Scope of Total Income", "completed": false},
          {"name": "Heads of Income", "completed": false},
          {"name": "Clubbing of Income, Set-Off and Carry Forward of Losses", "completed": false},
          {"name": "Advance Tax and TDS", "completed": false},
          {"name": "Filing Returns and Self-Assessment", "completed": false},
          {"name": "Alternative Tax Regimes under the income-tax Act, 1961", "completed": false}
        ]
      },
      {
        "section": "Section B: Goods and Services Tax (GST)",
        "marks": 50,
        "topics": [
          {"name": "GST Laws", "completed": false},
          {"name": "Levy and Collection of CGST and IGST", "completed": false},
          {"name": "Classification, Place of supply, Time of supply, Value of Supply, and Input tax credit", "completed": false},
          {"name": "GST Liability Computation", "completed": false},
          {"name": "Registration,", "completed": false},
          {"name": "Tax Invoices: Credit and Debit Notes; Electronic way bill", "completed": false},
          {"name": "Accounts and Records", "completed": false},
          {"name": "Returns", "completed": false},
          {"name": "Payment of Tax", "completed": false}
        ]
      }
    ]
  },
  {
    "paper": "Paper-4: Cost and Management Accounting",
    "marks": 100,
    'progress': 0.0,
    "topics": [
      {"name": "Overview of Cost and Management Accounting", "completed": false},
      {"name": "Ascertainment of Cost and Cost Accounting System", "completed": false},
      {"name": "Methods of Costing", "completed": false},
      {"name": "Cost Control and Analysis (Standard and Marginal Costing, Budgetary Control)", "completed": false},
    ]
  },
  {
    "paper": "Paper-5: Auditing and Ethics",
    "marks": 100,
    'progress': 0.0,
    "topics": [
      {"name": "Nature, Objective, and Scope of Audit", "completed": false},
      {"name": "Audit Strategy, Audit Planning, and Audit Program", "completed": false},
      {"name": "Rish Assessment and Internal Control", "completed": false},
      {"name": "Audit Evidence", "completed": false},
      {"name": "Audit of items of Financial Statements", "completed": false},
      {"name": "Audit Documentation", "completed": false},
      {"name": "Completion and Review", "completed": false},
      {"name": "Audit Report", "completed": false},
      {"name": "Special Audits (Banks, LLPs, NPOs, etc.)", "completed": false},
      {"name": "Audit of Banks", "completed": false},
      {"name": "Ethics and Terms of Audit Engagements", "completed": false}
    ]
  },
  {
    "paper": "Paper-6: Financial and Strategic Management",
    "marks": 100,
    'progress': 0.0,
    "sections": [
      {
        "section": "Section A: Financial Management",
        "marks": 50,
        "topics": [
          {"name": "Financial Management and Analysis through Ratios", "completed": false},
          {"name": "Financing Decisions and Cost of Capital", "completed": false},
          {"name": "Capital Investment and Dividend Decisions", "completed": false},
          {"name": "Management of Working Capital", "completed": false}
        ]
      },
      {
        "section": "Section B: Strategic Management",
        "marks": 50,
        "topics": [
          {"name": "Introduction to Strategic Management", "completed": false},
          {"name": "Strategic Analysis: External Environment", "completed": false},
          {"name": "Strategic Analysis: Internal Environment", "completed": false},
          {"name": "Strategic choices", "completed": false},
          {"name": "Strategy Implementation and Evaluation", "completed": false}
        ]
      }
    ]
  }
];


        calculateProgress();
      });
    }
  }

  Future<void> saveSyllabus() async {
    await PreferencesHelper.saveSyllabus(syllabus);
    await saveProgress(); // Save progress after saving syllabus
  }

  Future<void> saveProgress() async {
    await PreferencesHelper.saveProgress(progress);
  }

  void toggleTopic(int paperIndex, int sectionIndex, int topicIndex, {bool isSubtopic = false, int subtopicIndex = -1}) {
    setState(() {
      if (sectionIndex != -1) {
        var section = syllabus[paperIndex]['sections'][sectionIndex];
        if (isSubtopic) {
          section['topics'][topicIndex]['subtopics'][subtopicIndex]['completed'] =
              !section['topics'][topicIndex]['subtopics'][subtopicIndex]['completed'];
        } else {
          section['topics'][topicIndex]['completed'] = !section['topics'][topicIndex]['completed'];
        }
      } else {
        if (isSubtopic) {
          syllabus[paperIndex]['topics'][topicIndex]['subtopics'][subtopicIndex]['completed'] =
              !syllabus[paperIndex]['topics'][topicIndex]['subtopics'][subtopicIndex]['completed'];
        } else {
          syllabus[paperIndex]['topics'][topicIndex]['completed'] =
              !syllabus[paperIndex]['topics'][topicIndex]['completed'];
        }
      }

      calculateProgress();
      saveSyllabus();
       // Save syllabus after toggling topic
    });
  }
  
  


double calculatePaperProgress(Map paper) {
  num totalTopics = 0;
  num completedTopics = 0;

  if (paper['topics'] != null) {
    totalTopics += paper['topics'].length;
    completedTopics += paper['topics']
        .where((topic) => topic['completed'] == true)
        .length;

    for (var topic in paper['topics']) {
      if (topic['subtopics'] != null) {
        totalTopics += topic['subtopics'].length;
        completedTopics += topic['subtopics']
            .where((subtopic) => subtopic['completed'] == true)
            .length;
      }
    }
  }

  if (paper['sections'] != null) {
    for (var section in paper['sections']) {
      totalTopics += section['topics'].length;
      completedTopics += section['topics']
          .where((topic) => topic['completed'] == true)
          .length;

      for (var topic in section['topics']) {
        if (topic['subtopics'] != null) {
          totalTopics += topic['subtopics'].length;
          completedTopics += topic['subtopics']
              .where((subtopic) => subtopic['completed'] == true)
              .length;
        }
      }
    }
  }

  return totalTopics == 0 ? 0.0 : completedTopics / totalTopics;
}



  void calculateProgress() {
  num totalWeight = 0; // Total weight of all papers (should equal 1.0)
  double weightedProgress = 0; // Weighted sum of completed progress

  for (int i = 0; i < syllabus.length; i++) {
    var paper = syllabus[i];

    num paperProgress = 0;
    num totalTopics = 0;
    num completedTopics = 0;

    if (paper['topics'] != null) {
      totalTopics += paper['topics'].length;
      completedTopics += paper['topics']
          .where((topic) => topic['completed'] == true)
          .length;

      for (var topic in paper['topics']) {
        if (topic['subtopics'] != null) {
          totalTopics += topic['subtopics'].length;
          completedTopics += topic['subtopics']
              .where((subtopic) => subtopic['completed'] == true)
              .length;
        }
      }
    } else if (paper['sections'] != null) {
      for (var section in paper['sections']) {
        totalTopics += section['topics'].length;
        completedTopics += section['topics']
            .where((topic) => topic['completed'] == true)
            .length;

        for (var topic in section['topics']) {
          if (topic['subtopics'] != null) {
            totalTopics += topic['subtopics'].length;
            completedTopics += topic['subtopics']
                .where((subtopic) => subtopic['completed'] == true)
                .length;
          }
        }
      }
    }

    // Calculate progress for this paper
    paperProgress = totalTopics == 0 ? 0 : completedTopics / totalTopics;

    // Weight the progress based on paper index
    if (i < 3) {
      // First 3 papers contribute 50%
      weightedProgress += paperProgress * (0.5 / 3);
    } else {
      // Remaining papers contribute 50%
      weightedProgress += paperProgress * (0.5 / 3);
    }

    totalWeight += (i < 3 ? 0.5 / 3 : 0.5 / 3);
  }

  // Update state
  setState(() {
    progress = totalWeight == 0 ? 0 : weightedProgress;
  });
}
final List<String> messages = [
  "You’ve got this, love 💪 I’m so proud of you",
  "One step closer to CA, my smart girl 📘✨",
  "You’re the smartest and most beautiful, always 💡💗",
  "Deep breath, baby — focus and conquer 🧠📚 I’m with you",
  "So proud of how far you’ve come, meri jaan 🫶",
  "You’ve done the work, now trust yourself, love 🙌",
  "Your dreams are worth it and so are you 🌈💕",
  "Tough paper? Still not tougher than my baby 😤💘",
  "I believe in you more than anything, sweetheart 🤍",
  "You’re made for this — CA is lucky to have you ⏳💖",
  "Steady and strong — I’m holding your hand through it 🐢📈",
  "You’re doing better than you think, meri chotuu 💭💗",
  "Push through, my love — success is right there 🏁💞",
  "Even on hard days, I love you more than ever 🤝",
  "Your brain is a weapon and your heart is gold 🌟💓",
  "No exam can match your brilliance, meri jaan 🧠⚡",
  "You’re built for greatness and loved beyond words 💼❤️",
  "CA is hard, but my baby is harder 😘🔥",
  "You’ve got the brains and the beauty — dangerous combo 😏📘",
  "CA won’t stand a chance — go shine, my love 🔥",
  "No matter what the result says, I’ll always be your biggest fan 💌"
];




@override
Widget build(BuildContext context) {
  return Scaffold(
    appBar: AppBar(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      elevation: 0,
      leading: GestureDetector(
        onTap: () {
          final random = Random();
          final randomMessage = messages[random.nextInt(messages.length)];
          // Show a customized SnackBar when the logo is tapped
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                randomMessage,
                style: TextStyle(
                  fontSize: 16.0, // Adjust font size
                  fontWeight: FontWeight.bold, // Make the text bold
                  color: Colors.white, // Text color
                ),
              ),
              backgroundColor: const Color.fromARGB(255, 131, 57, 249), // Background color of SnackBar
              duration: Duration(seconds: 3), // Duration of the SnackBar
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10.0), // Rounded corners
              ),
              behavior: SnackBarBehavior.floating, // Makes the SnackBar float
              margin: EdgeInsets.all(16.0), // Adjust the margin
            ),
          );
        },
        child: Padding(
          padding: const EdgeInsets.all(8.0),
  
          child: Image.asset(
            'assets/penguin.png', // Replace with your logo path
            height: 24.0,
          ),
        ),
      ),
  title: Text('Intermediate Syllabus',style: TextStyle(
      //fontWeight: FontWeight.bold, // Makes the text bold
      fontSize: 20.0,
      fontFamily: "Roboto",// Adjust font size
      color: Theme.of(context).textTheme.titleLarge?.color,
      )),
  actions: [
    IconButton(
      icon: Icon(Icons.picture_as_pdf),
      onPressed: () async {
        final pdfUrl = 'https://resource.cdn.icai.org/74845bos60515-foundation.pdf'; // Replace with your PDF file path or URL
        
        if (await canLaunch(pdfUrl)) {
          await launch(pdfUrl);
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Could not open PDF')),
          );
        }
      },
    ),
  ],
  
),

    body: Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Progress: ${(progress * 100).toStringAsFixed(1)}%',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 10),
          Stack(
  children: [
    LayoutBuilder(
      builder: (context, constraints) {
        // Calculate the total width of the progress bar
        final progressBarWidth = constraints.maxWidth;

        return Stack(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: LinearProgressIndicator(
                value: progress,
                minHeight: 20,
                backgroundColor: Colors.grey[300],
                valueColor: AlwaysStoppedAnimation<Color>(const Color.fromARGB(255, 117, 33, 243)),
              ),
            ),
            Positioned(
              // Ensure the icon stays within the progress bar width
              left: (progress * progressBarWidth) - 15, // Center the icon
              top: -5,
              child: Icon(
                Icons.favorite,
                size: 30,
                color: const Color.fromARGB(205, 255, 0, 0),
              ),
            ),
          ],
        );
      },
    ),
  ],
),

          SizedBox(height: 20),
Expanded(
  child: ListView.builder(
    itemCount: syllabus.length + 2, // Adding 2 for the two headers
    itemBuilder: (context, index) {
      // Display the first header before the first three papers
      if (index == 0) {
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 10.0),
          child: Text(
            "GROUP I",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.grey,
            ),
            textAlign: TextAlign.center,
          ),
        );
      }

      // Display the second header before the remaining papers
      if (index == 4) {
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 10.0),
          child: Text(
            "GROUP II",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.grey,
            ),
            textAlign: TextAlign.center,
          ),
        );
      }

      // Adjust the index for the syllabus list since we're adding headers
      int paperIndex = index > 4 ? index - 2 : index - 1;

      var paper = syllabus[paperIndex];
      return Card(
        margin: EdgeInsets.symmetric(vertical: 10),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '${paper['paper']} (${paper['marks'] ?? ''} ${paper['marks'] != null ? "Marks" : ""})',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 10),
              // Progress Indicator
        LinearProgressIndicator(
          value: calculatePaperProgress(paper),
          minHeight: 8,
          backgroundColor: Colors.grey[300],
          valueColor: AlwaysStoppedAnimation<Color>(const Color.fromARGB(255, 223, 157, 246)),
        ),
        SizedBox(height: 8),
        Text(
          '${(calculatePaperProgress(paper) * 100).toStringAsFixed(1)}% Completed',
          style: TextStyle(fontSize: 14, color: Colors.grey[600]),
        ),
        SizedBox(height: 10),



              if (paper['topics'] != null)
                ...List.generate(
                  paper['topics'].length,
                  (topicIndex) {
                    var topic = paper['topics'][topicIndex];
                    return ListTile(
                      title: Text(
                        topic['name'],
                        style: TextStyle(
                          decoration: topic['completed']
                              ? TextDecoration.lineThrough
                              : null,
                        ),
                      ),
                      leading: Icon(
                        topic['completed']
                            ? Icons.check_box
                            : Icons.check_box_outline_blank,
                      ),
                      onTap: () => toggleTopic(paperIndex, -1, topicIndex),
                      trailing: topic['subtopics'] != null
                          ? Icon(Icons.arrow_drop_down)
                          : null,
                      subtitle: topic['subtopics'] != null
                          ? Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: List.generate(
                                topic['subtopics'].length,
                                (subtopicIndex) {
                                  var subtopic = topic['subtopics'][subtopicIndex];
                                  return ListTile(
                                    title: Text(
                                      subtopic['name'],
                                      style: TextStyle(
                                        decoration: subtopic['completed']
                                            ? TextDecoration.lineThrough
                                            : null,
                                      ),
                                    ),
                                    leading: Icon(
                                      subtopic['completed']
                                          ? Icons.check_box
                                          : Icons.check_box_outline_blank,
                                    ),
                                    onTap: () => toggleTopic(
                                        paperIndex, -1, topicIndex,
                                        isSubtopic: true, subtopicIndex: subtopicIndex),
                                  );
                                },
                              ),
                            )
                          : null,
                    );
                  },
                ),
              if (paper['sections'] != null)
                ...List.generate(
                  paper['sections'].length,
                  (sectionIndex) {
                    var section = paper['sections'][sectionIndex];
                    return ExpansionTile(
                      title: Text(
  section['marks'] != null && section['marks'] > 0
      ? '${section['section']} (${section['marks']} Marks)'
      : '${section['section']}',
  style: TextStyle(fontWeight: FontWeight.bold),
),

                      children: [
                        ...List.generate(
                          section['topics'].length,
                          (topicIndex) {
                            var topic = section['topics'][topicIndex];
                            return ListTile(
                              title: Text(
                                topic['name'],
                                style: TextStyle(
                                  decoration: topic['completed']
                                      ? TextDecoration.lineThrough
                                      : null,
                                ),
                              ),
                              leading: Icon(
                                topic['completed']
                                    ? Icons.check_box
                                    : Icons.check_box_outline_blank,
                              ),
                              onTap: () => toggleTopic(paperIndex, sectionIndex, topicIndex),
                              trailing: topic['subtopics'] != null
                                  ? Icon(Icons.arrow_drop_down)
                                  : null,
                              subtitle: topic['subtopics'] != null
                                  ? Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: List.generate(
                                        topic['subtopics'].length,
                                        (subtopicIndex) {
                                          var subtopic = topic['subtopics'][subtopicIndex];
                                          return ListTile(
                                            title: Text(
                                              subtopic['name'],
                                              style: TextStyle(
                                                decoration: subtopic['completed']
                                                    ? TextDecoration.lineThrough
                                                    : null,
                                              ),
                                            ),
                                            leading: Icon(
                                              subtopic['completed']
                                                  ? Icons.check_box
                                                  : Icons.check_box_outline_blank,
                                            ),
                                            onTap: () => toggleTopic(
                                                paperIndex, sectionIndex, topicIndex,
                                                isSubtopic: true, subtopicIndex: subtopicIndex),
                                          );
                                        },
                                      ),
                                    )
                                  : null,
                            );
                          },
                        ),
                      ],
                    );
                  },
                ),
            ],
          ),
        ),
      );
    },
  ),
),
        ],
      ),
    ),
  );
}
}