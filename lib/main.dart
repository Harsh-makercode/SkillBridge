import 'package:flutter/material.dart';
import 'services/serverpod_service.dart';
void main() {
  runApp(const SkillBridgeApp());
}

// ----------------------------- THEME ---------------------------------

const Color primary = Color(0xFF7C8CFF);
const Color background = Color(0xFF0B1020);
const Color darkText = Color(0xFFEAF0FF);
const Color lightBlue = Color(0xFF283454);
const Color accent = Color(0xFFB18CFF);
const Color surfaceDark = Color(0xFF151D32);
const Color mutedText = Color(0xFFAAB5D0);

class SkillBridgeApp extends StatelessWidget {
  const SkillBridgeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SkillBridge',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: background,
        colorScheme: ColorScheme.fromSeed(
          brightness: Brightness.dark,
          seedColor: primary,
          primary: primary,
          secondary: accent,
          surface: surfaceDark,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.transparent,
          foregroundColor: darkText,
          elevation: 0,
          centerTitle: false,
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: const Color(0xFF1B2540),
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide.none,
          ),
        ),
        textTheme: ThemeData.dark()
            .textTheme
            .apply(bodyColor: darkText, displayColor: darkText),
        cardTheme: CardThemeData(
          color: surfaceDark,
          elevation: 2,
          shadowColor: Colors.black.withValues(alpha: 0.25),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
        ),
      ),
      home: const WelcomeScreen(),
    );
  }
}

// ----------------------------- SAMPLE DATA ----------------------------

class Student {
  Student({
    required this.name,
    required this.email,
    this.college = 'MITS Gwalior',
    this.bio = 'Learning, building and growing every day.',
    List<String>? skills,
  }) : skills = List<String>.from(skills ?? ['C++', 'Flutter']);

  String name;
  String email;
  String college;
  String bio;
  List<String> skills;
}

class Project {
  Project({
    required this.title,
    required this.description,
    required this.category,
    required this.skills,
    required this.level,
  });

  final String title;
  final String description;
  final String category;
  final List<String> skills;
  final String level;
  bool saved = false;
}

final List<Project> projects = [
  Project(
    title: 'Smart Attendance System',
    description:
        'Build an attendance application that helps institutions manage student attendance digitally.',
    category: 'App Development',
    skills: ['Flutter', 'Firebase', 'Dart'],
    level: 'Beginner',
  ),
  Project(
    title: 'AI Crop Disease Detection',
    description:
        'Create a machine-learning model that identifies crop diseases from leaf images.',
    category: 'AI & ML',
    skills: ['Python', 'Machine Learning', 'OpenCV'],
    level: 'Intermediate',
  ),
  Project(
    title: 'Personal Portfolio Website',
    description:
        'Design a responsive portfolio to showcase your projects, skills and achievements.',
    category: 'Web Development',
    skills: ['HTML', 'CSS', 'JavaScript'],
    level: 'Beginner',
  ),
  Project(
    title: 'Expense Tracker',
    description:
        'Create an application to record expenses, set budgets and view monthly summaries.',
    category: 'App Development',
    skills: ['Flutter', 'Dart', 'UI Design'],
    level: 'Beginner',
  ),
  Project(
    title: 'Campus Connect',
    description:
        'Build a platform where students can share events, collaborate and discover communities.',
    category: 'Web Development',
    skills: ['React', 'Node.js', 'MongoDB'],
    level: 'Intermediate',
  ),
];

final List<Map<String, dynamic>> people = [
  {
    'name': 'Aarav Sharma',
    'course': 'Computer Science Student',
    'college': 'MITS Gwalior',
    'skills': ['C++', 'DSA', 'Flutter'],
    'status': 'none',
    'initials': 'AS',
  },
  {
    'name': 'Priya Verma',
    'course': 'AI & ML Enthusiast',
    'college': 'MITS Gwalior',
    'skills': ['Python', 'Machine Learning', 'SQL'],
    'status': 'none',
    'initials': 'PV',
  },
  {
    'name': 'Rohan Gupta',
    'course': 'Web Developer',
    'college': 'Engineering Student',
    'skills': ['HTML', 'CSS', 'JavaScript'],
    'status': 'none',
    'initials': 'RG',
  },
  {
    'name': 'Ananya Singh',
    'course': 'UI/UX Designer',
    'college': 'Design Community',
    'skills': ['Figma', 'UI Design', 'Prototyping'],
    'status': 'none',
    'initials': 'AS',
  },
];

final List<Map<String, dynamic>> incomingRequests = [
  {
    'name': 'Meera Patel',
    'course': 'Computer Science Student',
    'college': 'MITS Gwalior',
    'initials': 'MP',
    'status': 'pending',
  },
];

// Remembers the name entered at signup (email -> name) for this session.
final Map<String, String> registeredNames = {};

final Map<String, List<String>> skillGroups = {
  'Programming': ['C', 'C++', 'Python', 'Java', 'JavaScript', 'Dart'],
  'Development': ['HTML', 'CSS', 'Flutter', 'React', 'Node.js', 'Firebase'],
  'Core CS': ['DSA', 'DBMS', 'Operating Systems', 'Computer Networks'],
  'Other': ['Communication', 'Teamwork', 'Leadership', 'UI Design'],
};

