import 'package:go_router/go_router.dart';
import 'package:medical_records/presentation/home/home_page.dart';
import 'package:medical_records/presentation/records/record_detail_screen.dart';
import 'package:medical_records/presentation/records/record_form_screen.dart';

final router = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      name: 'home',
      builder: (context, state) => const HomePage(),
    ),
    GoRoute(
      path: '/add',
      name: 'add',
      builder: (context, state) => const RecordFormScreen(),
    ),
    GoRoute(
      path: '/record/:id',
      name: 'detail',
      builder: (context, state) =>
          RecordDetailScreen(recordId: state.pathParameters['id']!),
    ),
    GoRoute(
      path: '/record/:id/edit',
      name: 'edit',
      builder: (context, state) =>
          RecordFormScreen(recordId: state.pathParameters['id']),
    ),
  ],
);
