import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers.dart';
import '../router.dart';
import 'detail_pane.dart';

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

// ==========================================
// 1. MESSAGES THREE PANE LAYOUT & LIST
// ==========================================

class MessagesThreePaneLayout extends ConsumerWidget {
  final String? selectedId;

  const MessagesThreePaneLayout({
    super.key,
    required this.selectedId,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Row(
      children: [
        // List Pane (Pane 2)
        Container(
          width: 360,
          color: const Color(0xFFF5F3F1),
          child: MessagesListPane(selectedId: selectedId),
        ),
        const VerticalDivider(width: 1, thickness: 1, color: Color(0xFFE5DEFF)),
        // Detail Pane (Pane 3)
        Expanded(
          child: selectedId == null
              ? const DetailPlaceholder(title: 'Select a conversation', subtitle: 'Choose a thread from the list to view the message details.')
              : ChatDetailPane(sessionId: selectedId!),
        ),
      ],
    );
  }
}

class MessagesListPane extends ConsumerStatefulWidget {
  final String? selectedId;

  const MessagesListPane({
    super.key,
    required this.selectedId,
  });

  @override
  ConsumerState<MessagesListPane> createState() => _MessagesListPaneState();
}

class _MessagesListPaneState extends ConsumerState<MessagesListPane> {
  String _activeTab = 'Inbox';

