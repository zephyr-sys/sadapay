import 'package:flutter/material.dart';
import 'package:google_generative_ai/google_generative_ai.dart';
import 'package:flutter_markdown/flutter_markdown.dart';
import 'package:cloud_firestore/cloud_firestore.dart'; // REQUIRED for Real Chat
import 'package:firebase_auth/firebase_auth.dart';    // To identify who is sending

// ============================================================================
// 1. MENU SCREEN (Select AI or Friend)
// ============================================================================
class AiChatMenuScreen extends StatelessWidget {
  const AiChatMenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("Messages", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.white,
        elevation: 0,
        leading: const BackButton(color: Colors.black),
      ),
      body: ListView(
        children: [
          // GEMINI SECTION
          const Padding(padding: EdgeInsets.fromLTRB(20, 20, 20, 10), child: Text("AI Assistant", style: TextStyle(color: Colors.grey, fontWeight: FontWeight.bold))),
          ListTile(
            leading: const CircleAvatar(backgroundColor: Colors.blue, child: Icon(Icons.auto_awesome, color: Colors.white)),
            title: const Text("Gemini AI", style: TextStyle(fontWeight: FontWeight.bold)),
            subtitle: const Text("Ask me anything..."),
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (c) => const ChatDetailScreen(isAi: true, name: "Gemini AI"))),
          ),

          const Divider(),

          // REAL USER CHATS (Connected to Firebase)
          const Padding(padding: EdgeInsets.fromLTRB(20, 10, 20, 10), child: Text("Recent Chats", style: TextStyle(color: Colors.grey, fontWeight: FontWeight.bold))),
          _buildUserTile(context, "Mariyem Sajid", "Tap to chat..."),
          _buildUserTile(context, "Hamza Jamil", "Tap to chat..."),
          _buildUserTile(context, "Syed Nabeel", "Tap to chat..."),
        ],
      ),
    );
  }

  Widget _buildUserTile(BuildContext context, String name, String lastMsg) {
    return ListTile(
      leading: CircleAvatar(backgroundColor: Colors.grey.shade200, child: Text(name[0], style: const TextStyle(color: Colors.black, fontWeight: FontWeight.bold))),
      title: Text(name, style: const TextStyle(fontWeight: FontWeight.bold)),
      subtitle: Text(lastMsg),
      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (c) => ChatDetailScreen(isAi: false, name: name))),
    );
  }
}

// ============================================================================
// 2. CHAT DETAIL SCREEN (Hybrid: Gemini + Firestore)
// ============================================================================
class ChatDetailScreen extends StatefulWidget {
  final bool isAi;
  final String name;
  const ChatDetailScreen({super.key, required this.isAi, required this.name});

  @override
  State<ChatDetailScreen> createState() => _ChatDetailScreenState();
}

class _ChatDetailScreenState extends State<ChatDetailScreen> {
  final TextEditingController _controller = TextEditingController();

  // Local list for AI only (since AI doesn't need database persistence for this demo)
  final List<ChatMessage> _aiMessages = [];
  bool _isAiLoading = false;

  // Gemini Setup
  late final GenerativeModel _model;

  // User Chat Setup
  late String _chatRoomId;
  final String _myEmail = FirebaseAuth.instance.currentUser?.email ?? "anonymous";

  @override
  void initState() {
    super.initState();

    if (widget.isAi) {
      // --- AI MODE SETUP ---
      // 👇 ENSURE YOUR KEY IS CORRECT HERE
      _model = GenerativeModel(model: 'gemini-pro', apiKey: 'AIzaSyDravflbjqxF3es7TFP8V-78Q1DFAaB19Y');
      _aiMessages.add(ChatMessage(text: "Hello! I'm Gemini. How can I help you?", isUser: false));
    } else {
      // --- REAL CHAT MODE SETUP ---
      // Create a unique ID for this chat (e.g., "chat_MariyemSajid")
      // Remove spaces to make it a valid ID
      String sanitizedName = widget.name.replaceAll(' ', '');
      _chatRoomId = "chat_$sanitizedName";
    }
  }

