import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../data/models/subject_model.dart';
import '../../../data/models/test_model.dart';
import '../../widgets/custom_bottom_nav_bar.dart';
import 'test_taking_screen.dart';

/// Test Subject Details Screen matching the reference screenshot:
/// - Purple header with rounded bottom, back button (circle), subject name & semester, chat icon & notification bell with badge '1'
/// - Overlapping White Card with subject icon in a rounded box, subject name, semester, and a short summary description
/// - "About This Subject" section title and detailed description paragraph
/// - "Test your knowledge" action card with target/crosshair circular icon and descriptive text
/// - Large purple pill button "Take Test →"
/// - Bottom navigation bar with "Test" tab active
class TestSubjectDetailsScreen extends StatelessWidget {
  final SubjectModel subject;
  final IconData icon;
  final Color iconColor;
  final Color iconBgColor;

  const TestSubjectDetailsScreen({
    super.key,
    required this.subject,
    required this.icon,
    required this.iconColor,
    required this.iconBgColor,
  });

  String _getShortSummary(String name) {
    final lower = name.toLowerCase();
    if (lower.contains('cloud')) {
      return 'Learn and test your knowledge of cloud computing concepts, architectures, services and real-world applications.';
    } else if (lower.contains('ai') || lower.contains('intelligence')) {
      return 'Learn and test your knowledge of artificial intelligence fundamentals, machine learning models, neural networks and modern applications.';
    } else if (lower.contains('software')) {
      return 'Master software development lifecycles, agile practices, design patterns, testing strategies and real-world engineering workflows.';
    } else if (lower.contains('iot') || lower.contains('things')) {
      return 'Explore connected embedded systems, sensor networks, IoT protocols, hardware interfacing and smart ecosystem deployments.';
    } else {
      return 'Learn and test your comprehensive knowledge of ${name.trim()} concepts, architectures, and real-world practical applications.';
    }
  }

  String _getAboutDescription(String name) {
    final lower = name.toLowerCase();
    if (lower.contains('cloud')) {
      return 'This subject covers the fundamentals of cloud computing, cloud service models, virtualization, deployment models, security, and major cloud platforms like AWS, Azure, and Google Cloud.';
    } else if (lower.contains('ai') || lower.contains('intelligence')) {
      return 'This subject covers core AI paradigms, state-space search algorithms, supervised and unsupervised machine learning, deep neural networks, computer vision, and natural language processing pipelines.';
    } else if (lower.contains('software')) {
      return 'This subject covers modern software engineering principles, requirement analysis, architectural patterns, clean code design, automated CI/CD pipelines, and rigorous software verification methods.';
    } else if (lower.contains('iot') || lower.contains('things')) {
      return 'This subject covers IoT architecture layers, microcontrollers, wireless communication protocols (MQTT, CoAP), cloud telemetry integration, and edge computing implementations.';
    } else {
      return 'This subject covers foundational principles, core theoretical frameworks, practical application models, and standard evaluation techniques to master ${name.trim()}.';
    }
  }

