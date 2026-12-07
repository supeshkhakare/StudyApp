import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../../../view_model/providers/chatbot_provider.dart';
import 'widgets/chat_bubble.dart';
import 'widgets/chat_empty_view.dart';
import 'widgets/chat_input_field.dart';
import 'widgets/friendly_robot_widget.dart';

/// Gemini AI Chatbot Screen for NextLearn
/// Matches the reference UI:
/// - Purple gradient App Bar with Back button, Robot Avatar, Title ("AI Study Assistant"),
///   Subtitle ("Powered by Gemini"), Clock icon, and 3-dots icon
/// - Empty state with friendly robot, "Hi! 👋", "How can I help you today?", and supporting text
/// - Conversation state with user right-aligned purple bubbles & AI left-aligned white bubbles with avatar
/// - Fixed bottom pill input field with attachment icon and purple send button
/// - In-memory conversation state only; no persistent storage
class ChatbotScreen extends StatefulWidget {
  const ChatbotScreen({super.key});

  @override
  State<ChatbotScreen> createState() => _ChatbotScreenState();
}

class _ChatbotScreenState extends State<ChatbotScreen> {
  final TextEditingController _textController = TextEditingController(); 
  final ScrollController _scrollController = ScrollController();

  @override
  void dispose() {
    _textController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  Future<void> _handleSendMessage() async {
    final text = _textController.text.trim();
    if (text.isEmpty) return;

    final provider = context.read<ChatbotProvider>();
    if (provider.isLoading) return;

    _textController.clear();
    _scrollToBottom();

    await provider.sendMessage(text);

    if (mounted) {
      _scrollToBottom();
    }
  }

  @override
  Widget build(BuildContext context) {
    final chatbotProvider = context.watch<ChatbotProvider>();
    final messages = chatbotProvider.messages;
    final isLoading = chatbotProvider.isLoading;

    return Scaffold(
      backgroundColor: const Color(0xFFF6F3FE), // Light lavender background from reference
      appBar: _buildAppBar(context),
      body: SafeArea(
        top: false, // AppBar handles top padding
        child: Column(
          children: [
            // Conversation or Empty State
            Expanded(
              child: messages.isEmpty
                  ? const ChatEmptyView()
                  : ListView.builder(
                      controller: _scrollController,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      itemCount: messages.length + (isLoading ? 1 : 0),
                      itemBuilder: (context, index) {
                        if (index < messages.length) {
                          return ChatBubble(message: messages[index]);
                        } else {
                          return const TypingIndicatorWidget();
                        }
                      },
                    ),
            ),

            // Fixed Bottom Input Field Bar
            ChatInputField(
              controller: _textController,
              onSend: _handleSendMessage,
              isSending: isLoading,
            ),
          ],
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return PreferredSize(
      preferredSize: const Size.fromHeight(74),
      child: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFF8B5CF6), // Purple
              Color(0xFF6D28D9), // Violet
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(24),
            bottomRight: Radius.circular(24),
          ),
          boxShadow: [
            BoxShadow(
              color: Color(0x266D28D9),
              blurRadius: 12,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: SafeArea(
          bottom: false,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
            child: Row(
              children: [
                // Back Button (semitransparent rounded box)
                Container(
                  margin: const EdgeInsets.only(left: 6, right: 10),
                  width: 38,
                  height: 38,
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.18),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: IconButton(
                    icon: const Icon(
                      Icons.arrow_back_rounded,
                      color: Colors.white,
                      size: 20,
                    ),
                    padding: EdgeInsets.zero,
                    splashRadius: 20,
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                ),

                // Robot Avatar
                const RobotAvatarWidget(size: 40),

                const SizedBox(width: 12),

                // Title & Subtitle
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'AI Study Assistant',
                        style: GoogleFonts.inter(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                          letterSpacing: -0.2,
                        ),
                      ),
                      const SizedBox(height: 1),
                      Text(
                        'Powered by Gemini',
                        style: GoogleFonts.inter(
                          fontSize: 11.5,
                          fontWeight: FontWeight.w400,
                          color: const Color(0xFFE9D5FF),
                        ),
                      ),
                    ],
                  ),
                ),

                // Clock / History Icon (visual element matching reference)
                IconButton(
                  icon: const Icon(
                    Icons.access_time_rounded,
                    color: Colors.white,
                    size: 22,
                  ),
                  splashRadius: 20,
                  onPressed: () {},
                ),

                // Three-dots menu icon (visual element matching reference)
                IconButton(
                  icon: const Icon(
                    Icons.more_vert_rounded,
                    color: Colors.white,
                    size: 22,
                  ),
                  splashRadius: 20,
                  onPressed: () {},
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
