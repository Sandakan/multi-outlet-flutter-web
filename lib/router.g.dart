// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'router.dart';

// **************************************************************************
// GoRouterGenerator
// **************************************************************************

List<RouteBase> get $appRoutes => [$appShellRouteData];

RouteBase get $appShellRouteData => StatefulShellRouteData.$route(
  factory: $AppShellRouteDataExtension._fromState,
  branches: [
    StatefulShellBranchData.$branch(
      routes: [
        GoRouteData.$route(
          path: '/messages',
          factory: $MessagesRoute._fromState,
          routes: [
            GoRouteData.$route(
              path: ':id',
              factory: $MessageDetailRoute._fromState,
            ),
          ],
        ),
      ],
    ),
    StatefulShellBranchData.$branch(
      routes: [
        GoRouteData.$route(
          path: '/folders',
          factory: $FoldersRoute._fromState,
          routes: [
            GoRouteData.$route(
              path: ':id',
              factory: $FolderDetailRoute._fromState,
            ),
          ],
        ),
      ],
    ),
    StatefulShellBranchData.$branch(
      routes: [
        GoRouteData.$route(
          path: '/contacts',
          factory: $ContactsRoute._fromState,
          routes: [
            GoRouteData.$route(
              path: ':id',
              factory: $ContactDetailRoute._fromState,
              routes: [
                GoRouteData.$route(
                  path: 'edit',
                  factory: $ContactEditRoute._fromState,
                ),
              ],
            ),
          ],
        ),
      ],
    ),
  ],
);

extension $AppShellRouteDataExtension on AppShellRouteData {
  static AppShellRouteData _fromState(GoRouterState state) =>
      const AppShellRouteData();
}

mixin $MessagesRoute on GoRouteData {
  static MessagesRoute _fromState(GoRouterState state) => const MessagesRoute();

  @override
  String get location => GoRouteData.$location('/messages');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $MessageDetailRoute on GoRouteData {
  static MessageDetailRoute _fromState(GoRouterState state) =>
      MessageDetailRoute(id: state.pathParameters['id']!);

  MessageDetailRoute get _self => this as MessageDetailRoute;

  @override
  String get location =>
      GoRouteData.$location('/messages/${Uri.encodeComponent(_self.id)}');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $FoldersRoute on GoRouteData {
  static FoldersRoute _fromState(GoRouterState state) => const FoldersRoute();

  @override
  String get location => GoRouteData.$location('/folders');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $FolderDetailRoute on GoRouteData {
  static FolderDetailRoute _fromState(GoRouterState state) =>
      FolderDetailRoute(id: state.pathParameters['id']!);

  FolderDetailRoute get _self => this as FolderDetailRoute;

  @override
  String get location =>
      GoRouteData.$location('/folders/${Uri.encodeComponent(_self.id)}');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $ContactsRoute on GoRouteData {
  static ContactsRoute _fromState(GoRouterState state) => const ContactsRoute();

  @override
  String get location => GoRouteData.$location('/contacts');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $ContactDetailRoute on GoRouteData {
  static ContactDetailRoute _fromState(GoRouterState state) =>
      ContactDetailRoute(id: state.pathParameters['id']!);

  ContactDetailRoute get _self => this as ContactDetailRoute;

  @override
  String get location =>
      GoRouteData.$location('/contacts/${Uri.encodeComponent(_self.id)}');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $ContactEditRoute on GoRouteData {
  static ContactEditRoute _fromState(GoRouterState state) =>
      ContactEditRoute(id: state.pathParameters['id']!);

  ContactEditRoute get _self => this as ContactEditRoute;

  @override
  String get location =>
      GoRouteData.$location('/contacts/${Uri.encodeComponent(_self.id)}/edit');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}
