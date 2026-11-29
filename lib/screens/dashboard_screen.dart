import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/lead_provider.dart';
import '../services/outreach_service.dart';
import '../widgets/call_log_dialog.dart';
import 'lead_detail_screen.dart';

class DashboardScreen extends StatelessWidget {
  final VoidCallback onNavigateToLeads;
  final VoidCallback onNavigateToKanban;

  const DashboardScreen({
    super.key,
    required this.onNavigateToLeads,
    required this.onNavigateToKanban,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final provider = context.watch<LeadProvider>();

    final total = provider.totalCount;
    final outreach = provider.outreachCount;
    final interested = provider.interestedCount;
    final demo = provider.demoCount;
    final deal = provider.dealCount;
    final lost = provider.lostCount;
    final followUpsDue = provider.followUpsDueCount;

    final followUpLeads = provider.allLeads.where((l) => l.isFollowUpDue).toList();
    final outreachQueue = provider.allLeads
        .where((l) => l.callStatus == 'Outreach')
        .toList();

    final cardBg = isDark ? const Color(0xFF13151F) : Colors.white;

    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Cadence',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                letterSpacing: -0.3,
              ),
            ),
            Text(
              'Sales Engine • Yogesh',
              style: TextStyle(
                fontSize: 11,
                color: isDark ? const Color(0xFF94A3B8) : const Color(0xFF64748B),
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
        actions: [
          // Supabase Live Sync Indicator Pill
          Container(
            margin: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: (provider.supabaseService.isConfigured
                      ? const Color(0xFF10B981)
                      : const Color(0xFFF59E0B))
                  .withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 6,
                  height: 6,
                  decoration: BoxDecoration(
                    color: provider.supabaseService.isConfigured
                        ? const Color(0xFF10B981)
                        : const Color(0xFFF59E0B),
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 6),
                Text(
                  provider.supabaseService.isConfigured ? 'SYNCED' : 'LOCAL',
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.5,
                    color: provider.supabaseService.isConfigured
                        ? const Color(0xFF10B981)
                        : const Color(0xFFF59E0B),
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            tooltip: 'Sync Cloud',
            icon: provider.isSyncing
                ? const SizedBox(
                    width: 16,
                    height: 16,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Icon(Icons.refresh_rounded, size: 20),
            onPressed: () async => await provider.syncWithSupabase(),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async => await provider.syncWithSupabase(),
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 10, 16, 32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Pipeline Overview Metrics Grid
              LayoutBuilder(
                builder: (context, constraints) {
                  final isWide = constraints.maxWidth > 600;
                  return GridView.count(
                    crossAxisCount: isWide ? 3 : 2,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    crossAxisSpacing: 10,
                    mainAxisSpacing: 10,
                    childAspectRatio: isWide ? 2.1 : 1.6,
                    children: [
                      _buildMetricCard(
                        title: 'All Leads',
                        value: '$total',
                        color: const Color(0xFF2563EB),
                        icon: Icons.folder_shared_outlined,
                        isDark: isDark,
                        onTap: onNavigateToLeads,
                      ),
                      _buildMetricCard(
                        title: 'Outreach Queue',
                        value: '$outreach',
                        color: const Color(0xFF06B6D4),
                        icon: Icons.phone_forwarded_rounded,
                        isDark: isDark,
                        onTap: onNavigateToLeads,
                      ),
                      _buildMetricCard(
                        title: 'Interested',
                        value: '$interested',
                        color: const Color(0xFF10B981),
                        icon: Icons.thumb_up_alt_outlined,
                        isDark: isDark,
                        onTap: onNavigateToLeads,
                      ),
                      _buildMetricCard(
                        title: 'Demos',
                        value: '$demo',
                        color: const Color(0xFF8B5CF6),
                        icon: Icons.co_present_rounded,
                        isDark: isDark,
                        onTap: onNavigateToKanban,
                      ),
                      _buildMetricCard(
                        title: 'Deals Won',
                        value: '$deal',
                        color: const Color(0xFF059669),
                        icon: Icons.military_tech_outlined,
                        isDark: isDark,
                        onTap: onNavigateToKanban,
                      ),
                      _buildMetricCard(
                        title: 'Lost Leads',
                        value: '$lost',
                        color: const Color(0xFFEF4444),
                        icon: Icons.trending_down_rounded,
                        isDark: isDark,
                        onTap: onNavigateToLeads,
                      ),
                    ],
                  );
                },
              ),
              const SizedBox(height: 14),

              // Action Buttons Row
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: onNavigateToLeads,
                      icon: const Icon(Icons.people_alt_rounded, size: 16, color: Colors.white),
                      label: const Text(
                        'View Leads Directory',
                        style: TextStyle(fontWeight: FontWeight.w700, fontSize: 13, color: Colors.white),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF2563EB),
                        elevation: 0,
                        padding: const EdgeInsets.symmetric(vertical: 13),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: onNavigateToKanban,
                      icon: Icon(
                        Icons.view_kanban_rounded,
                        size: 16,
                        color: isDark ? Colors.white : const Color(0xFF0F172A),
                      ),
                      label: Text(
                        'Kanban Board',
                        style: TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 13,
                          color: isDark ? Colors.white : const Color(0xFF0F172A),
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: isDark ? const Color(0xFF1A1D2B) : const Color(0xFFF1F5F9),
                        elevation: 0,
                        padding: const EdgeInsets.symmetric(vertical: 13),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 22),

              // Follow-ups Section (if any)
              if (followUpLeads.isNotEmpty) ...[
                Row(
                  children: [
                    Container(
                      width: 6,
                      height: 6,
                      decoration: const BoxDecoration(
                        color: Color(0xFFEF4444),
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      'Follow-ups Due Today ($followUpsDue)',
                      style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                ...followUpLeads.map((lead) => _buildQueueItem(context, lead, isDark)),
                const SizedBox(height: 20),
              ],

              // Outreach Queue (Ready to Call)
              Row(
                children: [
                  const Icon(Icons.phone_forwarded_rounded, size: 16, color: Color(0xFF2563EB)),
                  const SizedBox(width: 8),
                  Text(
                    'Outreach Queue (${outreachQueue.length} Prospects)',
                    style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14),
                  ),
                ],
              ),
              const SizedBox(height: 10),

              if (outreachQueue.isEmpty)
                Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: cardBg,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Center(
                    child: Text(
                      '🎉 All outreach prospects have been contacted!',
                      style: TextStyle(
                        fontSize: 13,
                        color: isDark ? const Color(0xFF94A3B8) : const Color(0xFF64748B),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                )
              else
                ...outreachQueue.take(5).map((lead) => _buildQueueItem(context, lead, isDark)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMetricCard({
    required String title,
    required String value,
    required Color color,
    required IconData icon,
    required bool isDark,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color: isDark ? const Color(0xFF13151F) : Colors.white,
          borderRadius: BorderRadius.circular(14),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: isDark ? 0.22 : 0.03),
              blurRadius: 10,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              children: [
                Icon(icon, size: 15, color: color),
                const Spacer(),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    letterSpacing: -0.5,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              title,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: isDark ? const Color(0xFF94A3B8) : const Color(0xFF64748B),
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQueueItem(BuildContext context, dynamic lead, bool isDark) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF13151F) : Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: isDark ? 0.2 : 0.03),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 2),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => LeadDetailScreen(leadId: lead.id)),
          );
        },
        leading: Container(
          width: 38,
          height: 38,
          decoration: BoxDecoration(
            color: isDark ? const Color(0xFF1C202E) : const Color(0xFFEFF6FF),
            borderRadius: BorderRadius.circular(10),
          ),
          alignment: Alignment.center,
          child: Text(
            lead.businessName.substring(0, 1).toUpperCase(),
            style: TextStyle(
              color: isDark ? const Color(0xFF60A5FA) : const Color(0xFF2563EB),
              fontWeight: FontWeight.w700,
              fontSize: 14,
            ),
          ),
        ),
        title: Text(
          lead.businessName,
          style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13.5),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        subtitle: Text(
          lead.services,
          style: TextStyle(
            fontSize: 11.5,
            color: isDark ? const Color(0xFF94A3B8) : const Color(0xFF64748B),
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (lead.hasPhone)
              IconButton(
                tooltip: 'Direct Call Dialpad',
                icon: const Icon(Icons.call_rounded, color: Color(0xFF2563EB), size: 18),
                onPressed: () async {
                  await OutreachService.makePhoneCall(lead.primaryPhone!);
                  if (context.mounted) {
                    context.read<LeadProvider>().recordCallAttempt(lead.id);
                  }
                },
              ),
            IconButton(
              tooltip: 'Log Call Outcome',
              icon: const Icon(Icons.edit_note_rounded, size: 20),
              onPressed: () => CallLogDialog.show(context, lead),
            ),
          ],
        ),
      ),
    );
  }
}