  @override
  Widget build(BuildContext context) {
    final chatSessions = ref.watch(chatSessionsProvider);

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Stack(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 24),
              // Header
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Communication',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF2A2725),
                        fontFamily: 'Outfit',
                      ),
                    ),
                    Row(
                      children: [
                        IconButton(
                          icon: const Icon(Icons.search, color: Color(0xFF7A7572)),
                          onPressed: () {},
                        ),
                        IconButton(
                          icon: const Icon(Icons.more_vert, color: Color(0xFF7A7572)),
                          onPressed: () {},
                        ),
                      ],
                    )
                  ],
                ),
              ),
              const SizedBox(height: 12),
              // Tabs
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Row(
                  children: [
                    _buildTab('Inbox'),
                    _buildTab('Drafts'),
                    _buildTab('Trash'),
                    const Spacer(),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: const Color(0xFFE5DEFF)),
                      ),
                      child: const Row(
                        children: [
                          Text('All', style: TextStyle(fontSize: 12, color: Color(0xFF2A2725), fontWeight: FontWeight.w500)),
                          Icon(Icons.keyboard_arrow_down, size: 16, color: Color(0xFF7A7572)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                child: Text(
                  'Today',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFF7A7572).withOpacity(0.8),
                    letterSpacing: 0.5,
                  ),
                ),
              ),
              // List
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                  itemCount: chatSessions.length,
                  itemBuilder: (context, index) {
                    final session = chatSessions[index];
                    final isSelected = widget.selectedId == session.id;

                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 4.0),
                      child: InkWell(
                        onTap: () {
                          // Navigate to detail route using type-safe routes
                          MessageDetailRoute(id: session.id).go(context);
                        },
                        borderRadius: BorderRadius.circular(16),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 150),
                          padding: const EdgeInsets.all(12.0),
                          decoration: BoxDecoration(
                            color: isSelected ? Colors.white : Colors.transparent,
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Avatar with Badge
                              Stack(
                                clipBehavior: Clip.none,
                                children: [
                                  CircleAvatar(
                                    radius: 20,
                                    backgroundColor: isSelected ? const Color(0xFFE5DEFF) : const Color(0xFFEAE6E4),
                                    child: Text(
                                      session.title.substring(0, 1),
                                      style: const TextStyle(
                                        color: Color(0xFF7B55F1),
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                  if (session.unreadCount > 0)
                                    Positioned(
                                      top: -4,
                                      right: -4,
                                      child: Container(
                                        padding: const EdgeInsets.all(4),
                                        decoration: const BoxDecoration(
                                          color: Color(0xFF7B55F1),
                                          shape: BoxShape.circle,
                                        ),
                                        constraints: const BoxConstraints(
                                          minWidth: 16,
                                          minHeight: 16,
                                        ),
                                        child: Text(
                                          '${session.unreadCount}',
                                          style: const TextStyle(
                                            color: Colors.white,
                                            fontSize: 9,
                                            fontWeight: FontWeight.bold,
                                          ),
                                          textAlign: TextAlign.center,
                                        ),
                                      ),
                                    ),
                                ],
                              ),
                              const SizedBox(width: 12),
                              // Info
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Expanded(
                                          child: Text(
                                            session.title,
                                            style: TextStyle(
                                              fontWeight: session.unreadCount > 0 ? FontWeight.bold : FontWeight.w600,
                                              fontSize: 14,
                                              color: const Color(0xFF2A2725),
                                            ),
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        ),
                                        Text(
                                          _formatTime(session.timestamp),
                                          style: const TextStyle(
                                            fontSize: 11,
                                            color: Color(0xFF7A7572),
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      session.subtitle,
                                      style: TextStyle(
                                        fontSize: 13,
                                        color: session.unreadCount > 0
                                            ? const Color(0xFF2A2725)
                                            : const Color(0xFF7A7572),
                                        fontWeight: session.unreadCount > 0 ? FontWeight.w500 : FontWeight.normal,
                                      ),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
          // Floating Action Button
          Positioned(
            bottom: 24,
            right: 24,
            child: FloatingActionButton(
              onPressed: () {},
              backgroundColor: const Color(0xFF2A2725),
              elevation: 4,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
              child: const Icon(Icons.edit, color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTab(String label) {
    final isActive = _activeTab == label;
    return GestureDetector(
      onTap: () => setState(() => _activeTab = label),
      child: Container(
        margin: const EdgeInsets.only(right: 8),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: isActive ? const Color(0xFF2A2725) : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isActive ? Colors.white : const Color(0xFF7A7572),
            fontSize: 13,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}

// ==========================================
// 2. FOLDERS THREE PANE LAYOUT & LIST
// ==========================================

class FoldersThreePaneLayout extends ConsumerWidget {
  final String? selectedId;

  const FoldersThreePaneLayout({
    super.key,
    required this.selectedId,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Row(
      children: [
        Container(
          width: 360,
          color: const Color(0xFFF5F3F1),
          child: FoldersListPane(selectedId: selectedId),
        ),
        const VerticalDivider(width: 1, thickness: 1, color: Color(0xFFE5DEFF)),
        Expanded(
          child: selectedId == null
              ? const DetailPlaceholder(title: 'Select a folder', subtitle: 'Choose a folder from the list to view its files and configuration details.')
              : FolderDetailPane(folderId: selectedId!),
        ),
      ],
    );
  }
}

class FoldersListPane extends ConsumerStatefulWidget {
  final String? selectedId;

  const FoldersListPane({
    super.key,
    required this.selectedId,
  });

  @override
  ConsumerState<FoldersListPane> createState() => _FoldersListPaneState();
}

class _FoldersListPaneState extends ConsumerState<FoldersListPane> {
  String _activeTab = 'All';

  @override
  Widget build(BuildContext context) {
    final folders = ref.watch(foldersProvider);

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 24),
          // Header
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Folders',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF2A2725),
                    fontFamily: 'Outfit',
                  ),
                ),
                Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.search, color: Color(0xFF7A7572)),
                      onPressed: () {},
                    ),
                    IconButton(
                      icon: const Icon(Icons.add, color: Color(0xFF7A7572)),
                      onPressed: () {},
                    ),
                  ],
                )
              ],
            ),
          ),
          const SizedBox(height: 12),
          // Tabs
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Row(
              children: [
                _buildTab('All'),
                _buildTab('Shared'),
                _buildTab('Starred'),
              ],
            ),
          ),
          const SizedBox(height: 16),
          // List
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              itemCount: folders.length,
              itemBuilder: (context, index) {
                final folder = folders[index];
                final isSelected = widget.selectedId == folder.id;

                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4.0),
                  child: InkWell(
                    onTap: () {
                      FolderDetailRoute(id: folder.id).go(context);
                    },
                    borderRadius: BorderRadius.circular(16),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 150),
                      padding: const EdgeInsets.all(12.0),
                      decoration: BoxDecoration(
                        color: isSelected ? Colors.white : Colors.transparent,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            _getFolderIcon(folder.iconCode),
                            color: const Color(0xFF7B55F1),
                            size: 28,
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  folder.name,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w600,
                                    fontSize: 14,
                                    color: Color(0xFF2A2725),
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  '${folder.fileCount} files • ${folder.size}',
                                  style: const TextStyle(
                                    fontSize: 12,
                                    color: Color(0xFF7A7572),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const Icon(Icons.arrow_forward_ios_rounded, size: 12, color: Color(0xFF7A7572)),
                        ],
                      ),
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

  Widget _buildTab(String label) {
    final isActive = _activeTab == label;
    return GestureDetector(
      onTap: () => setState(() => _activeTab = label),
      child: Container(
        margin: const EdgeInsets.only(right: 8),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: isActive ? const Color(0xFF2A2725) : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isActive ? Colors.white : const Color(0xFF7A7572),
            fontSize: 13,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}

// ==========================================
// 3. CONTACTS THREE PANE LAYOUT & LIST
// ==========================================

class ContactsThreePaneLayout extends ConsumerWidget {
  final String? selectedId;
  final bool isEditing;

  const ContactsThreePaneLayout({
    super.key,
    required this.selectedId,
    this.isEditing = false,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Row(
      children: [
        Container(
          width: 360,
          color: const Color(0xFFF5F3F1),
          child: ContactsListPane(selectedId: selectedId),
        ),
        const VerticalDivider(width: 1, thickness: 1, color: Color(0xFFE5DEFF)),
        Expanded(
          child: selectedId == null
              ? const DetailPlaceholder(title: 'Select a contact', subtitle: 'Choose a profile from the list to view detailed contact card and action flows.')
              : (isEditing
                  ? ContactEditPane(contactId: selectedId!)
                  : ContactDetailPane(contactId: selectedId!)),
        ),
      ],
    );
  }
}

class ContactsListPane extends ConsumerStatefulWidget {
  final String? selectedId;

  const ContactsListPane({
    super.key,
    required this.selectedId,
  });

  @override
  ConsumerState<ContactsListPane> createState() => _ContactsListPaneState();
}

class _ContactsListPaneState extends ConsumerState<ContactsListPane> {
  String _activeTab = 'All';

  @override
  Widget build(BuildContext context) {
    final contacts = ref.watch(contactsProvider);

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 24),
          // Header
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Contacts',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF2A2725),
                    fontFamily: 'Outfit',
                  ),
                ),
                Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.search, color: Color(0xFF7A7572)),
                      onPressed: () {},
                    ),
                    IconButton(
                      icon: const Icon(Icons.person_add_alt_1_outlined, color: Color(0xFF7A7572)),
                      onPressed: () {},
                    ),
                  ],
                )
              ],
            ),
          ),
          const SizedBox(height: 12),
          // Tabs
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Row(
              children: [
                _buildTab('All'),
                _buildTab('Frequent'),
                _buildTab('Groups'),
              ],
            ),
          ),
          const SizedBox(height: 16),
          // List
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              itemCount: contacts.length,
              itemBuilder: (context, index) {
                final contact = contacts[index];
                final isSelected = widget.selectedId == contact.id;

                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4.0),
                  child: InkWell(
                    onTap: () {
                      ContactDetailRoute(id: contact.id).go(context);
                    },
                    borderRadius: BorderRadius.circular(16),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 150),
                      padding: const EdgeInsets.all(12.0),
                      decoration: BoxDecoration(
                        color: isSelected ? Colors.white : Colors.transparent,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Row(
                        children: [
                          CircleAvatar(
                            radius: 20,
                            backgroundColor: Color(contact.avatarColorValue),
                            child: Text(
                              contact.name.substring(0, 1),
                              style: const TextStyle(
                                color: Colors.white,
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
                                  contact.name,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w600,
                                    fontSize: 14,
                                    color: Color(0xFF2A2725),
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  contact.jobTitle,
                                  style: const TextStyle(
                                    fontSize: 12,
                                    color: Color(0xFF7A7572),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const Icon(Icons.arrow_forward_ios_rounded, size: 12, color: Color(0xFF7A7572)),
                        ],
                      ),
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

  Widget _buildTab(String label) {
    final isActive = _activeTab == label;
    return GestureDetector(
      onTap: () => setState(() => _activeTab = label),
      child: Container(
        margin: const EdgeInsets.only(right: 8),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: isActive ? const Color(0xFF2A2725) : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isActive ? Colors.white : const Color(0xFF7A7572),
            fontSize: 13,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}
