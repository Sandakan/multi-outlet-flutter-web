import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models.dart';
import '../providers.dart';
import '../router.dart';

IconData _getFolderIcon(int code) {
  switch (code) {
    case 0xe2a3:
      return Icons.folder_open;
    case 0xe2a2:
      return Icons.folder;
    case 0xe0a1:
      return Icons.assessment;
    case 0xe53c:
      return Icons.receipt;
    case 0xe2a4:
      return Icons.folder_shared;
    default:
      return Icons.folder;
  }
}

// Helper formatting function
String _formatTime(DateTime dt) {
  return '${dt.hour.toString().padLeft(2, '0')}:${dt.minute.toString().padLeft(2, '0')}';
}

// Placeholder empty state
class DetailPlaceholder extends StatelessWidget {
  final String title;
  final String subtitle;

  const DetailPlaceholder({
    super.key,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(32.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  color: const Color(0xFFE5DEFF),
                  borderRadius: BorderRadius.circular(40),
                ),
                child: const Icon(
                  Icons.dashboard_customize_outlined,
                  size: 40,
                  color: Color(0xFF7B55F1),
                ),
              ),
              const SizedBox(height: 24),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF2A2725),
                  fontFamily: 'Outfit',
                ),
              ),
              const SizedBox(height: 8),
              Text(
                subtitle,
                style: const TextStyle(
                  fontSize: 14,
                  color: Color(0xFF7A7572),
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ==========================================
// 1. CHAT DETAIL PANE
// ==========================================

class ChatDetailPane extends ConsumerStatefulWidget {
  final String sessionId;

  const ChatDetailPane({
    super.key,
    required this.sessionId,
  });

  @override
  ConsumerState<ChatDetailPane> createState() => _ChatDetailPaneState();
}

class _ChatDetailPaneState extends ConsumerState<ChatDetailPane> {
  final TextEditingController _textController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  String _activeToggle = 'Chat';

  @override
  void dispose() {
    _textController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _sendMessage() {
    final text = _textController.text.trim();
    if (text.isEmpty) return;

    ref.read(chatSessionsProvider.notifier).sendMessage(widget.sessionId, text);
    _textController.clear();

    // Scroll to bottom
    Future.delayed(const Duration(milliseconds: 100), () {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final chatSessions = ref.watch(chatSessionsProvider);
    final session = chatSessions.firstWhere(
      (s) => s.id == widget.sessionId,
      orElse: () => ChatSession(
        id: 'unknown',
        title: 'Unknown Session',
        subtitle: '',
        timestamp: DateTime.now(),
        messages: [],
      ),
    );

    return Container(
      color: Colors.white,
      child: Column(
        children: [
          // Header
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 20,
                  backgroundColor: const Color(0xFFEAE6E4),
                  child: Text(
                    session.title.substring(0, 1),
                    style: const TextStyle(
                      color: Color(0xFF7B55F1),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        session.title,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF2A2725),
                        ),
                      ),
                      const SizedBox(height: 2),
                      const Row(
                        children: [
                          Icon(Icons.circle, size: 8, color: Colors.green),
                          SizedBox(width: 6),
                          Text(
                            'Online',
                            style: TextStyle(
                              fontSize: 12,
                              color: Color(0xFF7A7572),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                // Toggle Buttons (Chat / Conversations)
                Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF5F3F1),
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: Row(
                    children: [
                      _buildHeaderToggle('Chat'),
                      _buildHeaderToggle('Conversations'),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                IconButton(
                  icon: const Icon(Icons.search, color: Color(0xFF7A7572)),
                  onPressed: () {},
                ),
                IconButton(
                  icon: const Icon(Icons.more_vert, color: Color(0xFF7A7572)),
                  onPressed: () {},
                ),
              ],
            ),
          ),
          const Divider(height: 1, thickness: 1, color: Color(0xFFE5DEFF)),
          // Messages Thread
          Expanded(
            child: ListView.builder(
              controller: _scrollController,
              padding: const EdgeInsets.all(24.0),
              itemCount: session.messages.length,
              itemBuilder: (context, index) {
                final message = session.messages[index];
                return _buildMessageBubble(message, session.id);
              },
            ),
          ),
          const Divider(height: 1, thickness: 1, color: Color(0xFFE5DEFF)),
          // Input Area
          Padding(
            padding: const EdgeInsets.all(24.0),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 18,
                  backgroundColor: const Color(0xFFEAE6E4),
                  child: Text(
                    session.title.substring(0, 1),
                    style: const TextStyle(
                      color: Color(0xFF7B55F1),
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      color: const Color(0xFFF5F3F1),
                      borderRadius: BorderRadius.circular(24),
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    child: Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: _textController,
                            decoration: const InputDecoration(
                              hintText: 'Write a message',
                              hintStyle: TextStyle(color: Color(0xFF7A7572), fontSize: 14),
                              border: InputBorder.none,
                              contentPadding: EdgeInsets.symmetric(vertical: 12.0),
                            ),
                            style: const TextStyle(fontSize: 14, color: Color(0xFF2A2725)),
                            onSubmitted: (_) => _sendMessage(),
                          ),
                        ),
                        const Icon(Icons.mic_none_rounded, color: Color(0xFF7A7572), size: 20),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Container(
                  decoration: const BoxDecoration(
                    color: Color(0xFF7B55F1),
                    shape: BoxShape.circle,
                  ),
                  child: IconButton(
                    icon: const Icon(Icons.send_rounded, color: Colors.white, size: 18),
                    onPressed: _sendMessage,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeaderToggle(String title) {
    final isActive = _activeToggle == title;
    return GestureDetector(
      onTap: () => setState(() => _activeToggle = title),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isActive ? const Color(0xFF2A2725) : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          title,
          style: TextStyle(
            color: isActive ? Colors.white : const Color(0xFF7A7572),
            fontSize: 13,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  Widget _buildMessageBubble(Message msg, String sessionId) {
    final alignment = msg.isUser ? CrossAxisAlignment.end : CrossAxisAlignment.start;
    final bubbleColor = msg.isUser ? const Color(0xFFE5DEFF) : const Color(0xFFF5F3F1);
    final textColor = const Color(0xFF2A2725);

    final showMockImages = sessionId == 'vanessa_m' && msg.id == 'v4';

    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: Column(
        crossAxisAlignment: alignment,
        children: [
          Container(
            constraints: BoxConstraints(
              maxWidth: MediaQuery.of(context).size.width * 0.4,
            ),
            padding: const EdgeInsets.all(16.0),
            decoration: BoxDecoration(
              color: bubbleColor,
              borderRadius: BorderRadius.only(
                topLeft: const Radius.circular(16),
                topRight: const Radius.circular(16),
                bottomLeft: Radius.circular(msg.isUser ? 16 : 4),
                bottomRight: Radius.circular(msg.isUser ? 4 : 16),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  msg.text,
                  style: TextStyle(
                    color: textColor,
                    fontSize: 14,
                    height: 1.4,
                  ),
                ),
                if (showMockImages) ...[
                  const SizedBox(height: 12),
                  // Mock image grid mimicking Vanessa's chat screenshot
                  SizedBox(
                    height: 160,
                    width: 280,
                    child: GridView.count(
                      crossAxisCount: 2,
                      mainAxisSpacing: 8,
                      crossAxisSpacing: 8,
                      physics: const NeverScrollableScrollPhysics(),
                      children: [
                        _buildMockImageContainer(
                          'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=100',
                          const Color(0xFFFFCC80),
                        ),
                        _buildMockImageContainer(
                          'https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=100',
                          const Color(0xFFF48FB1),
                        ),
                        _buildMockImageContainer(
                          'https://images.unsplash.com/photo-1544005313-94ddf0286df2?w=100',
                          const Color(0xFF80CBC4),
                        ),
                        _buildMockImageOverlayContainer(
                          'https://images.unsplash.com/photo-1506794778202-cad84cf45f1d?w=100',
                          const Color(0xFF9FA8DA),
                          '+3',
                        ),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(height: 4),
          Text(
            _formatTime(msg.timestamp),
            style: const TextStyle(
              fontSize: 10,
              color: Color(0xFF7A7572),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMockImageContainer(String url, Color fallbackColor) {
    return Container(
      decoration: BoxDecoration(
        color: fallbackColor,
        borderRadius: BorderRadius.circular(8),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: Image.network(
          url,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) {
            return const Center(child: Icon(Icons.image, color: Colors.white));
          },
        ),
      ),
    );
  }

  Widget _buildMockImageOverlayContainer(String url, Color fallbackColor, String overlayText) {
    return Stack(
      fit: StackFit.expand,
      children: [
        _buildMockImageContainer(url, fallbackColor),
        Container(
          decoration: BoxDecoration(
            color: Colors.black.withOpacity(0.5),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Center(
            child: Text(
              overlayText,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

// ==========================================
// 2. FOLDER DETAIL PANE
// ==========================================

class FolderDetailPane extends ConsumerWidget {
  final String folderId;

  const FolderDetailPane({
    super.key,
    required this.folderId,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final folders = ref.watch(foldersProvider);
    final folder = folders.firstWhere(
      (f) => f.id == folderId,
      orElse: () => FolderItem(
        id: 'unknown',
        name: 'Unknown Folder',
        description: '',
        fileCount: 0,
        size: '',
        iconCode: 0,
        files: [],
      ),
    );

    return Container(
      color: Colors.white,
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Row(
            children: [
              Icon(
                _getFolderIcon(folder.iconCode),
                color: const Color(0xFF7B55F1),
                size: 36,
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      folder.name,
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF2A2725),
                        fontFamily: 'Outfit',
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${folder.fileCount} items • ${folder.size} total size',
                      style: const TextStyle(
                        fontSize: 13,
                        color: Color(0xFF7A7572),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            folder.description,
            style: const TextStyle(
              fontSize: 14,
              color: Color(0xFF7A7572),
            ),
          ),
          const SizedBox(height: 24),
          const Divider(height: 1, thickness: 1, color: Color(0xFFE5DEFF)),
          const SizedBox(height: 16),
          const Text(
            'Files',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Color(0xFF2A2725),
            ),
          ),
          const SizedBox(height: 12),
          Expanded(
            child: ListView.builder(
              itemCount: folder.files.length,
              itemBuilder: (context, index) {
                final file = folder.files[index];
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8.0),
                  child: Container(
                    decoration: BoxDecoration(
                      color: const Color(0xFFF5F3F1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    padding: const EdgeInsets.all(12.0),
                    child: Row(
                      children: [
                        const Icon(Icons.insert_drive_file_outlined, color: Color(0xFF7B55F1)),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Text(
                            file,
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              color: Color(0xFF2A2725),
                            ),
                          ),
                        ),
                        IconButton(
                          icon: const Icon(Icons.download_rounded, color: Color(0xFF7A7572), size: 20),
                          onPressed: () {},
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
    );
  }
}

// ==========================================
// 3. CONTACT DETAIL PANE
// ==========================================

class ContactDetailPane extends ConsumerWidget {
  final String contactId;

  const ContactDetailPane({
    super.key,
    required this.contactId,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final contacts = ref.watch(contactsProvider);
    final contact = contacts.firstWhere(
      (c) => c.id == contactId,
      orElse: () => ContactItem(
        id: 'unknown',
        name: 'Unknown Contact',
        email: '',
        phone: '',
        avatarColorValue: 0xFF9E9E9E,
        jobTitle: '',
        bio: '',
      ),
    );

    return Container(
      color: Colors.white,
      padding: const EdgeInsets.all(32.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              IconButton(
                icon: const Icon(Icons.edit_outlined, color: Color(0xFF7A7572)),
                onPressed: () {
                  ContactEditRoute(id: contact.id).go(context);
                },
                tooltip: 'Edit Contact',
              ),
            ],
          ),
          Center(
            child: Column(
              children: [
                CircleAvatar(
                  radius: 56,
                  backgroundColor: Color(contact.avatarColorValue),
                  child: Text(
                    contact.name.substring(0, 1),
                    style: const TextStyle(
                      fontSize: 36,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  contact.name,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF2A2725),
                    fontFamily: 'Outfit',
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  contact.jobTitle,
                  style: const TextStyle(
                    fontSize: 14,
                    color: Color(0xFF7A7572),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 32),
          const Divider(height: 1, thickness: 1, color: Color(0xFFE5DEFF)),
          const SizedBox(height: 24),
          const Text(
            'Bio',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Color(0xFF2A2725),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            contact.bio,
            style: const TextStyle(
              fontSize: 14,
              color: Color(0xFF7A7572),
              height: 1.5,
            ),
          ),
          const SizedBox(height: 24),
          const Text(
            'Contact Information',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Color(0xFF2A2725),
            ),
          ),
          const SizedBox(height: 12),
          _buildInfoRow(Icons.email_outlined, 'Email', contact.email),
          _buildInfoRow(Icons.phone_outlined, 'Phone', contact.phone),
          const Spacer(),
          // Action Buttons
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: () {
                    // Navigate to the messages branch, selecting this contact's conversation
                    MessageDetailRoute(id: contact.id).go(context);
                  },
                  icon: const Icon(Icons.chat_bubble_outline_rounded, size: 18),
                  label: const Text('Send Message'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF7B55F1),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.phone_rounded, size: 18),
                  label: const Text('Call'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: const Color(0xFF2A2725),
                    side: const BorderSide(color: Color(0xFFEAE6E4)),
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          Icon(icon, color: const Color(0xFF7A7572), size: 20),
          const SizedBox(width: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: const TextStyle(
                  fontSize: 11,
                  color: Color(0xFF7A7572),
                ),
              ),
              const SizedBox(height: 2),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: Color(0xFF2A2725),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class ContactEditPane extends ConsumerStatefulWidget {
  final String contactId;

  const ContactEditPane({
    super.key,
    required this.contactId,
  });

  @override
  ConsumerState<ContactEditPane> createState() => _ContactEditPaneState();
}

class _ContactEditPaneState extends ConsumerState<ContactEditPane> {
  late TextEditingController _nameController;
  late TextEditingController _jobTitleController;
  late TextEditingController _emailController;
  late TextEditingController _phoneController;
  late TextEditingController _bioController;

  @override
  void initState() {
    super.initState();
    final contacts = ref.read(contactsProvider);
    final contact = contacts.firstWhere((c) => c.id == widget.contactId);

    _nameController = TextEditingController(text: contact.name);
    _jobTitleController = TextEditingController(text: contact.jobTitle);
    _emailController = TextEditingController(text: contact.email);
    _phoneController = TextEditingController(text: contact.phone);
    _bioController = TextEditingController(text: contact.bio);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _jobTitleController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _bioController.dispose();
    super.dispose();
  }

  void _goBack() {
    ContactDetailRoute(id: widget.contactId).go(context);
  }

  @override
  Widget build(BuildContext context) {

    return Container(
      color: Colors.white,
      padding: const EdgeInsets.all(32.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              IconButton(
                icon: const Icon(Icons.arrow_back, color: Color(0xFF2A2725)),
                onPressed: _goBack,
              ),
              const SizedBox(width: 8),
              const Text(
                'Edit Profile',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF2A2725),
                  fontFamily: 'Outfit',
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          const Divider(height: 1, thickness: 1, color: Color(0xFFE5DEFF)),
          const SizedBox(height: 24),
          Expanded(
            child: ListView(
              children: [
                _buildTextField(label: 'Full Name', controller: _nameController),
                const SizedBox(height: 16),
                _buildTextField(label: 'Job Title', controller: _jobTitleController),
                const SizedBox(height: 16),
                _buildTextField(label: 'Email Address', controller: _emailController, keyboardType: TextInputType.emailAddress),
                const SizedBox(height: 16),
                _buildTextField(label: 'Phone Number', controller: _phoneController, keyboardType: TextInputType.phone),
                const SizedBox(height: 16),
                _buildTextField(label: 'Bio', controller: _bioController, maxLines: 4),
              ],
            ),
          ),
          const SizedBox(height: 16),
          const Divider(height: 1, thickness: 1, color: Color(0xFFE5DEFF)),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              OutlinedButton(
                onPressed: _goBack,
                style: OutlinedButton.styleFrom(
                  foregroundColor: const Color(0xFF2A2725),
                  side: const BorderSide(color: Color(0xFFEAE6E4)),
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text('Cancel'),
              ),
              const SizedBox(width: 16),
              ElevatedButton(
                onPressed: _goBack,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF7B55F1),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text('Save Changes'),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTextField({
    required String label,
    required TextEditingController controller,
    TextInputType keyboardType = TextInputType.text,
    int maxLines = 1,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.bold,
            color: Color(0xFF7A7572),
          ),
        ),
        const SizedBox(height: 6),
        TextField(
          controller: controller,
          keyboardType: keyboardType,
          maxLines: maxLines,
          style: const TextStyle(color: Color(0xFF2A2725), fontSize: 14),
          decoration: InputDecoration(
            filled: true,
            fillColor: const Color(0xFFF5F3F1),
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide.none,
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: Color(0xFF7B55F1), width: 1.5),
            ),
          ),
        ),
      ],
    );
  }
}
