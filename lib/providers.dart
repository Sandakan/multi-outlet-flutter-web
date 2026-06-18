import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'models.dart';

final chatSessionsProvider = NotifierProvider<ChatSessionsNotifier, List<ChatSession>>(() {
  return ChatSessionsNotifier();
});

final foldersProvider = Provider<List<FolderItem>>((ref) {
  return [
    FolderItem(
      id: 'work_inbox',
      name: 'Work Inbox',
      description: 'Primary company and client correspondences',
      fileCount: 12,
      size: '34 MB',
      iconCode: 0xe2a3, // Icons.folder_open
      files: [
        'Q3_Roadmap_Proposal.pdf',
        'Spring_Launch_Feedback.docx',
        'Nolas_Brand_Guidelines_v2.pdf',
        'Project_Requirements.txt',
      ],
    ),
    FolderItem(
      id: 'nolas_app',
      name: 'Nolas App Design',
      description: 'Screenshots, UI assets, and client specs',
      fileCount: 28,
      size: '142 MB',
      iconCode: 0xe2a2, // Icons.folder
      files: [
        'home_screen_mockup.png',
        'settings_flow_wireframe.pdf',
        'avatar_placeholders_pack.zip',
        'color_palette_specs.ase',
      ],
    ),
    FolderItem(
      id: 'performance_reports',
      name: 'Performance Reports',
      description: 'Lighthouse, Flutter Web, and load test exports',
      fileCount: 5,
      size: '8.4 MB',
      iconCode: 0xe0a1, // Icons.assessment
      files: [
        'flutter_web_canvas_load_test.csv',
        'lighthouse_seo_audit.html',
        'rendering_pipeline_metrics.xlsx',
      ],
    ),
    FolderItem(
      id: 'invoices',
      name: 'Invoices & Receipts',
      description: 'Monthly billing and subcontractor logs',
      fileCount: 19,
      size: '4.2 MB',
      iconCode: 0xe53c, // Icons.receipt
      files: [
        'INV-2026-004-design.pdf',
        'INV-2026-005-dev.pdf',
        'Server_Hosting_Receipt_June.pdf',
      ],
    ),
    FolderItem(
      id: 'personal',
      name: 'Personal Stuff',
      description: 'Travel receipts, resume drafts, and resources',
      fileCount: 15,
      size: '48 MB',
      iconCode: 0xe2a4, // Icons.folder_shared
      files: [
        'My_Resume_2026_Tech.pdf',
        'Flight_Booking_Frankfurt.pdf',
        'Conference_Ticket_FlutterGlobal.pdf',
      ],
    ),
  ];
});

final contactsProvider = Provider<List<ContactItem>>((ref) {
  return [
    ContactItem(
      id: 'vanessa_m',
      name: 'Vanessa Mihalic',
      email: 'vanessa.m@nolasapp.io',
      phone: '+49 157 889211',
      avatarColorValue: 0xFF7B55F1, // Purple
      jobTitle: 'Product Designer',
      bio: 'Designing beautiful mobile and web apps. Currently leads product layout for Nolas Lifespace.',
    ),
    ContactItem(
      id: 'alan_w',
      name: 'Alan Wright',
      email: 'alan.wright@designers.org',
      phone: '+44 20 7946 0912',
      avatarColorValue: 0xFFFF9800, // Orange
      jobTitle: 'Lead Developer',
      bio: 'System architect and Dart lover. Specializes in responsive web solutions.',
    ),
    ContactItem(
      id: 'stephan_w',
      name: 'Stephan Wagner',
      email: 'stephan.w@hotfonts.de',
      phone: '+49 89 201938',
      avatarColorValue: 0xFF009688, // Teal
      jobTitle: 'Font Developer',
      bio: 'Typography expert and digital artist.',
    ),
    ContactItem(
      id: 'roseanne_c',
      name: 'Roseanne Conner',
      email: 'roseanne.c@freelance.net',
      phone: '+1 312 555 0143',
      avatarColorValue: 0xFFE91E63, // Pink
      jobTitle: 'UX Copywriter',
      bio: 'Microcopy developer with a passion for user research.',
    ),
    ContactItem(
      id: 'steffan_k',
      name: 'Steffan Kohde',
      email: 'steffan.k@nolasapp.io',
      phone: '+49 30 923847',
      avatarColorValue: 0xFF4CAF50, // Green
      jobTitle: 'Project Manager',
      bio: 'Coordinating schedules and deliveries for Nolas Lifespaces.',
    ),
  ];
});

