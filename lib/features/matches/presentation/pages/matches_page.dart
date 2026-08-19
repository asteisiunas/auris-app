import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../shared/widgets/auris_button.dart';
import '../../../../shared/widgets/auris_card.dart';
import '../../domain/entities/match.dart';
import '../providers/match_providers.dart';

class MatchesPage extends ConsumerWidget {
  const MatchesPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final matchesAsync = ref.watch(matchesProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Matches'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () => _showAddMatchDialog(context, ref),
          ),
        ],
      ),
      body: matchesAsync.when(
        data: (matches) => matches.isEmpty
            ? const Center(child: Text('No matches found. Add one!'))
            : ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: matches.length,
                itemBuilder: (context, index) {
                  final match = matches[index];
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12.0),
                    child: AurisCard(
                      title: 'vs ${match.opponentName}',
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Date: ${match.date.toString().split(' ')[0]}'),
                          Text('Score: ${match.ourScore} - ${match.opponentScore}'),
                          const SizedBox(height: 8),
                          AurisButton(
                            text: 'View Stats',
                            style: AurisButtonStyle.outline,
                            onPressed: () {
                              // Navigate to Match Details
                            },
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, stack) => Center(child: Text('Error: $err')),
      ),
    );
  }

  void _showAddMatchDialog(BuildContext context, WidgetRef ref) {
    final opponentController = TextEditingController();
    
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Add New Match'),
        content: TextField(
          controller: opponentController,
          decoration: const InputDecoration(labelText: 'Opponent Name'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () async {
              if (opponentController.text.isNotEmpty) {
                final newMatch = Match(
                  id: '',
                  opponentName: opponentController.text,
                  date: DateTime.now(),
                );
                await ref.read(matchControllerProvider.notifier).addMatch(newMatch);
                if (context.mounted) Navigator.pop(context);
              }
            },
            child: const Text('Add'),
          ),
        ],
      ),
    );
  }
}