final List<Map<String, dynamic>> careers = [
  {
    'title': 'Flutter Developer',
    'subtitle': 'Build Android and iOS applications',
    'icon': Icons.phone_android_rounded,
    'color': primary,
    'skills': ['Dart', 'Flutter', 'Firebase', 'REST APIs'],
    'steps': [
      'Learn Dart programming fundamentals',
      'Understand widgets and layouts',
      'Build responsive Flutter screens',
      'Connect apps with APIs and Firebase',
      'Publish 2–3 projects in your portfolio',
    ],
  },
  {
    'title': 'Frontend Developer',
    'subtitle': 'Create modern websites and interfaces',
    'icon': Icons.web_rounded,
    'color': accent,
    'skills': ['HTML', 'CSS', 'JavaScript', 'React'],
    'steps': [
      'Learn HTML and semantic structure',
      'Practice CSS and responsive design',
      'Master JavaScript fundamentals',
      'Learn React and component-based design',
      'Build and deploy portfolio projects',
    ],
  },
  {
    'title': 'Data Scientist',
    'subtitle': 'Find insights from data',
    'icon': Icons.insights_rounded,
    'color': const Color(0xFF0F9D8A),
    'skills': ['Python', 'Statistics', 'SQL', 'Machine Learning'],
    'steps': [
      'Learn Python and data structures',
      'Study statistics and probability',
      'Practice NumPy, Pandas and visualisation',
      'Learn machine learning algorithms',
      'Complete real-world data projects',
    ],
  },
  {
    'title': 'Cybersecurity Analyst',
    'subtitle': 'Help protect systems and networks',
    'icon': Icons.security_rounded,
    'color': const Color(0xFFE58A27),
    'skills': ['Networking', 'Linux', 'Security Basics', 'Python'],
    'steps': [
      'Understand computer networks',
      'Learn Linux and command-line tools',
      'Study security fundamentals',
      'Practice in legal training labs',
      'Document projects and certifications',
    ],
  },
];

// ----------------------------- COMMON UI ------------------------------

Widget gradientBackground({required Widget child}) {
  return Container(
    decoration: const BoxDecoration(
      gradient: LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          Color(0xFF0B1020),
          Color(0xFF111A30),
          Color(0xFF17152F),
        ],
      ),
    ),
    child: child,
  );
}

Widget sectionTitle(String title, {String? action, VoidCallback? onTap}) {
  return Padding(
    padding: const EdgeInsets.only(bottom: 12, top: 8),
    child: Row(
      children: [
        Expanded(
          child: Text(
            title,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w800,
              color: darkText,
            ),
          ),
        ),
        if (action != null) TextButton(onPressed: onTap, child: Text(action)),
      ],
    ),
  );
}

Widget primaryButton({
  required String text,
  required VoidCallback onPressed,
  IconData? icon,
  bool isLoading = false,
}) {
  return SizedBox(
    width: double.infinity,
    height: 52,
    child: FilledButton.icon(
      onPressed: isLoading ? null : onPressed,
      icon: isLoading
          ? const SizedBox(
              width: 20,
              height: 20,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                color: Colors.white,
              ),
            )
          : icon == null
              ? const SizedBox.shrink()
              : Icon(icon),
      label: Text(
        isLoading ? 'Please wait...' : text,
        style: const TextStyle(fontWeight: FontWeight.w700),
      ),
      style: FilledButton.styleFrom(
        backgroundColor: primary,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15),
        ),
      ),
    ),
  );
}

Widget tag(String text, {Color color = lightBlue}) {
  return Container(
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
    decoration: BoxDecoration(
      color: color,
      borderRadius: BorderRadius.circular(30),
    ),
    child: Text(
      text,
      style: const TextStyle(
        color: darkText,
        fontSize: 11,
        fontWeight: FontWeight.w700,
      ),
    ),
  );
}

Widget pageHeading(String title, String subtitle) {
  return Padding(
    padding: const EdgeInsets.fromLTRB(20, 20, 20, 12),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title,
            style: const TextStyle(
                fontSize: 26, fontWeight: FontWeight.w900, color: darkText)),
        const SizedBox(height: 5),
        Text(subtitle, style: const TextStyle(color: mutedText)),
      ],
    ),
  );
}