class ChatSessionsNotifier extends Notifier<List<ChatSession>> {
  @override
  List<ChatSession> build() {
    return _getInitialSessions();
  }

  void sendMessage(String sessionId, String text) {
    state = state.map((session) {
      if (session.id == sessionId) {
        final newMsg = Message(
          id: DateTime.now().millisecondsSinceEpoch.toString(),
          senderName: 'Me',
          text: text,
          timestamp: DateTime.now(),
          isUser: true,
        );
        return session.copyWith(
          messages: [...session.messages, newMsg],
          subtitle: 'You: $text',
          timestamp: DateTime.now(),
        );
      }
      return session;
    }).toList();

    // Trigger simulated reply after 1.5 seconds
    Future.delayed(const Duration(milliseconds: 1500), () {
      _simulatedReply(sessionId, text);
    });
  }

  void _simulatedReply(String sessionId, String userText) {
    // Check if session still exists
    final index = state.indexWhere((s) => s.id == sessionId);
    if (index == -1) return;

    final replies = [
      "One sec, checking the dashboard stats right now.",
      "Got it! Thanks for the update.",
      "Let me review this report with the team.",
      "I'm on it! Will send you an update when it's done.",
      "Can we discuss this in tomorrow's standup?",
    ];
    // Select reply deterministically based on message length
    final randomReply = replies[userText.length % replies.length];

    state = state.map((s) {
      if (s.id == sessionId) {
        final newMsg = Message(
          id: DateTime.now().millisecondsSinceEpoch.toString(),
          senderName: s.title.split(',')[0].trim(),
          text: randomReply,
          timestamp: DateTime.now(),
          isUser: false,
        );
        return s.copyWith(
          messages: [...s.messages, newMsg],
          subtitle: randomReply,
          timestamp: DateTime.now(),
        );
      }
      return s;
    }).toList();
  }

