import 'dart:math';
import 'package:flutter/material.dart';
import 'package:confetti/confetti.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Will You Be My Valentine? 💕',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFFFB6C1),
          primary: const Color(0xFFFF69B4),
        ),
        useMaterial3: true,
      ),
      home: const ValentineProposal(),
    );
  }
}

class ValentineProposal extends StatefulWidget {
  const ValentineProposal({super.key});

  @override
  State<ValentineProposal> createState() => _ValentineProposalState();
}

class _ValentineProposalState extends State<ValentineProposal>
    with TickerProviderStateMixin {
  // State management
  bool showSurpriseSection = false;
  int noButtonTapCount = 0;
  Offset noButtonPosition = const Offset(100, 100);
  late ConfettiController _confettiController;
  late AnimationController _heartAnimationController;
  late AnimationController _fadeController;

  // Playful NO button messages
  final List<String> playfulMessages = [
    "Heyyy 😅",
    "Not so fast 👀",
    "You can't escape love 💕",
    "Come on now 🥺",
    "Really? 🙈",
    "Pretty please? 💖",
    "I know you want to say yes 😊",
    "The YES button is right there 👉💕",
  ];

  String currentPlayfulMessage = "";

  @override
  void initState() {
    super.initState();
    _confettiController = ConfettiController(duration: const Duration(seconds: 3));
    _heartAnimationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    );
    _fadeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );
  }

  @override
  void dispose() {
    _confettiController.dispose();
    _heartAnimationController.dispose();
    _fadeController.dispose();
    super.dispose();
  }

  // Handle NO button click - moves the button away
  void _onNoButtonHover() {
    final random = Random();
    final size = MediaQuery.of(context).size;

    setState(() {
      noButtonTapCount++;
      currentPlayfulMessage =
          playfulMessages[noButtonTapCount % playfulMessages.length];

      // Generate random position within screen bounds
      noButtonPosition = Offset(
        random.nextDouble() * (size.width - 100),
        random.nextDouble() * (size.height - 100),
      );
    });
  }

  // Handle YES button click - show celebration
  void _onYesButtonClick() {
    _confettiController.play();
    _heartAnimationController.forward();

    Future.delayed(const Duration(milliseconds: 1500), () {
      setState(() {
        showSurpriseSection = true;
      });
      _fadeController.forward();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Animated gradient background
          AnimatedContainer(
            duration: const Duration(seconds: 2),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: showSurpriseSection
                    ? [
                        const Color(0xFFFFE5EC),
                        const Color(0xFFFFC9DE),
                        const Color(0xFFFFB3D9),
                      ]
                    : [
                        const Color(0xFFFFF0F5),
                        const Color(0xFFFFE4E9),
                        const Color(0xFFFFC9DE),
                      ],
              ),
            ),
          ),

          // Floating hearts background
          ...List.generate(20, (index) => FloatingHeart(index: index)),

          // Main content
          SafeArea(
            child: showSurpriseSection
                ? FadeTransition(
                    opacity: _fadeController,
                    child: const SurpriseSection(),
                  )
                : _buildLandingScreen(),
          ),

          // Confetti overlay
          Align(
            alignment: Alignment.topCenter,
            child: ConfettiWidget(
              confettiController: _confettiController,
              blastDirectionality: BlastDirectionality.explosive,
              colors: const [
                Color(0xFFFF69B4),
                Color(0xFFFFB6C1),
                Color(0xFFFF1493),
                Color(0xFFFFC0CB),
                Color(0xFFDDA0DD),
              ],
              numberOfParticles: 30,
              emissionFrequency: 0.05,
            ),
          ),

          // Footer
          if (!showSurpriseSection)
            Positioned(
              bottom: 20,
              left: 0,
              right: 0,
              child: Center(
                child: Text(
                  "Made with ❤️ just for you",
                  style: GoogleFonts.dancingScript(
                    fontSize: 18,
                    color: Colors.pink.shade300,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildLandingScreen() {
    return Center(
      child: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Animated heart icon
            ScaleTransition(
              scale: Tween<double>(begin: 0.8, end: 1.2).animate(
                CurvedAnimation(
                  parent: _heartAnimationController,
                  curve: Curves.easeInOut,
                ),
              ),
              child: const Icon(
                Icons.favorite,
                size: 100,
                color: Color(0xFFFF69B4),
              ),
            ),

            const SizedBox(height: 40),

            // Main question
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Text(
                "Will you be my\nValentine?",
                textAlign: TextAlign.center,
                style: GoogleFonts.dancingScript(
                  fontSize: 56,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFFFF1493),
                  height: 1.2,
                  shadows: [
                    Shadow(
                      color: Colors.pink.shade200,
                      offset: const Offset(2, 2),
                      blurRadius: 8,
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 60),

            // Playful message when NO is clicked
            AnimatedOpacity(
              opacity: currentPlayfulMessage.isNotEmpty ? 1.0 : 0.0,
              duration: const Duration(milliseconds: 300),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Text(
                  currentPlayfulMessage,
                  style: GoogleFonts.poppins(
                    fontSize: 24,
                    color: const Color(0xFFFF69B4),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 40),

            // Buttons section
            SizedBox(
              height: 300,
              width: MediaQuery.of(context).size.width,
              child: Stack(
                children: [
                  // YES Button (static, centered)
                  Center(
                    child: _buildYesButton(),
                  ),

                  // NO Button (moves around)
                  AnimatedPositioned(
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.easeOut,
                    left: noButtonPosition.dx,
                    top: noButtonPosition.dy,
                    child: MouseRegion(
                      onEnter: (_) => _onNoButtonHover(),
                      child: GestureDetector(
                        onTap: _onNoButtonHover,
                        child: _buildNoButton(),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildYesButton() {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: _onYesButtonClick,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          padding: const EdgeInsets.symmetric(horizontal: 60, vertical: 20),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFFFF69B4), Color(0xFFFF1493)],
            ),
            borderRadius: BorderRadius.circular(50),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFFFF69B4).withOpacity(0.5),
                blurRadius: 20,
                spreadRadius: 2,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: Text(
            "YES 💖",
            style: GoogleFonts.poppins(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: Colors.white,
              letterSpacing: 1.5,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNoButton() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.grey.shade300,
        borderRadius: BorderRadius.circular(50),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade400,
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Text(
        "NO 🙃",
        style: GoogleFonts.poppins(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: Colors.grey.shade600,
        ),
      ),
    );
  }
}

// Floating hearts background animation
class FloatingHeart extends StatefulWidget {
  final int index;

  const FloatingHeart({super.key, required this.index});

  @override
  State<FloatingHeart> createState() => _FloatingHeartState();
}

class _FloatingHeartState extends State<FloatingHeart>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;
  final Random _random = Random();
  late double _leftPosition;
  late double _animationDuration;
  late double _heartSize;

  @override
  void initState() {
    super.initState();
    _leftPosition = _random.nextDouble() * 100;
    _animationDuration = 3 + _random.nextDouble() * 4;
    _heartSize = 15 + _random.nextDouble() * 15;

    _controller = AnimationController(
      vsync: this,
      duration: Duration(seconds: _animationDuration.toInt()),
    )..repeat();

    _animation = Tween<double>(begin: 1.0, end: 0.0).animate(_controller);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return Positioned(
          left: _leftPosition,
          top: MediaQuery.of(context).size.height * _animation.value,
          child: Opacity(
            opacity: 0.3,
            child: Icon(
              Icons.favorite,
              color: Color.lerp(
                const Color(0xFFFFB6C1),
                const Color(0xFFFF69B4),
                _random.nextDouble(),
              ),
              size: _heartSize,
            ),
          ),
        );
      },
    );
  }
}

// ============================================
// SURPRISE SECTION - Three Gift Boxes
// ============================================

class SurpriseSection extends StatefulWidget {
  const SurpriseSection({super.key});

  @override
  State<SurpriseSection> createState() => _SurpriseSectionState();
}

class _SurpriseSectionState extends State<SurpriseSection>
    with TickerProviderStateMixin {
  late AnimationController _celebrationController;

  @override
  void initState() {
    super.initState();
    _celebrationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    )..forward();
  }

  @override
  void dispose() {
    _celebrationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Center(
        child: Column(
          children: [
            const SizedBox(height: 40),
        
            // Celebration text
            ScaleTransition(
              scale: CurvedAnimation(
                parent: _celebrationController,
                curve: Curves.elasticOut,
              ),
              child: Text(
                "YAYYY!! 💕🥹",
                textAlign: TextAlign.center,
                style: GoogleFonts.dancingScript(
                  fontSize: 64,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFFFF1493),
                  shadows: [
                    Shadow(
                      color: Colors.pink.shade200,
                      offset: const Offset(3, 3),
                      blurRadius: 10,
                    ),
                  ],
                ),
              ),
            ),
        
            const SizedBox(height: 20),
        
            Text(
              "I have some surprises for you...",
              style: GoogleFonts.poppins(
                fontSize: 20,
                color: const Color(0xFFFF69B4),
                fontWeight: FontWeight.w500,
              ),
            ),
            Text(
              "ps: Listen to the song while reading the letter 💖",
              style: GoogleFonts.poppins(
                fontSize: 14,
                color: const Color(0xFFFF69B4),
                fontWeight: FontWeight.w500,
              ),
            ),
        
            const SizedBox(height: 60),
        
            // Three gift boxes
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: LayoutBuilder(
                builder: (context, constraints) {
                  if (constraints.maxWidth > 900) {
                    return Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(child: GiftBox1()),
                        const SizedBox(width: 20),
                        Expanded(child: GiftBox2()),
                        const SizedBox(width: 20),
                        Expanded(child: GiftBox3()),
                      ],
                    );
                  } else {
                    return Column(
                      children: [
                        GiftBox1(),
                        const SizedBox(height: 30),
                        GiftBox2(),
                        const SizedBox(height: 30),
                        GiftBox3(),
                      ],
                    );
                  }
                },
              ),
            ),
        
            const SizedBox(height: 60),
        
            // Footer
            Text(
              "Made with ❤️ just for you",
              style: GoogleFonts.dancingScript(
                fontSize: 20,
                color: Colors.pink.shade400,
                fontWeight: FontWeight.w500,
              ),
            ),
        
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}

// ============================================
// GIFT BOX 1: Love Letter 💌
// ============================================

class GiftBox1 extends StatelessWidget {
  // ✏️ EDITABLE: Your love letter content
  static const String loveLetterTitle = "Dearest Reader(Vee) 💌";
  static const String loveLetterContent = """
I must confess this letter is written in defiance of reason. For it would be far safer to remain silent than to admit how thoroughly you have altered the order of my world. Yet silence, where you are concerned, has become quite impossible.

From the moment you entered my life, all sense of composure abandoned me. Days that once passed unnoticed now linger, heavy with anticipation of your voice, your smile, the mere thought of your presence. I have attempted rather unsuccessfully to conduct myself with dignity. Alas, my heart has other ambitions, and all of them are you.

You are not simply admired. You are felt. In the quiet moments, in the crowded ones, in every place where my thoughts dare to wander. If affection were a crime, I fear I would be utterly ruined for I love you with an enthusiasm most improper and a devotion entirely beyond repair.

Should destiny require patience, I will wait. Should it demand courage, I will rise to it. For loving you is not a weakness I wish to overcome, but a certainty I would defend before all of society, gossip be damned.

On this Day (or 14th aka Valentine’s day), know this: you are the sweetest disturbance of my peace, the finest scandal of my heart, and the only future I find myself willing to imagine.

I remain irrevocably, imprudently, and most sincerely Yours,
Sir Darrius.
""";

  GiftBox1({super.key});

  void _showLoveLetter(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        backgroundColor: Colors.transparent,
        child: Container(
          constraints: const BoxConstraints(maxWidth: 600, maxHeight: 700),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Color(0xFFFFF0F5),
                Color(0xFFFFE4E9),
                Color(0xFFFFC9DE),
              ],
            ),
            borderRadius: BorderRadius.circular(30),
            boxShadow: [
              BoxShadow(
                color: Colors.pink.shade200.withOpacity(0.5),
                blurRadius: 30,
                spreadRadius: 5,
              ),
            ],
          ),
          child: Stack(
            children: [
              // Floating hearts in background
              ...List.generate(
                10,
                (index) => Positioned(
                  left: Random().nextDouble() * 500,
                  top: Random().nextDouble() * 600,
                  child: Opacity(
                    opacity: 0.1,
                    child: Icon(
                      Icons.favorite,
                      size: 30 + Random().nextDouble() * 20,
                      color: Colors.pink,
                    ),
                  ),
                ),
              ),

              // Content
              Padding(
                padding: const EdgeInsets.all(40),
                child: Column(
                  children: [
                    // Close button
                    Align(
                      alignment: Alignment.topRight,
                      child: IconButton(
                        icon: const Icon(Icons.close, color: Color(0xFFFF69B4)),
                        onPressed: () => Navigator.pop(context),
                      ),
                    ),

                    const SizedBox(height: 20),

                    // Title
                    Text(
                      loveLetterTitle,
                      textAlign: TextAlign.center,
                      style: GoogleFonts.dancingScript(
                        fontSize: 36,
                        fontWeight: FontWeight.bold,
                        color: const Color(0xFFFF1493),
                      ),
                    ),

                    const SizedBox(height: 30),

                    // Letter content
                    Expanded(
                      child: SingleChildScrollView(
                        child: Text(
                          loveLetterContent,
                          style: GoogleFonts.poppins(
                            fontSize: 16,
                            height: 1.8,
                            color: Colors.grey.shade700,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 20),

                    // Hearts decoration
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(
                        5,
                        (index) => Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 4),
                          child: Icon(
                            Icons.favorite,
                            size: 20,
                            color: Colors.pink.shade300,
                          ),
                        ),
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

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: () => _showLoveLetter(context),
        child: Container(
          constraints: const BoxConstraints(maxWidth: 350),
          padding: const EdgeInsets.all(30),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.7),
            borderRadius: BorderRadius.circular(25),
            border: Border.all(color: const Color(0xFFFFB6C1), width: 2),
            boxShadow: [
              BoxShadow(
                color: Colors.pink.shade100.withOpacity(0.5),
                blurRadius: 20,
                spreadRadius: 2,
              ),
            ],
          ),
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFE4E9),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.mail,
                  size: 60,
                  color: Color(0xFFFF69B4),
                ),
              ),
              const SizedBox(height: 20),
              Text(
                "Love Letter 💌",
                style: GoogleFonts.dancingScript(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFFFF1493),
                ),
              ),
              const SizedBox(height: 10),
              Text(
                "A message from my heart",
                textAlign: TextAlign.center,
                style: GoogleFonts.poppins(
                  fontSize: 14,
                  color: Colors.grey.shade600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ============================================
// GIFT BOX 2: Valentine Date Surprise 🎟️
// ============================================

class GiftBox2 extends StatelessWidget {
  // ✏️ EDITABLE: Date details
  static const String dateTitle = "Our Special Date 🎟️";
  static const String dateDescription = "I got this for us 💖\nCan't wait to go with you!";
  static const String dateImageUrl =
      "lib/bridger.jpeg"; // Replace with your ticket image URL or asset path

  GiftBox2({super.key});

  void _showDateSurprise(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        backgroundColor: Colors.transparent,
        child: Container(
          constraints: const BoxConstraints(maxWidth: 500, maxHeight: 600),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(30),
            boxShadow: [
              BoxShadow(
                color: Colors.pink.shade200.withOpacity(0.5),
                blurRadius: 30,
                spreadRadius: 5,
              ),
            ],
          ),
          child: Column(
            children: [
              // Close button
              Align(
                alignment: Alignment.topRight,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: IconButton(
                    icon: const Icon(Icons.close, color: Color(0xFFFF69B4)),
                    onPressed: () => Navigator.pop(context),
                  ),
                ),
              ),

              // Title
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Text(
                  dateTitle,
                  textAlign: TextAlign.center,
                  style: GoogleFonts.dancingScript(
                    fontSize: 36,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFFFF1493),
                  ),
                ),
              ),

              const SizedBox(height: 30),

              // Ticket-style image container
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 30),
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFF0F5),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: const Color(0xFFFF69B4),
                    width: 3,
                    strokeAlign: BorderSide.strokeAlignOutside,
                  ),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(15),
                  child: Image.network(
                    dateImageUrl,
                    height: 250,
                    width: double.infinity,
                    fit: BoxFit.contain,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        height: 250,
                        color: const Color(0xFFFFE4E9),
                        child: Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.confirmation_number,
                                size: 60,
                                color: Colors.pink.shade300,
                              ),
                              const SizedBox(height: 10),
                              Text(
                                "Ticket used to be Here",
                                style: GoogleFonts.poppins(
                                  fontSize: 16,
                                  color: Colors.grey.shade600,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),

              const SizedBox(height: 30),

              // Description
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 30),
                child: Text(
                  dateDescription,
                  textAlign: TextAlign.center,
                  style: GoogleFonts.poppins(
                    fontSize: 18,
                    height: 1.6,
                    color: const Color(0xFFFF69B4),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),

              const Spacer(),

              // Hearts decoration
              Padding(
                padding: const EdgeInsets.only(bottom: 30),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(
                    5,
                    (index) => Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 4),
                      child: Icon(
                        Icons.favorite,
                        size: 20,
                        color: Colors.pink.shade300,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: () => _showDateSurprise(context),
        child: Container(
          constraints: const BoxConstraints(maxWidth: 350),
          padding: const EdgeInsets.all(30),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.7),
            borderRadius: BorderRadius.circular(25),
            border: Border.all(color: const Color(0xFFFFB6C1), width: 2),
            boxShadow: [
              BoxShadow(
                color: Colors.pink.shade100.withOpacity(0.5),
                blurRadius: 20,
                spreadRadius: 2,
              ),
            ],
          ),
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFE4E9),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.confirmation_number,
                  size: 60,
                  color: Color(0xFFFF69B4),
                ),
              ),
              const SizedBox(height: 20),
              Text(
                "Date Surprise 🎟️",
                style: GoogleFonts.dancingScript(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFFFF1493),
                ),
              ),
              const SizedBox(height: 10),
              Text(
                "I planned something special",
                textAlign: TextAlign.center,
                style: GoogleFonts.poppins(
                  fontSize: 14,
                  color: Colors.grey.shade600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ============================================
// GIFT BOX 3: Music/Memory Box 🎶
// ============================================

class GiftBox3 extends StatelessWidget {
  // ✏️ EDITABLE: Music/Memory details
  static const String musicTitle = "Our Song 🎶";
  static const String musicDescription =
      "Every time I hear this,\nI think of you.\nps: start the song from 0:40😉";
  static const String spotifyUrl = "https://open.spotify.com/track/2fuiA0FQANMrcr2jXMc0nP"; // Your Spotify link
  static const String qrCodeUrl =
      "https://api.qrserver.com/v1/create-qr-code/?size=300x300&data=https://open.spotify.com/track/2fuiA0FQANMrcr2jXMc0nP";

  GiftBox3({super.key});

  void _showMusicBox(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        backgroundColor: Colors.transparent,
        child: Container(
         // constraints: const BoxConstraints(maxWidth: 450, maxHeight: 650),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Color(0xFFFFE4E9),
                Color(0xFFFFC9DE),
                Color(0xFFFFB3D9),
              ],
            ),
            borderRadius: BorderRadius.circular(30),
            boxShadow: [
              BoxShadow(
                color: Colors.pink.shade200.withOpacity(0.5),
                blurRadius: 30,
                spreadRadius: 5,
              ),
            ],
          ),
          child: Column(
            children: [
              // Close button
              Align(
                alignment: Alignment.topRight,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: IconButton(
                    icon: const Icon(Icons.close, color: Colors.white),
                    onPressed: () => Navigator.pop(context),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // Title
              Text(
                musicTitle,
                textAlign: TextAlign.center,
                style: GoogleFonts.dancingScript(
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  shadows: [
                    const Shadow(
                      color: Colors.pink,
                      offset: Offset(2, 2),
                      blurRadius: 5,
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 40),

              // QR Code
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 10,
                    ),
                  ],
                ),
                child: Image.network(
                  qrCodeUrl,
                  height: 200,
                  width: 200,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      height: 200,
                      width: 200,
                      color: Colors.grey.shade200,
                      child: Icon(
                        Icons.qr_code,
                        size: 100,
                        color: Colors.grey.shade400,
                      ),
                    );
                  },
                ),
              ),

              const SizedBox(height: 30),

              // Description
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 30),
                child: Text(
                  musicDescription,
                  textAlign: TextAlign.center,
                  style: GoogleFonts.poppins(
                    fontSize: 18,
                    height: 1.6,
                    color: Colors.white,
                    fontWeight: FontWeight.w500,
                    shadows: [
                      const Shadow(
                        color: Colors.pink,
                        offset: Offset(1, 1),
                        blurRadius: 3,
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 30),

              // Spotify button
              ElevatedButton.icon(
                onPressed: () async {
                  final uri = Uri.parse(spotifyUrl);
                  if (await canLaunchUrl(uri)) {
                    await launchUrl(uri, mode: LaunchMode.externalApplication);
                  }
                },
                icon: const Icon(Icons.music_note, color: Colors.white),
                label: Text(
                  "Open Spotify",
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFFF69B4),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 40,
                    vertical: 15,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  elevation: 5,
                ),
              ),

              const Spacer(),

              // Musical notes decoration
              Padding(
                padding: const EdgeInsets.only(bottom: 30),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(
                    5,
                    (index) => Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 6),
                      child: Icon(
                        Icons.music_note,
                        size: 24,
                        color: Colors.white.withOpacity(0.7),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: () => _showMusicBox(context),
        child: Container(
          constraints: const BoxConstraints(maxWidth: 350),
          padding: const EdgeInsets.all(30),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.7),
            borderRadius: BorderRadius.circular(25),
            border: Border.all(color: const Color(0xFFFFB6C1), width: 2),
            boxShadow: [
              BoxShadow(
                color: Colors.pink.shade100.withOpacity(0.5),
                blurRadius: 20,
                spreadRadius: 2,
              ),
            ],
          ),
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFE4E9),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.music_note,
                  size: 60,
                  color: Color(0xFFFF69B4),
                ),
              ),
              const SizedBox(height: 20),
              Text(
                "Our Song 🎶",
                style: GoogleFonts.dancingScript(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFFFF1493),
                ),
              ),
              const SizedBox(height: 10),
              Text(
                "A melody just for us",
                textAlign: TextAlign.center,
                style: GoogleFonts.poppins(
                  fontSize: 14,
                  color: Colors.grey.shade600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