// ----------------------------- WELCOME ---------------------------------

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF080D1B), Color(0xFF17264A), Color(0xFF39265F)],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(26, 28, 26, 30),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Spacer(),
                Center(
                  child: Container(
                    height: 112,
                    width: 112,
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.10),
                      borderRadius: BorderRadius.circular(32),
                      border: Border.all(color: Colors.white24),
                      boxShadow: [
                        BoxShadow(
                          color: primary.withValues(alpha: 0.25),
                          blurRadius: 35,
                          spreadRadius: 2,
                        ),
                      ],
                    ),
                    child: const Icon(Icons.hub_rounded,
                        size: 62, color: Color(0xFFB9C4FF)),
                  ),
                ),
                const SizedBox(height: 30),
                const Center(
                  child: Text(
                    'SkillBridge',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 36,
                      fontWeight: FontWeight.w900,
                      letterSpacing: -0.8,
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                const Center(
                  child: Text(
                    'Connect. Build. Grow.',
                    style: TextStyle(
                      color: Color(0xFFC4CBE3),
                      fontSize: 16,
                      letterSpacing: 1.1,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                const SizedBox(height: 35),
                const Text(
                  'Your student journey,\nwith more possibilities.',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 29,
                    height: 1.22,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 14),
                const Text(
                  'Meet students, share ideas, discover projects, build skills and explore career paths — all in one place.',
                  style: TextStyle(
                    color: Color(0xFFB9C3DE),
                    fontSize: 15,
                    height: 1.55,
                  ),
                ),
                const Spacer(),
                SizedBox(
                  width: double.infinity,
                  height: 55,
                  child: FilledButton(
                    onPressed: () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const AuthScreen()),
                    ),
                    style: FilledButton.styleFrom(
                      backgroundColor: const Color(0xFF8795FF),
                      foregroundColor: const Color(0xFF10172D),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(17),
                      ),
                    ),
                    child: const Text('Get Started',
                        style: TextStyle(
                            fontSize: 16, fontWeight: FontWeight.w900)),
                  ),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: OutlinedButton(
                    onPressed: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>
                            const AuthScreen(startWithSignup: true),
                      ),
                    ),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.white,
                      side: const BorderSide(color: Color(0xFF7886B4)),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(17),
                      ),
                    ),
                    child: const Text('Create Account',
                        style: TextStyle(fontWeight: FontWeight.w800)),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ----------------------------- AUTH ------------------------------------

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key, this.startWithSignup = false});
  final bool startWithSignup;

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  late bool isLogin;
  bool obscurePassword = true;
  bool isSubmitting = false;
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  @override
  void initState() {
    super.initState();
    isLogin = !widget.startWithSignup;
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  

Future<void> submit() async {
    if (isSubmitting) return;

    final email = emailController.text.trim();
    final password = passwordController.text;
    final name = nameController.text.trim();

    // Validate required fields before starting the request.
    if (email.isEmpty || password.isEmpty || (!isLogin && name.isEmpty)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please fill all required fields.'),
        ),
      );
      return;
    }

    if (!email.contains('@') || password.length < 8) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Enter a valid email and password (minimum 8 characters).',
          ),
        ),
      );
      return;
    }

    setState(() {
      isSubmitting = true;
    });

    try {
      // Initialize the Serverpod session.
      await ServerpodService.initialize();

      if (isLogin) {
        // Email + password login.
        await ServerpodService.login(
          email: email,
          password: password,
        );
      } else {
        // Start email registration and request an OTP.
        final requestId = await ServerpodService.startRegistration(
          email: email,
        );

        if (!mounted) return;

        final codeController = TextEditingController();

        final code = await showDialog<String>(
          context: context,
          barrierDismissible: false,
          builder: (dialogContext) {
            return AlertDialog(
              title: const Text('Verify your email'),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text('Enter the verification code sent to $email.'),
                  const SizedBox(height: 16),
                  TextField(
                    controller: codeController,
                    keyboardType: TextInputType.text,
                    decoration: const InputDecoration(
                      hintText: 'Verification code',
                    ),
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(dialogContext),
                  child: const Text('Cancel'),
                ),
                ElevatedButton(
                  onPressed: () {
                    Navigator.pop(
                      dialogContext,
                      codeController.text.trim(),
                    );
                  },
                  child: const Text('Verify'),
                ),
              ],
            );
          },
        );

        codeController.dispose();

        // Cancelled or empty OTP: leave submit through finally.
        if (code == null || code.isEmpty) return;

        final registrationToken =
            await ServerpodService.verifyRegistrationCode(
          accountRequestId: requestId,
          verificationCode: code,
        );

        await ServerpodService.finishRegistration(
          registrationToken: registrationToken,
          password: password,
        );

        // Keep the signup name for later login during this app session.
        registeredNames[email] = name;
      }

      if (!mounted) return;

      final student = Student(
        name: isLogin
            ? (registeredNames[email] ?? email.split('@').first)
            : name,
        email: email,
      );

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => MainScreen(student: student),
        ),
      );
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Authentication failed: $e'),
        ),
      );
    } finally {
      // Always restore the button after success, failure, or OTP cancellation.
      if (mounted) {
        setState(() {
          isSubmitting = false;
        });
      }
    }
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF090E1D), Color(0xFF18264A), Color(0xFF35265D)],
          ),
        ),
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(
                children: [
                  Container(
                    height: 76,
                    width: 76,
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.16),
                      borderRadius: BorderRadius.circular(24),
                      border: Border.all(color: Colors.white24),
                    ),
                    child: const Icon(Icons.hub_rounded,
                        color: Colors.white, size: 42),
                  ),
                  const SizedBox(height: 18),
                  const Text(
                    'SkillBridge',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 32,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    'Connect • Build • Grow',
                    style: TextStyle(color: Colors.white70, fontSize: 15),
                  ),
                  const SizedBox(height: 30),
                  Container(
                    padding: const EdgeInsets.all(22),
                    decoration: BoxDecoration(
                      color: surfaceDark,
                      borderRadius: BorderRadius.circular(26),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.18),
                          blurRadius: 28,
                          offset: const Offset(0, 12),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          isLogin ? 'Welcome back!' : 'Create your account',
                          style: const TextStyle(
                              fontSize: 23,
                              fontWeight: FontWeight.w900,
                              color: darkText),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          isLogin
                              ? 'Log in and continue your journey.'
                              : 'Join a community of student builders.',
                          style: const TextStyle(color: mutedText),
                        ),
                        const SizedBox(height: 22),
                        if (!isLogin) ...[
                          const Text('Your name',
                              style: TextStyle(fontWeight: FontWeight.w700)),
                          const SizedBox(height: 8),
                          TextField(
                            controller: nameController,
                            textCapitalization: TextCapitalization.words,
                            decoration: const InputDecoration(
                              hintText: 'Enter your name',
                              prefixIcon: Icon(Icons.person_outline),
                            ),
                          ),
                          const SizedBox(height: 16),
                        ],
                        const Text('Email address',
                            style: TextStyle(fontWeight: FontWeight.w700)),
                        const SizedBox(height: 8),
                        TextField(
                          controller: emailController,
                          keyboardType: TextInputType.emailAddress,
                          decoration: const InputDecoration(
                            hintText: 'you@example.com',
                            prefixIcon: Icon(Icons.mail_outline),
                          ),
                        ),
                        const SizedBox(height: 16),
                        const Text('Password',
                            style: TextStyle(fontWeight: FontWeight.w700)),
                        const SizedBox(height: 8),
                        TextField(
                          controller: passwordController,
                          obscureText: obscurePassword,
                          decoration: InputDecoration(
                            hintText: 'At least 6 characters',
                            prefixIcon: const Icon(Icons.lock_outline),
                            suffixIcon: IconButton(
                              onPressed: isSubmitting
                                  ? null
                                  : () => setState(
                                        () => obscurePassword = !obscurePassword),
                              icon: Icon(obscurePassword
                                  ? Icons.visibility_outlined
                                  : Icons.visibility_off_outlined),
                            ),
                          ),
                        ),
                        const SizedBox(height: 22),
                        primaryButton(
                          text: isLogin ? 'Login' : 'Create account',
                          onPressed: submit,
                          icon: Icons.arrow_forward_rounded,
                          isLoading: isSubmitting,
                        ),
                        const SizedBox(height: 12),
                        Center(
                          child: TextButton(
                            onPressed: isSubmitting
                                ? null
                                : () => setState(() => isLogin = !isLogin),
                            child: Text(isLogin
                                ? "Don't have an account? Sign up"
                                : 'Already have an account? Login'),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    'A space to discover your potential.',
                    style: TextStyle(color: Colors.white70),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ----------------------------- MAIN NAVIGATION ------------------------

class MainScreen extends StatefulWidget {
  const MainScreen({super.key, required this.student});
  final Student student;

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final pages = [
      HomeTab(
        student: widget.student,
        onNavigate: (i) => setState(() => selectedIndex = i),
      ),
      const ConnectTab(),
      const ProjectsTab(),
      SkillsTab(student: widget.student),
      const CareerTab(),
      ProfileTab(student: widget.student),
    ];

    return Scaffold(
      body: gradientBackground(
        child: SafeArea(
          child: IndexedStack(index: selectedIndex, children: pages),
        ),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: selectedIndex,
        onDestinationSelected: (index) =>
            setState(() => selectedIndex = index),
        backgroundColor: const Color(0xFF111A30),
        indicatorColor: const Color(0xFF303B64),
        elevation: 8,
        height: 70,
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
        destinations: const [
          NavigationDestination(
              icon: Icon(Icons.home_outlined),
              selectedIcon: Icon(Icons.home_rounded),
              label: 'Home'),
          NavigationDestination(
              icon: Icon(Icons.people_outline),
              selectedIcon: Icon(Icons.people_rounded),
              label: 'Connect'),
          NavigationDestination(
              icon: Icon(Icons.rocket_launch_outlined),
              selectedIcon: Icon(Icons.rocket_launch_rounded),
              label: 'Projects'),
          NavigationDestination(
              icon: Icon(Icons.auto_awesome_outlined),
              selectedIcon: Icon(Icons.auto_awesome),
              label: 'Skills'),
          NavigationDestination(
              icon: Icon(Icons.trending_up_outlined),
              selectedIcon: Icon(Icons.trending_up),
              label: 'Career'),
          NavigationDestination(
              icon: Icon(Icons.person_outline),
              selectedIcon: Icon(Icons.person),
              label: 'Profile'),
        ],
      ),
    );
  }
}

// ----------------------------- HOME ------------------------------------

class HomeTab extends StatefulWidget {
  const HomeTab({super.key, required this.student, required this.onNavigate});
  final Student student;
  final ValueChanged<int> onNavigate;

  @override
  State<HomeTab> createState() => _HomeTabState();
}

class _HomeTabState extends State<HomeTab> {
  @override
  Widget build(BuildContext context) {
    final firstName = widget.student.name.trim().isEmpty
        ? 'there'
        : widget.student.name.trim().split(' ').first;

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Hello, $firstName 👋',
                        style: const TextStyle(
                            fontSize: 25,
                            fontWeight: FontWeight.w900,
                            color: darkText)),
                    const SizedBox(height: 4),
                    const Text('Ready to level up your skills?',
                        style: TextStyle(color: mutedText)),
                  ],
                ),
              ),
              CircleAvatar(
                radius: 25,
                backgroundColor: primary,
                child: Text(
                  widget.student.name.isEmpty
                      ? 'S'
                      : widget.student.name[0].toUpperCase(),
                  style: const TextStyle(
                      color: Colors.white, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
          const SizedBox(height: 22),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24),
              gradient: const LinearGradient(
                colors: [Color(0xFF354A9B), Color(0xFF6545A5)],
              ),
              boxShadow: [
                BoxShadow(
                    color: primary.withValues(alpha: 0.22),
                    blurRadius: 18,
                    offset: const Offset(0, 8))
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('YOUR NEXT BIG STEP STARTS HERE',
                    style: TextStyle(
                        color: Colors.white70,
                        fontSize: 10,
                        letterSpacing: 1.2,
                        fontWeight: FontWeight.w800)),
                const SizedBox(height: 10),
                const Text('Turn your skills\ninto opportunities.',
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 25,
                        height: 1.2,
                        fontWeight: FontWeight.w900)),
                const SizedBox(height: 16),
                FilledButton(
                  onPressed: () => widget.onNavigate(2),
                  style: FilledButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: primary),
                  child: const Text('Explore projects'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 22),
          Row(
            children: [
              _statCard(
                  'Connections',
                  '${people.where((p) => p['status'] == 'connected').length}',
                  Icons.people_alt_outlined),
              const SizedBox(width: 10),
              _statCard('Projects', '${projects.length}',
                  Icons.rocket_launch_outlined),
              const SizedBox(width: 10),
              _statCard(
                  'My skills', '${widget.student.skills.length}', Icons.bolt),
            ],
          ),
          const SizedBox(height: 18),
          sectionTitle('Find your people',
              action: 'See all', onTap: () => widget.onNavigate(1)),
          ...people.take(2).map((person) => _homeFriendCard(person)),
          const SizedBox(height: 10),
          sectionTitle('Explore SkillBridge'),
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: 1.45,
            children: [
              _quickCard('Connect with students', Icons.people_alt_rounded,
                  const Color(0xFFE6E9FF), () => widget.onNavigate(1)),
              _quickCard('Discover projects', Icons.rocket_launch_rounded,
                  const Color(0xFFF0E8FF), () => widget.onNavigate(2)),
              _quickCard('Build your skills', Icons.auto_awesome_rounded,
                  const Color(0xFFE3F6F3), () => widget.onNavigate(3)),
              _quickCard('Plan your career', Icons.trending_up_rounded,
                  const Color(0xFFFFF0DF), () => widget.onNavigate(4)),
            ],
          ),
          sectionTitle('Recommended projects',
              action: 'View all', onTap: () => widget.onNavigate(2)),
          ...projects.take(2).map((project) => ProjectTile(
                project: project,
                onChanged: () => setState(() {}),
              )),
        ],
      ),
    );
  }

  Widget _homeFriendCard(Map<String, dynamic> person) {
    final status = person['status'] as String;
    return Card(
      margin: const EdgeInsets.only(bottom: 9),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 11),
        child: Row(
          children: [
            CircleAvatar(
              backgroundColor: lightBlue,
              child: Text(person['initials'].toString(),
                  style: const TextStyle(
                      color: primary, fontWeight: FontWeight.w900)),
            ),
            const SizedBox(width: 11),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(person['name'].toString(),
                      style: const TextStyle(
                          color: darkText, fontWeight: FontWeight.w800)),
                  Text(person['course'].toString(),
                      style: const TextStyle(color: mutedText, fontSize: 11)),
                ],
              ),
            ),
            OutlinedButton(
              onPressed: status == 'none'
                  ? () => setState(() => person['status'] = 'pending')
                  : null,
              child: Text(status == 'pending'
                  ? 'Pending'
                  : status == 'connected'
                      ? 'Connected'
                      : 'Connect'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _statCard(String label, String value, IconData icon) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 8),
        decoration: BoxDecoration(
          color: surfaceDark,
          borderRadius: BorderRadius.circular(17),
        ),
        child: Column(
          children: [
            Icon(icon, color: primary),
            const SizedBox(height: 7),
            Text(value,
                style: const TextStyle(
                    color: darkText,
                    fontWeight: FontWeight.w900,
                    fontSize: 20)),
            Text(label,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 10, color: mutedText)),
          ],
        ),
      ),
    );
  }

  Widget _quickCard(
      String title, IconData icon, Color color, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(18),
      child: Container(
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
            color: surfaceDark, borderRadius: BorderRadius.circular(18)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            CircleAvatar(
                backgroundColor: color, child: Icon(icon, color: primary)),
            Text(title,
                style: const TextStyle(
                    color: darkText, fontWeight: FontWeight.w800)),
          ],
        ),
      ),
    );
  }
}