  @override
  Widget build(BuildContext context) {
    final shortSummary = _getShortSummary(subject.name);
    final aboutDescription = _getAboutDescription(subject.name);

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      bottomNavigationBar: CustomBottomNavBar(
        currentIndex: 3, // Test tab active (orange highlight)
        onTap: (index) {
          // Pop back to main navigation when user taps another tab
          Navigator.of(context).pop();
        },
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Top Header Section (Purple background)
            _buildHeader(context),

            // Main Content Body with overlapping subject card
            Transform.translate(
              offset: const Offset(0, -32),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // ── 1. Overlapping White Card ────────────────────────
                    _buildSubjectSummaryCard(shortSummary),

                    const SizedBox(height: 28),

                    // ── 2. About This Subject Section ────────────────────
                    Text(
                      'About This Subject',
                      style: GoogleFonts.inter(
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        color: const Color(0xFF0F172A),
                        letterSpacing: -0.3,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      aboutDescription,
                      style: GoogleFonts.inter(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w400,
                        color: const Color(0xFF475569),
                        height: 1.55,
                      ),
                    ),

                    const SizedBox(height: 24),

                    // ── 3. "Test your knowledge" Card ────────────────────
                    _buildTestKnowledgeCard(),

                    const SizedBox(height: 28),

                    // ── 4. "Take Test →" Button ──────────────────────────
                    _buildTakeTestButton(context),

                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ── Header Widget ──────────────────────────────────────────────────────────
  Widget _buildHeader(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        color: Color(0xFF703BF7), // Exact vibrant purple tone from screenshot
        borderRadius: BorderRadius.vertical(
          bottom: Radius.circular(32),
        ),
      ),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 52),
          child: Row(
            children: [
              // Circular Back Arrow Button
              GestureDetector(
                onTap: () => Navigator.of(context).pop(),
                child: Container(
                  width: 42,
                  height: 42,
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.20),
                    shape: BoxShape.circle,
                  ),
                  child: const Center(
                    child: Icon(
                      Icons.arrow_back,
                      color: Colors.white,
                      size: 22,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 14),

              // Title and Semester Subtitle
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      subject.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.inter(
                        fontSize: 21,
                        fontWeight: FontWeight.w800,
                        color: Colors.white,
                        letterSpacing: -0.4,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      'Semester ${subject.semester}',
                      style: GoogleFonts.inter(
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        color: Colors.white.withValues(alpha: 0.85),
                      ),
                    ),
                  ],
                ),
              ),

              // Top Right Action Icons (Chat Bubble + Bell with Badge '1')
              _buildChatButton(),
              const SizedBox(width: 10),
              _buildBellButton(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildChatButton() {
    return Container(
      width: 42,
      height: 42,
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.20),
        shape: BoxShape.circle,
      ),
      child: Center(
        child: Icon(
          Icons.chat_bubble_outline_rounded,
          color: Colors.white.withValues(alpha: 0.95),
          size: 20,
        ),
      ),
    );
  }

  Widget _buildBellButton() {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          width: 42,
          height: 42,
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.20),
            shape: BoxShape.circle,
          ),
          child: Center(
            child: Icon(
              Icons.notifications_none_rounded,
              color: Colors.white.withValues(alpha: 0.95),
              size: 22,
            ),
          ),
        ),
        // Red notification badge "1"
        Positioned(
          top: -2,
          right: -2,
          child: Container(
            padding: const EdgeInsets.all(4),
            decoration: const BoxDecoration(
              color: Color(0xFFEF4444),
              shape: BoxShape.circle,
            ),
            constraints: const BoxConstraints(
              minWidth: 16,
              minHeight: 16,
            ),
            child: Center(
              child: Text(
                '1',
                style: GoogleFonts.inter(
                  color: Colors.white,
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                  height: 1.0,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  // ── Subject Summary Overlapping White Card ─────────────────────────────────
  Widget _buildSubjectSummaryCard(String summary) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Icon and Subject Info row
          Row(
            children: [
              Container(
                width: 58,
                height: 58,
                decoration: BoxDecoration(
                  color: const Color(0xFFF1EBFD), // Light lavender tint
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Center(
                  child: Icon(
                    icon,
                    color: const Color(0xFF703BF7),
                    size: 30,
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      subject.name,
                      style: GoogleFonts.inter(
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        color: const Color(0xFF0F172A),
                        letterSpacing: -0.3,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      'Semester ${subject.semester}',
                      style: GoogleFonts.inter(
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        color: const Color(0xFF64748B),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 18),

          // Short summary paragraph
          Text(
            summary,
            style: GoogleFonts.inter(
              fontSize: 13.5,
              fontWeight: FontWeight.w400,
              color: const Color(0xFF475569),
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }

  // ── "Test your knowledge" Card ─────────────────────────────────────────────
  Widget _buildTestKnowledgeCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 18),
      decoration: BoxDecoration(
        color: const Color(0xFFF7F5FE), // Soft light violet background
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Circle target icon inside container
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: const Color(0xFFEDE7FD),
              borderRadius: BorderRadius.circular(14),
            ),
            child: const Center(
              child: Icon(
                Icons.adjust_rounded, // Concentric circle/target icon
                color: Color(0xFF703BF7),
                size: 24,
              ),
            ),
          ),
          const SizedBox(width: 14),

          // Texts
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Test your knowledge',
                  style: GoogleFonts.inter(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: const Color(0xFF703BF7), // Purple title
                    letterSpacing: -0.2,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Attempt the subject tests to evaluate your understanding and improve your score.',
                  style: GoogleFonts.inter(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w400,
                    color: const Color(0xFF64748B),
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ── "Take Test →" Button ───────────────────────────────────────────────────
  Widget _buildTakeTestButton(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 56,
      decoration: BoxDecoration(
        color: const Color(0xFF703BF7), // Matching reference purple
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF703BF7).withValues(alpha: 0.35),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: () {
            // Generate test dynamically based on the subject
            final test = _createTestForSubject(subject);

            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => TestTakingScreen(
                  subject: subject,
                  test: test,
                ),
              ),
            );
          },
          child: Center(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Take Test',
                  style: GoogleFonts.inter(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                    letterSpacing: -0.2,
                  ),
                ),
                const SizedBox(width: 8),
                const Icon(
                  Icons.arrow_forward_rounded,
                  color: Colors.white,
                  size: 20,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Dynamic test generator based on subject name and semester
TestModel _createTestForSubject(SubjectModel subject) {
  final name = subject.name.toLowerCase();

  List<TestQuestionModel> questions;

  if (name.contains('cloud')) {
    questions = const [
      TestQuestionModel(
        id: 'cc_1',
        questionText: 'What is the primary characteristic of cloud computing on-demand self-service?',
        options: [
          'Requires human intervention from the service provider for each request',
          'Users can provision computing capabilities automatically without human interaction',
          'Services are only accessible during business hours',
          'Hardware must be physically set up by the client',
        ],
        correctOptionIndex: 1,
      ),
      TestQuestionModel(
        id: 'cc_2',
        questionText: 'Which cloud deployment model is shared by several organizations with common concerns?',
        options: [
          'Public Cloud',
          'Private Cloud',
          'Community Cloud',
          'Hybrid Cloud',
        ],
        correctOptionIndex: 2,
      ),
      TestQuestionModel(
        id: 'cc_3',
        questionText: 'Which of the following is a key advantage of cloud computing?',
        options: [
          'Higher hardware maintenance',
          'Scalability and flexibility',
          'Increased physical storage cost',
          'Limited accessibility',
        ],
        correctOptionIndex: 1,
      ),
      TestQuestionModel(
        id: 'cc_4',
        questionText: 'In the cloud shared responsibility model, who is primarily responsible for securing customer data in SaaS?',
        options: [
          'The Cloud Provider only',
          'The Customer only',
          'Shared between Provider and Customer',
          'The Internet Service Provider',
        ],
        correctOptionIndex: 1,
      ),
      TestQuestionModel(
        id: 'cc_5',
        questionText: 'Which cloud service model provides virtualized computing resources over the internet, like EC2 or Azure VMs?',
        options: [
          'Software as a Service (SaaS)',
          'Platform as a Service (PaaS)',
          'Infrastructure as a Service (IaaS)',
          'Function as a Service (FaaS)',
        ],
        correctOptionIndex: 2,
      ),
    ];
  } else if (name.contains('ai') || name.contains('intelligence')) {
    questions = const [
      TestQuestionModel(
        id: 'ai_1',
        questionText: 'Which type of learning algorithm is trained on labeled dataset?',
        options: [
          'Supervised Learning',
          'Unsupervised Learning',
          'Reinforcement Learning',
          'Heuristic Learning',
        ],
        correctOptionIndex: 0,
      ),
      TestQuestionModel(
        id: 'ai_2',
        questionText: 'Which activation function is widely used to introduce non-linearity in deep neural networks?',
        options: [
          'Identity Function',
          'ReLU (Rectified Linear Unit)',
          'Step Function',
          'Linear Regression',
        ],
        correctOptionIndex: 1,
      ),
      TestQuestionModel(
        id: 'ai_3',
        questionText: 'What search algorithm guarantees the shortest path in an unweighted graph?',
        options: [
          'Depth-First Search',
          'Breadth-First Search',
          'Greedy Best-First Search',
          'Hill Climbing',
        ],
        correctOptionIndex: 1,
      ),
      TestQuestionModel(
        id: 'ai_4',
        questionText: 'Overfitting in machine learning models can be effectively mitigated by using:',
        options: [
          'Increasing model complexity',
          'Regularization techniques',
          'Removing validation sets',
          'Training on less diverse data',
        ],
        correctOptionIndex: 1,
      ),
    ];
  } else if (name.contains('software')) {
    questions = const [
      TestQuestionModel(
        id: 'se_1',
        questionText: 'Which Agile ceremony is held at the end of a sprint to reflect and inspect team performance?',
        options: [
          'Sprint Planning',
          'Daily Standup',
          'Sprint Retrospective',
          'Backlog Refinement',
        ],
        correctOptionIndex: 2,
      ),
      TestQuestionModel(
        id: 'se_2',
        questionText: 'Which design pattern ensures that a class has only one instance and provides global access to it?',
        options: [
          'Factory Pattern',
          'Observer Pattern',
          'Singleton Pattern',
          'Strategy Pattern',
        ],
        correctOptionIndex: 2,
      ),
      TestQuestionModel(
        id: 'se_3',
        questionText: 'Unit testing primarily focuses on testing:',
        options: [
          'Individual functions and isolated components',
          'Complete integrated systems end-to-end',
          'User acceptance requirements',
          'Server network infrastructure',
        ],
        correctOptionIndex: 0,
      ),
      TestQuestionModel(
        id: 'se_4',
        questionText: 'What does CI/CD stand for in modern DevOps workflows?',
        options: [
          'Continuous Integration and Continuous Deployment',
          'Code Inspection and Component Delivery',
          'Centralized Interface and Controlled Distribution',
          'Cloud Infrastructure and Cloud Database',
        ],
        correctOptionIndex: 0,
      ),
      TestQuestionModel(
        id: 'se_5',
        questionText: 'In Git version control, which command creates and switches to a new branch?',
        options: [
          'git merge -b',
          'git checkout -b <branch-name>',
          'git commit -a',
          'git pull --branch',
        ],
        correctOptionIndex: 1,
      ),
    ];
  } else {
    questions = [
      TestQuestionModel(
        id: 'gen_1',
        questionText: 'Which principle is most essential when studying core concepts in ${subject.name}?',
        options: [
          'Theoretical understanding with practical application',
          'Memorization without conceptual comprehension',
          'Ignoring foundational architectural models',
          'Only focusing on legacy implementations',
        ],
        correctOptionIndex: 0,
      ),
      TestQuestionModel(
        id: 'gen_2',
        questionText: 'What is a recommended strategy to evaluate knowledge in ${subject.name}?',
        options: [
          'Attempting regular assessment tests and review problems',
          'Skipping revision exercises',
          'Relying solely on external guesses',
          'Avoiding standardized benchmarks',
        ],
        correctOptionIndex: 0,
      ),
      TestQuestionModel(
        id: 'gen_3',
        questionText: 'Which factor is most critical for long-term retention of ${subject.name} material?',
        options: [
          'Spaced repetition and active problem solving',
          'Cramming right before exams',
          'Skipping conceptual doubts',
          'Reading without practice questions',
        ],
        correctOptionIndex: 0,
      ),
      TestQuestionModel(
        id: 'gen_4',
        questionText: 'In professional industry practice, ${subject.name} is predominantly applied to:',
        options: [
          'Solve complex real-world domain challenges efficiently',
          'Replace all human collaboration',
          'Work only in theoretical non-production environments',
          'Avoid following industry design specifications',
        ],
        correctOptionIndex: 0,
      ),
      TestQuestionModel(
        id: 'gen_5',
        questionText: 'When optimizing performance in ${subject.name}, developers primarily analyze:',
        options: [
          'Execution latency, resource utilization, and reliability',
          'Screen brightness settings',
          'Number of comments in documentation',
          'File naming length only',
        ],
        correctOptionIndex: 0,
      ),
    ];
  }

  return TestModel(
    id: 'test_${subject.id}_1',
    title: '${subject.name} Test 1',
    subjectId: subject.id,
    subjectName: subject.name,
    semester: subject.semester > 0 ? subject.semester : 6,
    durationMinutes: 30,
    questions: questions,
  );
}
