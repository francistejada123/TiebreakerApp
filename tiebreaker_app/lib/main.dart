import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_markdown/flutter_markdown.dart';
import 'services/decision_service.dart';
import 'models/decision_result.dart';


void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => DecisionService(),
      child: const TiebreakerApp(),
    ),
  );
}

class TiebreakerApp extends StatelessWidget {
  const TiebreakerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Tiebreaker',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        // Using a sophisticated Dark Indigo theme
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF0F172A), // Slate 900
        primaryColor: const Color(0xFF6366F1), // Indigo 500
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF6366F1),
          primary: const Color(0xFF6366F1),
          secondary: const Color(0xFF94A3B8),
          surface: const Color(0xFF1E293B), // Slate 800
          brightness: Brightness.dark,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF0F172A),
          foregroundColor: Colors.white,
          centerTitle: true,
          elevation: 0,
        ),
        textTheme: const TextTheme(
          displayLarge: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
          bodyLarge: TextStyle(color: Color(0xFFE2E8F0)),
          bodyMedium: TextStyle(color: Color(0xFF94A3B8)),
        ),
      ),
      home: const DecisionHomeScreen(),
    );
  }
}

class DecisionHomeScreen extends StatefulWidget {
  const DecisionHomeScreen({super.key});

  @override
  State<DecisionHomeScreen> createState() => _DecisionHomeScreenState();
}

class _DecisionHomeScreenState extends State<DecisionHomeScreen> {
  final TextEditingController _controller = TextEditingController();
  final FocusNode _focusNode = FocusNode();
  bool _showPromptField = false;

  void _handleAnalyze() async {
    if (_controller.text.isEmpty) return;

    final prompt = _controller.text;
    final service = Provider.of<DecisionService>(context, listen: false);

    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => LoadingResultScreen(prompt: prompt),
      ),
    );

    await service.analyzeDecision(prompt);
  }

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'TIEBREAKER',
          style: TextStyle(
            letterSpacing: 2,
            fontWeight: FontWeight.w900,
            fontSize: 18,
          ),
        ),
        // ...existing code...
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 32.0,
              vertical: 40.0,
            ),
            child: Column(
              children: [
                const SizedBox(height: 20),
                // Premium look logo image
                Center(
                  child: Container(
                    width: 140,
                    height: 140,
                    decoration: BoxDecoration(
                      color: const Color(0xFF6366F1).withOpacity(0.1),
                      shape: BoxShape.circle,
                    ),
                    child: ClipOval(
                      child: Image.asset(
                        'assets/HAHAHA.jpg',
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 40),
                const Text(
                  'Make Smarter Decisions with Tiebreaker',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 12),
                const Text(
                  'AI-driven analysis for strategic choices.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 16, color: Color(0xFF94A3B8)),
                ),
                const SizedBox(height: 60),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: () {
                      setState(() {
                        _showPromptField = true;
                      });
                      _focusNode.requestFocus();
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF1E293B),
                      foregroundColor: const Color(0xFF6366F1),
                      padding: const EdgeInsets.symmetric(vertical: 18),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      elevation: 0,
                    ),
                    icon: const Icon(
                      Icons.keyboard_arrow_right_rounded,
                      size: 20,
                    ),
                    label: const Text(
                      'Tap to start your prompt',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                if (_showPromptField)
                  TextField(
                    focusNode: _focusNode,
                    controller: _controller,
                    style: const TextStyle(color: Colors.white),
                    decoration: InputDecoration(
                      hintText: 'Enter your decision prompt...',
                      hintStyle: const TextStyle(color: Color(0xFF475569)),
                      prefixIcon: const Icon(
                        Icons.terminal_rounded,
                        color: Color(0xFF6366F1),
                      ),
                      filled: true,
                      fillColor: const Color(0xFF1E293B),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: BorderSide.none,
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: const BorderSide(
                          color: Color(0xFF6366F1),
                          width: 2,
                        ),
                      ),
                    ),
                    onSubmitted: (_) => _handleAnalyze(),
                  ),
                const SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  height: 60,
                  child: ElevatedButton(
                    onPressed: _handleAnalyze,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF6366F1),
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      elevation: 0,
                    ),
                    child: const Text(
                      'START ANALYSIS',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.2,
                      ),
                    ),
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

class LoadingResultScreen extends StatelessWidget {
  final String prompt;
  const LoadingResultScreen({super.key, required this.prompt});

  @override
  Widget build(BuildContext context) {
    return Consumer<DecisionService>(
      builder: (context, service, child) {
        if (service.isLoading) {
          return Scaffold(
            body: Center(
              child: Padding(
                padding: const EdgeInsets.all(40.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const CircularProgressIndicator(
                      color: Color(0xFF6366F1),
                      strokeWidth: 2,
                    ),
                    const SizedBox(height: 40),
                    Text(
                      'PROCESSING\n"$prompt"',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 2,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        }

        if (service.errorMessage != null) {
          return Scaffold(
            appBar: AppBar(title: const Text('ERROR')),
            body: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.warning_amber_rounded,
                    size: 60,
                    color: Colors.redAccent,
                  ),
                  const SizedBox(height: 20),
                  Text(
                    service.errorMessage!,
                    textAlign: TextAlign.center,
                    style: const TextStyle(color: Colors.white70),
                  ),
                  const SizedBox(height: 40),
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text('GO BACK'),
                  ),
                ],
              ),
            ),
          );
        }

        if (service.currentResult == null)
          return const Scaffold(body: Center(child: Text('No data.')));

        return AnalysisResultView(result: service.currentResult!);
      },
    );
  }
}

class AnalysisResultView extends StatelessWidget {
  final DecisionResult result;

  const AnalysisResultView({super.key, required this.result});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            result.prompt.toUpperCase(),
            style: const TextStyle(
              fontSize: 12,
              letterSpacing: 1,
              fontWeight: FontWeight.bold,
            ),
          ),
          bottom: const TabBar(
            indicatorColor: Color(0xFF6366F1),
            indicatorSize: TabBarIndicatorSize.label,
            labelColor: Color(0xFF6366F1),
            unselectedLabelColor: Color(0xFF94A3B8),
            tabs: [
              Tab(text: 'Pros & Cons'),
              Tab(text: 'Comparison'),
              Tab(text: 'SWOT'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            MarkdownPadding(content: result.prosCons),
            MarkdownPadding(content: result.comparison),
            MarkdownPadding(content: result.swot),
          ],
        ),
      ),
    );
  }
}

class MarkdownPadding extends StatelessWidget {
  final String content;
  const MarkdownPadding({super.key, required this.content});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Container(
        decoration: BoxDecoration(
          color: const Color(0xFF1E293B),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Markdown(
          data: content,
          styleSheet: MarkdownStyleSheet(
            h3: const TextStyle(
              color: Color(0xFF6366F1),
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
            p: const TextStyle(color: Color(0xFFE2E8F0), fontSize: 16),
            listBullet: const TextStyle(color: Color.fromARGB(255, 87, 87, 93)),
            tableBody: const TextStyle(color: Color(0xFFE2E8F0)),
            tableHead: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
            tableBorder: TableBorder.all(color: const Color(0xFF334155)),
            tableCellsPadding: const EdgeInsets.all(12),
          ),
        ),
      ),
    );
  }
}