// ----------------------------- CONNECT ---------------------------------

class ConnectTab extends StatefulWidget {
  const ConnectTab({super.key});

  @override
  State<ConnectTab> createState() => _ConnectTabState();
}

class _ConnectTabState extends State<ConnectTab> {
  String query = '';

  void acceptRequest(Map<String, dynamic> request) {
    setState(() {
      request['status'] = 'accepted';
      // Add the accepted person to the list as a connected student.
      people.insert(0, {
        'name': request['name'],
        'course': request['course'],
        'college': request['college'],
        'skills': ['Flutter', 'Dart'],
        'status': 'connected',
        'initials': request['initials'],
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final q = query.toLowerCase();
    final filtered = people.where((person) {
      final name = person['name'].toString().toLowerCase();
      final skills = (person['skills'] as List).join(' ').toLowerCase();
      return name.contains(q) || skills.contains(q);
    }).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        pageHeading('Connect', 'Find students with similar interests.'),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: TextField(
            onChanged: (value) => setState(() => query = value),
            decoration: const InputDecoration(
              hintText: 'Search by name or skill',
              prefixIcon: Icon(Icons.search),
            ),
          ),
        ),
        const SizedBox(height: 12),
        Expanded(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
            children: [
              if (incomingRequests.any((r) => r['status'] == 'pending')) ...[
                const Padding(
                  padding: EdgeInsets.only(bottom: 10),
                  child: Text('Connection requests',
                      style: TextStyle(
                          color: darkText,
                          fontSize: 17,
                          fontWeight: FontWeight.w900)),
                ),
                ...incomingRequests
                    .where((r) => r['status'] == 'pending')
                    .map((request) => Card(
                          margin: const EdgeInsets.only(bottom: 12),
                          child: Padding(
                            padding: const EdgeInsets.all(14),
                            child: Row(
                              children: [
                                CircleAvatar(
                                  backgroundColor: lightBlue,
                                  child: Text(request['initials'].toString(),
                                      style: const TextStyle(
                                          color: primary,
                                          fontWeight: FontWeight.w900)),
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(request['name'].toString(),
                                          style: const TextStyle(
                                              color: darkText,
                                              fontWeight: FontWeight.w800)),
                                      const Text('Wants to connect with you',
                                          style: TextStyle(
                                              color: mutedText, fontSize: 11)),
                                    ],
                                  ),
                                ),
                                TextButton(
                                  onPressed: () => setState(
                                      () => request['status'] = 'declined'),
                                  child: const Text('Decline'),
                                ),
                                FilledButton(
                                  onPressed: () => acceptRequest(request),
                                  child: const Text('Accept'),
                                ),
                              ],
                            ),
                          ),
                        )),
                const SizedBox(height: 8),
              ],
              const Text('Discover students',
                  style: TextStyle(
                      color: darkText,
                      fontSize: 17,
                      fontWeight: FontWeight.w900)),
              const SizedBox(height: 10),
              if (incomingRequests.any((r) => r['status'] == 'accepted'))
                const Card(
                  color: Color(0xFF183B38),
                  child: Padding(
                    padding: EdgeInsets.all(12),
                    child: Text('You accepted a connection request.',
                        style: TextStyle(color: Color(0xFF9BE7D7))),
                  ),
                ),
              ...filtered.map((person) {
                final status = person['status'] as String;
                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: Padding(
                    padding: const EdgeInsets.all(15),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            CircleAvatar(
                              radius: 25,
                              backgroundColor: lightBlue,
                              child: Text(person['initials'].toString(),
                                  style: const TextStyle(
                                      color: primary,
                                      fontWeight: FontWeight.w900)),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(person['name'].toString(),
                                      style: const TextStyle(
                                          fontWeight: FontWeight.w800,
                                          color: darkText)),
                                  Text(person['course'].toString(),
                                      style: const TextStyle(
                                          color: mutedText, fontSize: 12)),
                                  Text(person['college'].toString(),
                                      style: const TextStyle(
                                          color: mutedText, fontSize: 11)),
                                ],
                              ),
                            ),
                            OutlinedButton(
                              onPressed: status == 'none'
                                  ? () => setState(
                                      () => person['status'] = 'pending')
                                  : null,
                              child: Text(status == 'pending'
                                  ? 'Pending'
                                  : status == 'connected'
                                      ? 'Connected'
                                      : 'Connect'),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Align(
                          alignment: Alignment.centerLeft,
                          child: Wrap(
                            spacing: 6,
                            runSpacing: 6,
                            children: (person['skills'] as List)
                                .map((skill) => tag(skill.toString()))
                                .toList(),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }),
            ],
          ),
        ),
      ],
    );
  }
}

