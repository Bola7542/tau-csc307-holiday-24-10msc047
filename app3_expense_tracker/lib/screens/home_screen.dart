import 'package:material_ui/material_ui.dart';

import '../models/transaction.dart';
import '../models/transaction_summary.dart';
import '../widgets/empty_state.dart';
import '../widgets/filter_bar.dart';
import '../widgets/summary_card.dart';
import '../widgets/transaction_tile.dart';
import 'add_transaction_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key, this.initialTransactions = const []});

  final List<Transaction> initialTransactions;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late final List<Transaction> _transactions = [...widget.initialTransactions];
  TransactionType? _typeFilter;
  TransactionCategory? _categoryFilter;

  Future<void> _openAddScreen() async {
    final created = await Navigator.push<Transaction>(
      context,
      MaterialPageRoute(builder: (_) => const AddTransactionScreen()),
    );
    if (created == null || !mounted) return;
    setState(() => _transactions.add(created));
  }

  void _delete(Transaction transaction) {
    setState(() => _transactions.remove(transaction));
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text('Deleted "${transaction.title}"'),
          persist: false,
          action: SnackBarAction(
            label: 'Undo',
            // The list is sorted by date, so it returns to its old position.
            onPressed: () {
              if (mounted) setState(() => _transactions.add(transaction));
            },
          ),
        ),
      );
  }

  void _setTypeFilter(TransactionType? type) {
    setState(() {
      _typeFilter = type;
      // Drop a category that cannot appear under the new type.
      if (!TransactionCategory.forType(type).contains(_categoryFilter)) {
        _categoryFilter = null;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final visible = filterTransactions(
      _transactions,
      type: _typeFilter,
      category: _categoryFilter,
    );

    return Scaffold(
      appBar: AppBar(title: const Text('Expense Tracker')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _openAddScreen,
        icon: const Icon(Icons.add),
        label: const Text('Add transaction'),
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 640),
            // The summary and filters are item 0, so the whole page scrolls
            // together and small screens never overflow.
            child: ListView.builder(
              padding: const EdgeInsets.only(bottom: 96),
              itemCount: visible.isEmpty ? 2 : visible.length + 1,
              itemBuilder: (context, index) {
                if (index == 0) return _buildHeader();
                if (visible.isEmpty) {
                  return EmptyState(hasTransactions: _transactions.isNotEmpty);
                }
                final transaction = visible[index - 1];
                return TransactionTile(
                  key: ValueKey(transaction.id),
                  transaction: transaction,
                  onDismissed: () => _delete(transaction),
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SummaryCard(summary: TransactionSummary.of(_transactions)),
          const SizedBox(height: 16),
          FilterBar(
            type: _typeFilter,
            category: _categoryFilter,
            onTypeChanged: _setTypeFilter,
            onCategoryChanged: (category) =>
                setState(() => _categoryFilter = category),
          ),
        ],
      ),
    );
  }
}
