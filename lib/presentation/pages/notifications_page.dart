import 'package:flutter/material.dart';
import '../widgets/common/futsalgo_app_bar.dart';
import '../widgets/common/empty_view.dart';

/// Simple Notifications tab placeholder. Displays a list of notifications
/// in future; for now shows an empty state.
class NotificationsPage extends StatelessWidget {
  const NotificationsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const FutsalGoAppBar(title: 'Notifications'),
      body: const Center(
        child: EmptyView(
          title: 'No notifications',
          subtitle: 'You are all caught up.',
        ),
      ),
    );
  }
}