// ----------------------------- PROJECTS --------------------------------

class ProjectsTab extends StatefulWidget {
  const ProjectsTab({super.key});

  @override
  State<ProjectsTab> createState() => _ProjectsTabState();
}

class _ProjectsTabState extends State<ProjectsTab> {
  String query = '';
  String category = 'All';

  @override
  Widget build(BuildContext context) {
    final categories = ['All', 'App Development', 'Web Development', 'AI & ML'];
    final q = query.toLowerCase();
    final filtered = projects.where((project) {
      final matchesCategory = category == 'All' || project.category == category;
      final matchesQuery = project.title.toLowerCase().contains(q) ||
          project.skills.join(' ').toLowerCase().contains(q);
      return matchesCategory && matchesQuery;
    }).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        pageHeading('Projects', 'Find ideas and start building something.'),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: TextField(
            onChanged: (value) => setState(() => query = value),
            decoration: const InputDecoration(
              hintText: 'Search projects or technologies',
              prefixIcon: Icon(Icons.search),
            ),
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 42,
          child: ListView(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            scrollDirection: Axis.horizontal,
            children: categories.map((item) {
              final selected = category == item;
              return Padding(
                padding: const EdgeInsets.only(right: 8),
                child: ChoiceChip(
                  label: Text(item),
                  selected: selected,
                  onSelected: (_) => setState(() => category = item),
                  selectedColor: lightBlue,
                  labelStyle: TextStyle(
                      color: selected ? primary : darkText,
                      fontWeight: FontWeight.w700),
                ),
              );
            }).toList(),
          ),
        ),
        const SizedBox(height: 8),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
            itemCount: filtered.length,
            itemBuilder: (context, index) => ProjectTile(
              project: filtered[index],
              onChanged: () => setState(() {}),
            ),
          ),
        ),
      ],
    );
  }
}