  // SEND MESSAGE LOGIC
  void _sendMessage() async {
    final text = _controller.text.trim();
    if (text.isEmpty) return;
    _controller.clear();

    if (widget.isAi) {
      // ------------------
      // AI LOGIC (Gemini)
      // ------------------
      setState(() {
        _aiMessages.add(ChatMessage(text: text, isUser: true));
        _isAiLoading = true;
      });

      try {
        final content = [Content.text(text)];
        final response = await _model.generateContent(content);
        setState(() {
          _aiMessages.add(ChatMessage(text: response.text ?? "I didn't understand.", isUser: false));
          _isAiLoading = false;
        });
      } catch (e) {
        setState(() {
          _aiMessages.add(ChatMessage(text: "Error: $e", isUser: false));
          _isAiLoading = false;
        });
      }

    } else {
      // ------------------
      // REAL CHAT LOGIC (Firestore)
      // ------------------
      // Save message to Firebase
      await FirebaseFirestore.instance
          .collection('chats')
          .doc(_chatRoomId)
          .collection('messages')
          .add({
        'text': text,
        'sender': _myEmail,
        'timestamp': FieldValue.serverTimestamp(),
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F4F7),
      appBar: AppBar(
        title: Row(
          children: [
            CircleAvatar(radius: 16, backgroundColor: widget.isAi ? Colors.blue : Colors.green, child: Icon(widget.isAi ? Icons.auto_awesome : Icons.person, size: 16, color: Colors.white)),
            const SizedBox(width: 10),
            Text(widget.name, style: const TextStyle(color: Colors.black, fontSize: 16, fontWeight: FontWeight.bold)),
          ],
        ),
        backgroundColor: Colors.white,
        leading: const BackButton(color: Colors.black),
        elevation: 1,
      ),
      body: Column(
        children: [
          // CHAT AREA
          Expanded(
            child: widget.isAi ? _buildAiChatList() : _buildRealChatList(),
          ),

          // INPUT AREA
          Container(
            padding: const EdgeInsets.all(10),
            color: Colors.white,
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: InputDecoration(
                      hintText: "Type a message...",
                      filled: true,
                      fillColor: Colors.grey.shade100,
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(30), borderSide: BorderSide.none),
                      contentPadding: const EdgeInsets.symmetric(horizontal: 20),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                FloatingActionButton(
                  onPressed: _sendMessage,
                  mini: true,
                  backgroundColor: const Color(0xFFFF7043),
                  child: const Icon(Icons.send),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // --- WIDGET FOR AI CHAT (Local List) ---
  Widget _buildAiChatList() {
    return Column(
      children: [
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: _aiMessages.length,
            itemBuilder: (context, index) {
              final msg = _aiMessages[index];
              return _buildMessageBubble(msg.text, msg.isUser);
            },
          ),
        ),
        if (_isAiLoading) const Padding(padding: EdgeInsets.all(8.0), child: CircularProgressIndicator()),
      ],
    );
  }

  // --- WIDGET FOR REAL CHAT (Firestore Stream) ---
  Widget _buildRealChatList() {
    return StreamBuilder<QuerySnapshot>(
      stream: FirebaseFirestore.instance
          .collection('chats')
          .doc(_chatRoomId)
          .collection('messages')
          .orderBy('timestamp', descending: false) // Oldest first (WhatsApp style)
          .snapshots(),
      builder: (context, snapshot) {
        if (snapshot.hasError) return const Center(child: Text("Connection Error"));
        if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());

        final docs = snapshot.data!.docs;

        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: docs.length,
          itemBuilder: (context, index) {
            final data = docs[index].data() as Map<String, dynamic>;
            final String msgText = data['text'] ?? "";
            final String sender = data['sender'] ?? "";

            // It's "Me" if the sender email matches my logged-in email
            final bool isUser = sender == _myEmail;

            return _buildMessageBubble(msgText, isUser);
          },
        );
      },
    );
  }

  // --- COMMON BUBBLE UI ---
  Widget _buildMessageBubble(String text, bool isMe) {
    return Align(
      alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(12),
        constraints: const BoxConstraints(maxWidth: 280),
        decoration: BoxDecoration(
          color: isMe ? const Color(0xFFFF7043) : Colors.white,
          borderRadius: BorderRadius.circular(16).copyWith(
            bottomRight: isMe ? Radius.zero : null,
            bottomLeft: isMe ? null : Radius.zero,
          ),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 4)],
        ),
        child: widget.isAi && !isMe
            ? MarkdownBody(data: text)
            : Text(text, style: TextStyle(color: isMe ? Colors.white : Colors.black87)),
      ),
    );
  }
}

// Simple Model for AI messages
class ChatMessage {
  final String text;
  final bool isUser;
  ChatMessage({required this.text, required this.isUser});
}