  List<ChatSession> _getInitialSessions() {
    final now = DateTime.now();
    return [
      ChatSession(
        id: 'aok_berlin',
        title: 'AOK Berlin',
        subtitle: 'Erhöhung der Krankenversicherungs... Die Beiträge werden ab 1. Oktober von 87,9...',
        timestamp: now.subtract(const Duration(minutes: 22)),
        unreadCount: 1,
        messages: [
          Message(
            id: 'aok1',
            senderName: 'AOK Berlin',
            text: 'Erhöhung der Krankenversicherungsbeiträge ab Oktober.',
            timestamp: now.subtract(const Duration(hours: 1)),
            isUser: false,
          ),
          Message(
            id: 'aok2',
            senderName: 'AOK Berlin',
            text: 'Die Beiträge werden ab 1. Oktober von 87,90 € auf 92,30 € angehoben.',
            timestamp: now.subtract(const Duration(minutes: 22)),
            isUser: false,
          ),
        ],
      ),
      ChatSession(
        id: 'vanessa_m',
        title: 'Vanessa Mihalic',
        subtitle: 'Ok sure, I\'ll take care of it. I\'ll send you an update when it\'s done.',
        timestamp: now.subtract(const Duration(hours: 2)),
        unreadCount: 0,
        messages: [
          Message(
            id: 'v1',
            senderName: 'Vanessa Mihalic',
            text: 'one sec...',
            timestamp: now.subtract(const Duration(hours: 3)),
            isUser: false,
          ),
          Message(
            id: 'v2',
            senderName: 'Vanessa Mihalic',
            text: 'I just opened it.\nLooks great at first glance!\n\nBut the statistics widget takes quite a while to load. Do you know if it\'s already being cached?\n\nIf not, here\'s the performance report for it: epostbox.de/performance-report/',
            timestamp: now.subtract(const Duration(hours: 3)),
            isUser: false,
          ),
          Message(
            id: 'v3',
            senderName: 'Me',
            text: 'Perfect, thanks!',
            timestamp: now.subtract(const Duration(hours: 2, minutes: 40)),
            isUser: true,
          ),
          Message(
            id: 'v4',
            senderName: 'Me',
            text: 'Hi Vanessa, do you remember these photos we talked about after lunch on friday?',
            timestamp: now.subtract(const Duration(hours: 2, minutes: 20)),
            isUser: true,
            // We can pass empty for now, detail screen will render mock images automatically for Vanessa
          ),
          Message(
            id: 'v5',
            senderName: 'Vanessa Mihalic',
            text: 'Ok sure, I\'ll take care of it. I\'ll send you an update when it\'s done.',
            timestamp: now.subtract(const Duration(hours: 2)),
            isUser: false,
          ),
        ],
      ),
      ChatSession(
        id: 'martin_group',
        title: 'Martin, Vanessa, Steffan',
        subtitle: 'Vanessa: Have a nice day guys',
        timestamp: now.subtract(const Duration(hours: 4)),
        unreadCount: 6,
        messages: [
          Message(
            id: 'mg1',
            senderName: 'Martin',
            text: 'Hi guys, are we meeting today?',
            timestamp: now.subtract(const Duration(hours: 5)),
            isUser: false,
          ),
          Message(
            id: 'mg2',
            senderName: 'Steffan',
            text: 'Yes, 4 PM at the usual place.',
            timestamp: now.subtract(const Duration(hours: 4, minutes: 30)),
            isUser: false,
          ),
          Message(
            id: 'mg3',
            senderName: 'Vanessa',
            text: 'Have a nice day guys',
            timestamp: now.subtract(const Duration(hours: 4)),
            isUser: false,
          ),
        ],
      ),
      ChatSession(
        id: 'roseanne_c',
        title: 'Roseanne Conner',
        subtitle: 'Ja, finde ich auch. Aber das hätte man früh...',
        timestamp: now.subtract(const Duration(hours: 6)),
        unreadCount: 0,
        messages: [
          Message(
            id: 'rc1',
            senderName: 'Roseanne Conner',
            text: 'Haben wir die Übersetzung für die Nolas-App fertiggestellt?',
            timestamp: now.subtract(const Duration(hours: 7)),
            isUser: false,
          ),
          Message(
            id: 'rc2',
            senderName: 'Me',
            text: 'Ja, ich habe sie gestern hochgeladen.',
            timestamp: now.subtract(const Duration(hours: 6, minutes: 30)),
            isUser: true,
          ),
          Message(
            id: 'rc3',
            senderName: 'Roseanne Conner',
            text: 'Ja, finde ich auch. Aber das hätte man früher ankündigen sollen.',
            timestamp: now.subtract(const Duration(hours: 6)),
            isUser: false,
          ),
        ],
      ),
      ChatSession(
        id: 'stephan_w',
        title: 'Stephan Wagner',
        subtitle: 'Hot Font Deals. Starting from 01.11.24 your subscription will...',
        timestamp: now.subtract(const Duration(hours: 8)),
        unreadCount: 0,
        messages: [
          Message(
            id: 'sw1',
            senderName: 'Stephan Wagner',
            text: 'Hot Font Deals. Starting from 01.11.24 your subscription will renew at the standard price.',
            timestamp: now.subtract(const Duration(hours: 8)),
            isUser: false,
          ),
        ],
      ),
      ChatSession(
        id: 'vanessa_group',
        title: 'Vanessa, Steffan, Achim...',
        subtitle: 'Launch date of the Nolas App. The money will be deducted from your acc...',
        timestamp: now.subtract(const Duration(days: 1)),
        unreadCount: 3,
        messages: [
          Message(
            id: 'vg1',
            senderName: 'Achim',
            text: 'Launch date of the Nolas App has been set!',
            timestamp: now.subtract(const Duration(days: 1)),
            isUser: false,
          ),
          Message(
            id: 'vg2',
            senderName: 'Steffan',
            text: 'The money will be deducted from your account automatically.',
            timestamp: now.subtract(const Duration(days: 1)),
            isUser: false,
          ),
        ],
      ),
      ChatSession(
        id: 'alan_w',
        title: 'Alan Wright',
        subtitle: 'You: Yes, das passt!',
        timestamp: now.subtract(const Duration(days: 2)),
        unreadCount: 0,
        messages: [
          Message(
            id: 'aw1',
            senderName: 'Alan Wright',
            text: 'Can we build the web app using canvaskit render mode?',
            timestamp: now.subtract(const Duration(days: 2, hours: 2)),
            isUser: false,
          ),
          Message(
            id: 'aw2',
            senderName: 'Me',
            text: 'Yes, das passt!',
            timestamp: now.subtract(const Duration(days: 2)),
            isUser: true,
          ),
        ],
      ),
    ];
  }
}