class ProjectTile extends StatelessWidget {
  const ProjectTile({super.key, required this.project, this.onChanged});
  final Project project;
  final VoidCallback? onChanged;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(
                builder: (_) => ProjectDetailScreen(project: project)),
          );
          // Refresh the list after returning (bookmark may have changed).
          onChanged?.call();
        },
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(project.title,
                        style: const TextStyle(
                            color: darkText,
                            fontSize: 16,
                            fontWeight: FontWeight.w900)),
                  ),
                  IconButton(
                    onPressed: () {
                      project.saved = !project.saved;
                      onChanged?.call();
                    },
                    icon: Icon(
                      project.saved ? Icons.bookmark : Icons.bookmark_border,
                      color: primary,
                    ),
                  ),
                ],
              ),
              Text(project.description,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(color: mutedText)),
              const SizedBox(height: 12),
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children: [
                  tag(project.category),
                  tag(project.level),
                  ...project.skills.take(2).map((s) => tag(s)),
                ],
              ),
              const SizedBox(height: 8),
              const Align(
                alignment: Alignment.centerRight,
                child: Text('View details  →',
                    style: TextStyle(
                        color: primary, fontWeight: FontWeight.w800)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ProjectDetailScreen extends StatefulWidget {
  const ProjectDetailScreen({super.key, required this.project});
  final Project project;

  @override
  State<ProjectDetailScreen> createState() => _ProjectDetailScreenState();
}

class _ProjectDetailScreenState extends State<ProjectDetailScreen> {
  @override
  Widget build(BuildContext context) {
    final project = widget.project;
    return Scaffold(
      appBar: AppBar(title: const Text('Project details')),
      body: gradientBackground(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                    colors: [Color(0xFF354A9B), Color(0xFF6545A5)]),
                borderRadius: BorderRadius.circular(24),
              ),
              child: const Icon(Icons.rocket_launch_rounded,
                  size: 55, color: Colors.white),
            ),
            const SizedBox(height: 20),
            Text(project.title,
                style: const TextStyle(
                    fontSize: 25,
                    fontWeight: FontWeight.w900,
                    color: darkText)),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              children: [tag(project.category), tag(project.level)],
            ),
            const SizedBox(height: 22),
            sectionTitle('About this project'),
            Text(project.description,
                style: const TextStyle(color: mutedText, height: 1.6)),
            const SizedBox(height: 18),
            sectionTitle('Skills you can learn'),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: project.skills.map((s) => tag(s)).toList(),
            ),
            const SizedBox(height: 28),
            primaryButton(
              text: project.saved ? 'Remove bookmark' : 'Save project',
              icon: project.saved ? Icons.bookmark_remove : Icons.bookmark_add,
              onPressed: () {
                setState(() => project.saved = !project.saved);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                      content: Text(project.saved
                          ? 'Project saved!'
                          : 'Project removed from saved list.')),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

// ----------------------------- SKILLS ----------------------------------

class SkillsTab extends StatefulWidget {
  const SkillsTab({super.key, required this.student});
  final Student student;

  @override
  State<SkillsTab> createState() => _SkillsTabState();
}

class _SkillsTabState extends State<SkillsTab> {
  String selectedGroup = 'Programming';

  void _addSkill(String raw) {
    final value = raw.trim();
    if (value.isNotEmpty &&
        !widget.student.skills
            .any((skill) => skill.toLowerCase() == value.toLowerCase())) {
      setState(() => widget.student.skills.add(value));
    }
  }

  void addCustomSkill() {
    final controller = TextEditingController();
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Add a skill'),
        content: TextField(
          controller: controller,
          autofocus: true,
          decoration: const InputDecoration(
            hintText: 'e.g. Git, Figma, Public Speaking',
          ),
          onSubmitted: (_) {
            _addSkill(controller.text);
            Navigator.pop(dialogContext);
          },
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () {
              _addSkill(controller.text);
              Navigator.pop(dialogContext);
            },
            child: const Text('Add skill'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final skills = skillGroups[selectedGroup]!;
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('My Skills',
              style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.w900,
                  color: darkText)),
          const SizedBox(height: 5),
          const Text('Choose skills you know or want to learn.',
              style: TextStyle(color: mutedText)),
          const SizedBox(height: 20),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Your skill collection',
                      style: TextStyle(
                          color: darkText, fontWeight: FontWeight.w800)),
                  const SizedBox(height: 8),
                  Text('${widget.student.skills.length} skills added',
                      style: const TextStyle(
                          fontSize: 28,
                          color: primary,
                          fontWeight: FontWeight.w900)),
                  const SizedBox(height: 12),
                  if (widget.student.skills.isEmpty)
                    const Text('No skills added yet.')
                  else
                    Wrap(
                      spacing: 7,
                      runSpacing: 7,
                      children: widget.student.skills.map((skill) {
                        return InputChip(
                          label: Text(skill),
                          onDeleted: () => setState(
                              () => widget.student.skills.remove(skill)),
                          backgroundColor: lightBlue,
                          deleteIconColor: primary,
                        );
                      }).toList(),
                    ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: addCustomSkill,
              icon: const Icon(Icons.add_rounded),
              label: const Text('Add a custom skill'),
              style: OutlinedButton.styleFrom(
                foregroundColor: primary,
                side: const BorderSide(color: primary),
                padding: const EdgeInsets.symmetric(vertical: 13),
              ),
            ),
          ),
          const SizedBox(height: 20),
          sectionTitle('Explore skill categories'),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: skillGroups.keys.map((group) {
              return ChoiceChip(
                label: Text(group),
                selected: selectedGroup == group,
                onSelected: (_) => setState(() => selectedGroup = group),
                selectedColor: lightBlue,
              );
            }).toList(),
          ),
          const SizedBox(height: 16),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Wrap(
                spacing: 8,
                runSpacing: 8,
                children: skills.map((skill) {
                  final added = widget.student.skills.contains(skill);
                  return FilterChip(
                    label: Text(skill),
                    selected: added,
                    onSelected: (value) {
                      setState(() {
                        if (value) {
                          if (!widget.student.skills.contains(skill)) {
                            widget.student.skills.add(skill);
                          }
                        } else {
                          widget.student.skills.remove(skill);
                        }
                      });
                    },
                    selectedColor: lightBlue,
                    checkmarkColor: primary,
                  );
                }).toList(),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ----------------------------- CAREER ----------------------------------

class CareerTab extends StatelessWidget {
  const CareerTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        pageHeading(
            'Career paths', 'Explore roles and plan your learning journey.'),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
            itemCount: careers.length,
            itemBuilder: (context, index) {
              final career = careers[index];
              final color = career['color'] as Color;
              return Card(
                margin: const EdgeInsets.only(bottom: 13),
                child: InkWell(
                  borderRadius: BorderRadius.circular(20),
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => CareerDetailScreen(career: career),
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(17),
                    child: Row(
                      children: [
                        Container(
                          height: 55,
                          width: 55,
                          decoration: BoxDecoration(
                            color: color.withValues(alpha: 0.12),
                            borderRadius: BorderRadius.circular(17),
                          ),
                          child: Icon(career['icon'] as IconData,
                              color: color, size: 28),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(career['title'].toString(),
                                  style: const TextStyle(
                                      color: darkText,
                                      fontWeight: FontWeight.w900,
                                      fontSize: 16)),
                              const SizedBox(height: 4),
                              Text(career['subtitle'].toString(),
                                  style: const TextStyle(
                                      color: mutedText, fontSize: 12)),
                            ],
                          ),
                        ),
                        const Icon(Icons.arrow_forward_ios,
                            size: 16, color: primary),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

class CareerDetailScreen extends StatelessWidget {
  const CareerDetailScreen({super.key, required this.career});
  final Map<String, dynamic> career;

  @override
  Widget build(BuildContext context) {
    final steps = List<String>.from(career['steps'] as List);
    final skills = List<String>.from(career['skills'] as List);
    final color = career['color'] as Color;

    return Scaffold(
      appBar: AppBar(title: const Text('Career roadmap')),
      body: gradientBackground(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Container(
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(22),
              ),
              child: Row(
                children: [
                  Icon(career['icon'] as IconData, size: 45, color: color),
                  const SizedBox(width: 15),
                  Expanded(
                    child: Text(career['title'].toString(),
                        style: const TextStyle(
                            color: darkText,
                            fontSize: 23,
                            fontWeight: FontWeight.w900)),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            sectionTitle('Skills required'),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: skills.map((s) => tag(s)).toList(),
            ),
            const SizedBox(height: 22),
            sectionTitle('Your learning roadmap'),
            ...List.generate(steps.length, (index) {
              return Card(
                margin: const EdgeInsets.only(bottom: 10),
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: lightBlue,
                    child: Text('${index + 1}',
                        style: const TextStyle(
                            color: primary, fontWeight: FontWeight.w900)),
                  ),
                  title: Text(steps[index],
                      style: const TextStyle(
                          color: darkText, fontWeight: FontWeight.w600)),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}

// ----------------------------- PROFILE ---------------------------------

class ProfileTab extends StatefulWidget {
  const ProfileTab({super.key, required this.student});
  final Student student;

  @override
  State<ProfileTab> createState() => _ProfileTabState();
}

class _ProfileTabState extends State<ProfileTab> {
  void editProfile() {
    final nameController = TextEditingController(text: widget.student.name);
    final collegeController =
        TextEditingController(text: widget.student.college);
    final bioController = TextEditingController(text: widget.student.bio);

    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Edit profile'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                  controller: nameController,
                  decoration: const InputDecoration(labelText: 'Name')),
              const SizedBox(height: 10),
              TextField(
                  controller: collegeController,
                  decoration: const InputDecoration(labelText: 'College')),
              const SizedBox(height: 10),
              TextField(
                  controller: bioController,
                  maxLines: 3,
                  decoration: const InputDecoration(labelText: 'Bio')),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () {
              setState(() {
                widget.student.name = nameController.text.trim().isEmpty
                    ? widget.student.name
                    : nameController.text.trim();
                widget.student.college = collegeController.text.trim();
                widget.student.bio = bioController.text.trim();
              });
              Navigator.pop(dialogContext);
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final student = widget.student;
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 30),
      child: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                  colors: [Color(0xFF354A9B), Color(0xFF6545A5)]),
              borderRadius: BorderRadius.circular(24),
            ),
            child: Column(
              children: [
                CircleAvatar(
                  radius: 42,
                  backgroundColor: const Color(0xFFEAF0FF),
                  child: Text(
                    student.name.isEmpty ? 'S' : student.name[0].toUpperCase(),
                    style: const TextStyle(
                        fontSize: 32,
                        color: primary,
                        fontWeight: FontWeight.w900),
                  ),
                ),
                const SizedBox(height: 12),
                Text(student.name,
                    style: const TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.w900)),
                const SizedBox(height: 4),
                Text(student.email,
                    style: const TextStyle(color: Colors.white70)),
                const SizedBox(height: 4),
                Text(student.college,
                    style: const TextStyle(color: Colors.white70)),
                const SizedBox(height: 15),
                OutlinedButton.icon(
                  onPressed: editProfile,
                  icon: const Icon(Icons.edit, size: 17),
                  label: const Text('Edit profile'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.white,
                    side: const BorderSide(color: Colors.white70),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  sectionTitle('About me'),
                  Text(student.bio,
                      style: const TextStyle(color: mutedText, height: 1.5)),
                  const SizedBox(height: 12),
                  sectionTitle('My skills'),
                  if (student.skills.isEmpty)
                    const Text('Add skills from the Skills tab.')
                  else
                    Wrap(
                      spacing: 7,
                      runSpacing: 7,
                      children: student.skills.map((s) => tag(s)).toList(),
                    ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 14),
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.bookmark_outline, color: primary),
                  title: const Text('Saved projects'),
                  subtitle: Text(
                      '${projects.where((p) => p.saved).length} projects saved'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () async {
                    await Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (_) => const SavedProjectsScreen()),
                    );
                    if (mounted) setState(() {});
                  },
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.settings_outlined, color: primary),
                  title: const Text('Settings'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => showAboutDialog(
                    context: context,
                    applicationName: 'SkillBridge',
                    applicationVersion: '1.0.0',
                    children: const [
                      Text('A student platform to connect, build and grow.')
                    ],
                  ),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.logout, color: Colors.red),
                  title: const Text('Logout',
                      style: TextStyle(color: Colors.red)),
                  onTap: () {
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(builder: (_) => const WelcomeScreen()),
                      (route) => false,
                    );
                  },
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          const Text('SkillBridge • Connect. Build. Grow.',
              style: TextStyle(color: mutedText, fontSize: 12)),
        ],
      ),
    );
  }
}

class SavedProjectsScreen extends StatefulWidget {
  const SavedProjectsScreen({super.key});

  @override
  State<SavedProjectsScreen> createState() => _SavedProjectsScreenState();
}

class _SavedProjectsScreenState extends State<SavedProjectsScreen> {
  @override
  Widget build(BuildContext context) {
    final saved = projects.where((project) => project.saved).toList();
    return Scaffold(
      appBar: AppBar(title: const Text('Saved projects')),
      body: gradientBackground(
        child: saved.isEmpty
            ? const Center(child: Text('No saved projects yet.'))
            : ListView(
                padding: const EdgeInsets.all(20),
                children: saved
                    .map((p) => ProjectTile(
                          project: p,
                          onChanged: () => setState(() {}),
                        ))
                    .toList(),
              ),
      ),
    );
  }
}
