import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

import '../../config/routes.dart';
import '../../config/theme.dart';
import '../../models/category.dart';
import '../../models/transaction.dart';

import '../../providers/auth_provider.dart';
import '../../providers/category_provider.dart';
import '../../providers/family_provider.dart';
import '../../providers/transaction_provider.dart';
import '../../providers/service_providers.dart';
import '../../utils/category_display.dart';
import '../../utils/payer_resolver.dart';
import '../../widgets/category_picker_sheet.dart';

/// Transaction Detail — Full info, source SMS.
class TransactionDetailScreen extends ConsumerStatefulWidget {
  final String transactionId;

  /// The transaction when the caller already holds it (e.g. an inbox row that
  /// is older than the feed's first page). Falls back to [transactionProvider]
  /// and, failing that, a direct fetch by [transactionId].
  final Transaction? transaction;

  const TransactionDetailScreen({
    super.key,
    required this.transactionId,
    this.transaction,
  });

  @override
  ConsumerState<TransactionDetailScreen> createState() =>
      _TransactionDetailScreenState();
}

class _TransactionDetailScreenState
    extends ConsumerState<TransactionDetailScreen> {
  bool _loading = false;
  bool _notFound = false;
  Transaction? _fetched;
  ProviderSubscription<FamilyState>? _familySubscription;
  ProviderSubscription<TransactionState>? _transactionSubscription;

  @override
  void initState() {
    super.initState();
    // A cold-start deep link can arrive before the family (or the feed) loads.
    // Kick the fetch from listeners/post-frame instead of mutating state from
    // build().
    WidgetsBinding.instance.addPostFrameCallback((_) => _maybeStartFetch());
    _familySubscription = ref.listenManual(familyProvider, (_, _) {
      _maybeStartFetch();
    });
    _transactionSubscription = ref.listenManual(transactionProvider, (_, _) {
      _maybeStartFetch();
    });
  }

  @override
  void dispose() {
    _familySubscription?.close();
    _transactionSubscription?.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final txnState = ref.watch(transactionProvider);
    final familyState = ref.watch(familyProvider);
    final categories = ref.watch(categoryProvider).categories;
    final txn =
        widget.transaction ?? _fromProvider(txnState) ?? _fetched;

    if (txn == null) {
      return _buildPending(familyState);
    }

    final isIncome = txn.type == TransactionType.income;

    return Scaffold(
      body: Column(
        children: [
          // ── Header ──
          SafeArea(
            bottom: false,
            child: Padding(
              padding: EdgeInsets.fromLTRB(8, 8, 8, 0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    onPressed: _goBack,
                    icon: Icon(
                      Icons.arrow_back,
                      color: context.colors.textMuted,
                    ),
                  ),
                  Text(
                    'Transaction Detail',
                    style: GoogleFonts.ibmPlexSans(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: context.colors.textMain,
                    ),
                  ),
                  IconButton(
                    onPressed: () {},
                    icon: Icon(
                      Icons.more_horiz,
                      color: context.colors.textMuted,
                    ),
                  ),
                ],
              ),
            ),
          ),

          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(height: 24),

                  // ── Amount ──
                  Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(
                          text: txn.currencySymbol,
                          style: GoogleFonts.jetBrainsMono(
                            fontSize: 40,
                            fontWeight: FontWeight.w400,
                            color: isIncome
                                ? context.colors.accentMint
                                : context.colors.textMain,
                          ),
                        ),
                        TextSpan(
                          text: NumberFormat(
                            '#,##,###',
                          ).format(txn.amount.toInt()),
                          style: GoogleFonts.jetBrainsMono(
                            fontSize: 40,
                            fontWeight: FontWeight.w700,
                            color: isIncome
                                ? context.colors.accentMint
                                : context.colors.textMain,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 6),

                  // Type badge
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                    decoration: BoxDecoration(
                      color:
                          (isIncome
                                  ? context.colors.accentMint
                                  : context.colors.primary)
                              .withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(
                        BudgetlyTheme.radiusPill,
                      ),
                    ),
                    child: Text(
                      txn.type.name.toUpperCase(),
                      style: GoogleFonts.inter(
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                        color: isIncome
                            ? context.colors.accentMint
                            : context.colors.primaryLight,
                        letterSpacing: 1.5,
                      ),
                    ),
                  ),

                  SizedBox(height: 32),

                  // ── Detail Fields ──
                  _DetailCard(
                    children: [
                      _DetailRow(
                        label: 'Merchant',
                        value: txn.merchant,
                        icon: Icons.storefront,
                      ),
                      if (txn.accountLast4 != null &&
                          txn.accountLast4!.isNotEmpty)
                        _DetailRow(
                          label: 'Account',
                          value: 'A/C •••• ${txn.accountLast4}',
                          icon: Icons.credit_card,
                        ),
                      if (txn.bankName != null && txn.bankName!.isNotEmpty)
                        _DetailRow(
                          label: 'Bank',
                          value: txn.bankName!,
                          icon: Icons.account_balance,
                        ),
                      _DetailRow(
                        label: 'Category',
                        value: resolveCategoryName(txn.categoryId, categories),
                        icon: Icons.label_outline,
                        onTap: () => _showCategoryPicker(context, ref, txn),
                      ),
                      _DetailRow(
                        label: 'Date',
                        value: DateFormat(
                          'EEE, MMM d, yyyy',
                        ).format(txn.transactionDate),
                        icon: Icons.calendar_today,
                      ),
                      _DetailRow(
                        label: 'Added by',
                        value: _resolvePayerName(txn.createdByUserId, ref),
                        icon: Icons.person_outline,
                      ),
                    ],
                  ),

                  SizedBox(height: 16),

                  // ── Source SMS ──
                  if (txn.sourceRawText != null) ...[
                    _DetailCard(
                      title: 'SOURCE SMS',
                      children: [
                        Container(
                          width: double.infinity,
                          padding: EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            color: context.colors.background,
                            borderRadius: BorderRadius.circular(
                              BudgetlyTheme.radiusSmall,
                            ),
                          ),
                          child: Text(
                            txn.sourceRawText!,
                            style: GoogleFonts.jetBrainsMono(
                              fontSize: 12,
                              color: context.colors.textMuted,
                              height: 1.6,
                            ),
                          ),
                        ),
                        SizedBox(height: 8),
                        Row(
                          children: [
                            Icon(
                              Icons.auto_awesome,
                              size: 14,
                              color: context.colors.primary.withValues(
                                alpha: 0.6,
                              ),
                            ),
                            SizedBox(width: 6),
                            Text(
                              txn.sourceType == SourceType.regexLocal
                                  ? 'Regex parsed ✓'
                                  : 'LLM parsed ✓',
                              style: GoogleFonts.inter(
                                fontSize: 11,
                                color: context.colors.textDim,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    SizedBox(height: 16),
                  ],

                  // ── Notes ──
                  if (txn.notes != null && txn.notes!.isNotEmpty)
                    _DetailCard(
                      title: 'NOTES',
                      children: [
                        Text(
                          txn.notes!,
                          style: GoogleFonts.inter(
                            fontSize: 14,
                            color: context.colors.textMuted,
                            height: 1.5,
                          ),
                        ),
                      ],
                    ),

                  SizedBox(height: 100),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Resolves the transaction from the loaded feed, e.g. when the whole list
  /// was fetched before the tap.
  Transaction? _fromProvider(TransactionState state) {
    for (final txn in state.transactions) {
      if (txn.id == widget.transactionId) return txn;
    }
    return null;
  }

  /// Loading / not-found shell shown until the transaction resolves.
  Widget _buildPending(FamilyState familyState) {
    final familyFailed =
        familyState.currentFamily == null &&
        !familyState.isLoading &&
        familyState.error != null;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: _goBack,
        ),
      ),
      body: _notFound
          ? const Center(child: Text('Transaction not found'))
          : familyFailed
          ? _buildFamilyError(familyState.error!)
          : const Center(child: CircularProgressIndicator()),
    );
  }

  /// Explicit failure state for a cold-start tap that cannot resolve the
  /// family, so the screen does not spin forever with no escape.
  Widget _buildFamilyError(String message) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'Could not load your family.',
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(message, textAlign: TextAlign.center),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () =>
                  ref.read(familyProvider.notifier).loadMyFamily(),
              child: const Text('Retry'),
            ),
          ],
        ),
      ),
    );
  }

  /// Starts the by-id fetch and category load once their inputs are available.
  ///
  /// Called from the post-frame callback and provider listeners, never from
  /// [build].
  void _maybeStartFetch() {
    if (!mounted) return;
    final familyId = ref.read(familyProvider).currentFamily?.id;
    if (familyId == null) return;

    _loadCategoriesIfNeeded(familyId);

    if (_loading || _notFound) return;
    if (widget.transaction != null || _fetched != null) return;
    if (_fromProvider(ref.read(transactionProvider)) != null) return;
    _scheduleFetch(familyId);
  }

  /// Loads the family's categories when a deep link lands before the dashboard
  /// (which normally triggers this) has run.
  void _loadCategoriesIfNeeded(String familyId) {
    final categoryState = ref.read(categoryProvider);
    if (categoryState.categories.isEmpty && !categoryState.isLoading) {
      ref.read(categoryProvider.notifier).loadCategories(familyId);
    }
  }

  void _scheduleFetch(String familyId) {
    _loading = true;
    unawaited(_fetchTransaction(familyId));
  }

  Future<void> _fetchTransaction(String familyId) async {
    try {
      final fetched = await ref
          .read(transactionServiceProvider)
          .getTransaction(familyId, widget.transactionId);
      if (!mounted) return;
      setState(() {
        _fetched = fetched;
        _loading = false;
      });
    } catch (e) {
      debugPrint('Failed to load transaction ${widget.transactionId}: $e');
      if (!mounted) return;
      setState(() {
        _loading = false;
        _notFound = true;
      });
    }
  }

  /// Back works for both pushed screens and `router.go()` deep links (which
  /// have no stack to pop).
  void _goBack() {
    if (context.canPop()) {
      context.pop();
    } else {
      context.go(AppRoutes.dashboard);
    }
  }

  String _resolvePayerName(String userId, WidgetRef ref) {
    final members = ref.watch(familyProvider).members;
    final currentUserId = ref.watch(authProvider).user?.id;
    return resolvePayerName(
      createdByUserId: userId,
      currentUserId: currentUserId,
      members: members,
    );
  }

  void _showCategoryPicker(
    BuildContext context,
    WidgetRef ref,
    Transaction txn,
  ) {
    final categories = ref.read(categoryProvider).categories;
    showModalBottomSheet(
      context: context,
      backgroundColor: context.colors.cardSurface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => CategoryPickerSheet(
        categories: categories,
        selectedCategoryId: txn.categoryId,
        onSelected: (category) => _applyCategory(context, ref, txn, category),
      ),
    );
  }

  Future<void> _applyCategory(
    BuildContext context,
    WidgetRef ref,
    Transaction txn,
    Category? category,
  ) async {
    final updated = await ref
        .read(transactionProvider.notifier)
        .updateTransaction(txn.id, {'categoryId': category?.id ?? ''});
    // A transaction opened by id alone lives in [_fetched]; the provider update
    // only touches its own list, so keep the fetched copy in sync too.
    if (updated != null && widget.transaction == null && mounted) {
      setState(() => _fetched = updated);
    }
    if (txn.matchedPatternId != null) {
      try {
        await ref
            .read(patternCacheServiceProvider)
            .updatePatternCategory(txn.matchedPatternId!, category?.name);
      } catch (e) {
        if (!context.mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Transaction saved, but the pattern category was not updated: $e',
              style: GoogleFonts.inter(),
            ),
          ),
        );
      }
    }
  }
}

