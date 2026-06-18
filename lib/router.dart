import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'main_layout.dart';
import 'widgets/list_pane.dart';

part 'router.g.dart';

final goRouter = GoRouter(
  initialLocation: '/messages',
  routes: $appRoutes,
  debugLogDiagnostics: true,
);

@TypedStatefulShellRoute<AppShellRouteData>(
  branches: <TypedStatefulShellBranch<StatefulShellBranchData>>[
    TypedStatefulShellBranch<MessagesBranchData>(
      routes: <TypedRoute<GoRouteData>>[
        TypedGoRoute<MessagesRoute>(
          path: '/messages',
          routes: <TypedGoRoute<GoRouteData>>[
            TypedGoRoute<MessageDetailRoute>(
              path: ':id',
            ),
          ],
        ),
      ],
    ),
    TypedStatefulShellBranch<FoldersBranchData>(
      routes: <TypedRoute<GoRouteData>>[
        TypedGoRoute<FoldersRoute>(
          path: '/folders',
          routes: <TypedGoRoute<GoRouteData>>[
            TypedGoRoute<FolderDetailRoute>(
              path: ':id',
            ),
          ],
        ),
      ],
    ),
    TypedStatefulShellBranch<ContactsBranchData>(
      routes: <TypedRoute<GoRouteData>>[
        TypedGoRoute<ContactsRoute>(
          path: '/contacts',
          routes: <TypedGoRoute<GoRouteData>>[
            TypedGoRoute<ContactDetailRoute>(
              path: ':id',
              routes: <TypedGoRoute<GoRouteData>>[
                TypedGoRoute<ContactEditRoute>(
                  path: 'edit',
                ),
              ],
            ),
          ],
        ),
      ],
    ),
  ],
)
class AppShellRouteData extends StatefulShellRouteData {
  const AppShellRouteData();

  @override
  Widget builder(
    BuildContext context,
    GoRouterState state,
    StatefulNavigationShell navigationShell,
  ) {
    return MainLayout(navigationShell: navigationShell);
  }
}

class MessagesBranchData extends StatefulShellBranchData {
  const MessagesBranchData();
}

class FoldersBranchData extends StatefulShellBranchData {
  const FoldersBranchData();
}

class ContactsBranchData extends StatefulShellBranchData {
  const ContactsBranchData();
}

// --- Route Definitions ---

// 1. Messages Routes
class MessagesRoute extends GoRouteData with $MessagesRoute {
  const MessagesRoute();

  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) {
    return const NoTransitionPage<void>(
      child: MessagesThreePaneLayout(selectedId: null),
    );
  }
}

class MessageDetailRoute extends GoRouteData with $MessageDetailRoute {
  final String id;
  const MessageDetailRoute({required this.id});

  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) {
    return NoTransitionPage<void>(
      child: MessagesThreePaneLayout(selectedId: id),
    );
  }
}

// 2. Folders Routes
class FoldersRoute extends GoRouteData with $FoldersRoute {
  const FoldersRoute();

  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) {
    return const NoTransitionPage<void>(
      child: FoldersThreePaneLayout(selectedId: null),
    );
  }
}

class FolderDetailRoute extends GoRouteData with $FolderDetailRoute {
  final String id;
  const FolderDetailRoute({required this.id});

  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) {
    return NoTransitionPage<void>(
      child: FoldersThreePaneLayout(selectedId: id),
    );
  }
}

// 3. Contacts Routes
class ContactsRoute extends GoRouteData with $ContactsRoute {
  const ContactsRoute();

  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) {
    return const NoTransitionPage<void>(
      child: ContactsThreePaneLayout(selectedId: null),
    );
  }
}

class ContactDetailRoute extends GoRouteData with $ContactDetailRoute {
  final String id;
  const ContactDetailRoute({required this.id});

  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) {
    return NoTransitionPage<void>(
      child: ContactsThreePaneLayout(selectedId: id),
    );
  }
}

class ContactEditRoute extends GoRouteData with $ContactEditRoute {
  final String id;
  const ContactEditRoute({required this.id});

  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) {
    return NoTransitionPage<void>(
      child: ContactsThreePaneLayout(selectedId: id, isEditing: true),
    );
  }
}
