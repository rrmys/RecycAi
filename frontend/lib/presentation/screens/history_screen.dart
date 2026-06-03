import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';
import '../../core/constants/app_strings.dart';
import '../../providers/analysis_provider.dart';
import '../widgets/history_card.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  Future<void> _confirmClear(BuildContext context) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text(AppStrings.clearHistory),
        content: const Text('This will remove all your analysis history.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(
              'Clear',
              style: TextStyle(color: Colors.red.shade600),
            ),
          ),
        ],
      ),
    );
    if (confirmed == true && context.mounted) {
      context.read<AnalysisProvider>().clearHistory();
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final provider = context.watch<AnalysisProvider>();
    final history = provider.history;

    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.history),
        leading: GestureDetector(
          onTap: () => Navigator.of(context).pop(),
          child: Container(
            margin: const EdgeInsets.only(left: 16),
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: theme.cardColor,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.06),
                  blurRadius: 6,
                ),
              ],
            ),
            child: const Icon(Icons.arrow_back_ios_new_rounded, size: 16),
          ),
        ),
        actions: [
          if (history.isNotEmpty)
            IconButton(
              icon: const Icon(Icons.delete_sweep_rounded),
              onPressed: () => _confirmClear(context),
              tooltip: AppStrings.clearHistory,
            ),
        ],
      ),
      body: history.isEmpty
          ? _EmptyState()
          : ListView.builder(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
              itemCount: history.length,
              itemBuilder: (context, index) {
                final item = history[index];
                return HistoryCard(
                  key: ValueKey(item.id),
                  item: item,
                  onDelete: () =>
                      context.read<AnalysisProvider>().removeHistoryItem(item.id),
                )
                    .animate(delay: Duration(milliseconds: index * 50))
                    .fadeIn(duration: 300.ms)
                    .slideX(begin: 0.1, end: 0);
              },
            ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.history_rounded,
            size: 72,
            color: theme.colorScheme.primary.withOpacity(0.2),
          ).animate().scale(duration: 500.ms, curve: Curves.elasticOut),
          const SizedBox(height: 16),
          Text(
            AppStrings.noHistoryTitle,
            style: theme.textTheme.titleLarge,
          ).animate(delay: 100.ms).fadeIn(),
          const SizedBox(height: 6),
          Text(
            AppStrings.noHistorySubtitle,
            style: theme.textTheme.bodyMedium,
            textAlign: TextAlign.center,
          ).animate(delay: 200.ms).fadeIn(),
        ],
      ),
    );
  }
}