// ─── Detail Card ───
class _DetailCard extends StatelessWidget {
  final String? title;
  final List<Widget> children;

  const _DetailCard({this.title, required this.children});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (title != null) ...[
          Padding(
            padding: EdgeInsets.only(left: 4, bottom: 10),
            child: Text(
              title!,
              style: GoogleFonts.inter(
                fontSize: 11,
                fontWeight: FontWeight.w700,
                color: context.colors.textMuted,
                letterSpacing: 1.5,
              ),
            ),
          ),
        ],
        Container(
          width: double.infinity,
          padding: EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: context.colors.cardSurface,
            borderRadius: BorderRadius.circular(BudgetlyTheme.radiusCard),
            border: Border.all(color: context.colors.borderSubtle),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: children,
          ),
        ),
      ],
    );
  }
}

// ─── Detail Row ───
class _DetailRow extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;
  final VoidCallback? onTap;

  const _DetailRow({
    required this.label,
    required this.value,
    required this.icon,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 8),
        child: Row(
          children: [
            Icon(icon, size: 16, color: context.colors.textDim),
            SizedBox(width: 12),
            SizedBox(
              width: 90,
              child: Text(
                label,
                style: GoogleFonts.inter(
                  fontSize: 14,
                  color: context.colors.textDim,
                ),
              ),
            ),
            SizedBox(width: 16),
            Expanded(
              child: Text(
                value,
                style: GoogleFonts.inter(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: context.colors.textMain,
                ),
                textAlign: TextAlign.left,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            if (onTap != null) ...[
              SizedBox(width: 8),
              Icon(
                Icons.edit_outlined,
                size: 16,
                color: context.colors.primary,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
