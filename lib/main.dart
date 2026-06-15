import 'package:flutter/material.dart';

void main() => runApp(const MoodApp());

class MoodApp extends StatelessWidget {
  const MoodApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mood App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(fontFamily: 'sans-serif'),
      home: const MoodHomePage(),
    );
  }
}

// ── Dados de cada humor ──────────────────────────────────────────────────────

class MoodData {
  final String label;
  final Color color;
  final IconData icon;
  final String mainText;
  final String extraMessage;
  final double borderRadius;

  const MoodData({
    required this.label,
    required this.color,
    required this.icon,
    required this.mainText,
    required this.extraMessage,
    required this.borderRadius,
  });
}

const List<MoodData> moods = [
  MoodData(
    label: 'Feliz',
    color: Color(0xFFFFD600),
    icon: Icons.sentiment_very_satisfied,
    mainText: 'Hoje estou feliz! 😄',
    extraMessage: 'Você escolheu o humor Feliz.\nQue bom ver essa energia positiva!',
    borderRadius: 48,
  ),
  MoodData(
    label: 'Triste',
    color: Color(0xFF90CAF9),
    icon: Icons.sentiment_very_dissatisfied,
    mainText: 'Um dia difícil... 😢',
    extraMessage: 'Você escolheu o humor Triste.\nTudo bem sentir assim. Vai passar!',
    borderRadius: 8,
  ),
  MoodData(
    label: 'Animado',
    color: Color(0xFFFF7043),
    icon: Icons.bolt,
    mainText: 'Energia total! ⚡',
    extraMessage: 'Você escolheu o humor Animado.\nNada vai te parar hoje!',
    borderRadius: 24,
  ),
  MoodData(
    label: 'Calmo',
    color: Color(0xFF80CBC4),
    icon: Icons.cloud,
    mainText: 'Momento de tranquilidade. 🌿',
    extraMessage: 'Você escolheu o humor Calmo.\nRespire fundo e aproveite a paz.',
    borderRadius: 64,
  ),
  MoodData(
    label: 'Bravo',
    color: Color(0xFFEF5350),
    icon: Icons.whatshot,
    mainText: 'Fogo nos olhos! 🔥',
    extraMessage: 'Você escolheu o humor Bravo.\nCuidado com o fogo interior!',
    borderRadius: 4,
  ),
  MoodData(
    label: 'Surpreso',
    color: Color(0xFFCE93D8),
    icon: Icons.stars,
    mainText: 'Uau, não esperava! 🤩',
    extraMessage: 'Você escolheu o humor Surpreso.\nA vida é cheia de surpresas!',
    borderRadius: 36,
  ),
];

// ── Tela principal ───────────────────────────────────────────────────────────

class MoodHomePage extends StatefulWidget {
  const MoodHomePage({super.key});

  @override
  State<MoodHomePage> createState() => _MoodHomePageState();
}

class _MoodHomePageState extends State<MoodHomePage> {
  MoodData? _selected;
  bool _showMessage = false;

  void _chooseMood(MoodData mood) {
    setState(() {
      _selected = mood;
      _showMessage = false; // reinicia opacidade
    });

    // pequeno delay para a animação de opacidade aparecer depois
    Future.delayed(const Duration(milliseconds: 100), () {
      if (mounted) setState(() => _showMessage = true);
    });
  }

  @override
  Widget build(BuildContext context) {
    final mood = _selected;
    final bgColor = mood?.color ?? const Color(0xFFF5F5F5);
    final double containerSize = mood != null ? 220 : 160;
    final double radius = mood?.borderRadius ?? 16;

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // ── Título ──
              const Text(
                '🎭 Mood App',
                style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              const Text(
                'Como você está se sentindo agora?\nEscolha um humor abaixo!',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16, color: Colors.black54),
              ),
              const SizedBox(height: 32),

              // ── AnimatedContainer principal ──
              AnimatedContainer(
                duration: const Duration(milliseconds: 600),
                curve: Curves.easeInOut,
                width: containerSize,
                height: containerSize,
                decoration: BoxDecoration(
                  color: bgColor,
                  borderRadius: BorderRadius.circular(radius),
                  boxShadow: [
                    BoxShadow(
                      color: bgColor.withOpacity(0.5),
                      blurRadius: 24,
                      spreadRadius: 4,
                    ),
                  ],
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      mood?.icon ?? Icons.mood,
                      size: 64,
                      color: Colors.white,
                    ),
                    const SizedBox(height: 12),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: Text(
                        mood?.mainText ?? 'Selecione um humor',
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // ── AnimatedOpacity — mensagem extra ──
              AnimatedOpacity(
                opacity: _showMessage ? 1.0 : 0.0,
                duration: const Duration(milliseconds: 700),
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: bgColor.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    mood?.extraMessage ?? '',
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 15, height: 1.5),
                  ),
                ),
              ),

              const SizedBox(height: 32),

              // ── Botões de humor ──
              Wrap(
                spacing: 12,
                runSpacing: 12,
                alignment: WrapAlignment.center,
                children: moods.map((m) {
                  final isSelected = _selected?.label == m.label;
                  return GestureDetector(
                    onTap: () => _chooseMood(m),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 20, vertical: 12),
                      decoration: BoxDecoration(
                        color: isSelected ? m.color : Colors.white,
                        borderRadius: BorderRadius.circular(32),
                        border: Border.all(color: m.color, width: 2),
                        boxShadow: isSelected
                            ? [
                                BoxShadow(
                                  color: m.color.withOpacity(0.4),
                                  blurRadius: 12,
                                  spreadRadius: 2,
                                )
                              ]
                            : [],
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(m.icon,
                              color: isSelected ? Colors.white : m.color,
                              size: 20),
                          const SizedBox(width: 8),
                          Text(
                            m.label,
                            style: TextStyle(
                              color: isSelected ? Colors.white : m.color,
                              fontWeight: FontWeight.bold,
                              fontSize: 15,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }).toList(),
              ),

              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }
}