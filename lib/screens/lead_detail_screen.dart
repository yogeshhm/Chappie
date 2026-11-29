import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../models/lead_model.dart';
import '../providers/lead_provider.dart';
import '../services/outreach_service.dart';
import '../theme/app_theme.dart';
import '../widgets/lost_reason_sheet.dart';
import '../widgets/call_log_dialog.dart';

class LeadDetailScreen extends StatelessWidget {
  final String leadId;

  const LeadDetailScreen({super.key, required this.leadId});

  void _showEditLeadModal(BuildContext context, LeadModel lead) {
    final nameCtrl = TextEditingController(text: lead.businessName);
    final serviceCtrl = TextEditingController(text: lead.services);
    final phoneCtrl = TextEditingController(text: lead.phoneNumbers);
    final emailCtrl = TextEditingController(text: lead.email);
    final locCtrl = TextEditingController(text: lead.location);
    final igCtrl = TextEditingController(text: lead.instagramUsername);
    final webLinkCtrl = TextEditingController(text: lead.websiteLink);
    final notesCtrl = TextEditingController(text: lead.notes);
    String priority = lead.leadPriority;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) {
        final isDark = Theme.of(ctx).brightness == Brightness.dark;
        final bg = isDark ? const Color(0xFF13151F) : Colors.white;

        return Container(
          padding: EdgeInsets.only(
            top: 20,
            left: 20,
            right: 20,
            bottom: MediaQuery.of(context).viewInsets.bottom + 24,
          ),
          decoration: BoxDecoration(
            color: bg,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
          ),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    width: 36,
                    height: 4,
                    decoration: BoxDecoration(
                      color: isDark ? Colors.white24 : Colors.black12,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    const Text('Edit Prospect Details', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 16)),
                    const Spacer(),
                    IconButton(onPressed: () => Navigator.pop(ctx), icon: const Icon(Icons.close)),
                  ],
                ),
                const SizedBox(height: 12),
                _buildField(nameCtrl, 'Business Name', isDark),
                const SizedBox(height: 10),
                _buildField(serviceCtrl, 'Services / Category', isDark),
                const SizedBox(height: 10),
                _buildField(phoneCtrl, 'Phone Number(s)', isDark),
                const SizedBox(height: 10),
                _buildField(locCtrl, 'Location / City', isDark),
                const SizedBox(height: 10),
                _buildField(igCtrl, 'Instagram Handle (optional)', isDark),
                const SizedBox(height: 10),
                _buildField(webLinkCtrl, 'Website Link (optional)', isDark),
                const SizedBox(height: 10),
                _buildField(emailCtrl, 'Email Address (optional)', isDark),
                const SizedBox(height: 10),
                _buildField(notesCtrl, 'Notes & Context', isDark, maxLines: 3),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      final updated = lead.copyWith(
                        businessName: nameCtrl.text.trim(),
                        services: serviceCtrl.text.trim(),
                        phoneNumbers: phoneCtrl.text.trim(),
                        email: emailCtrl.text.trim(),
                        location: locCtrl.text.trim(),
                        instagramUsername: igCtrl.text.trim(),
                        websiteLink: webLinkCtrl.text.trim(),
                        notes: notesCtrl.text.trim(),
                        leadPriority: priority,
                        updatedBy: 'Yogesh',
                      );
                      context.read<LeadProvider>().updateLead(updated);
                      Navigator.pop(ctx);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF2563EB),
                      foregroundColor: Colors.white,
                      elevation: 0,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    child: const Text('Save Changes', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 14)),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildField(TextEditingController ctrl, String label, bool isDark, {int maxLines = 1}) {
    return Container(
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1A1D2B) : const Color(0xFFF1F5F9),
        borderRadius: BorderRadius.circular(12),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
      child: TextField(
        controller: ctrl,
        maxLines: maxLines,
        style: const TextStyle(fontSize: 13.5),
        decoration: InputDecoration(
          labelText: label,
          labelStyle: TextStyle(fontSize: 12, color: isDark ? const Color(0xFF94A3B8) : const Color(0xFF64748B)),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(vertical: 6),
        ),
      ),
    );
  }

  void _showWhatsAppPitchSheet(BuildContext context, LeadModel lead) {
    final templates = context.read<LeadProvider>().pitchTemplates;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) {
        final isDark = Theme.of(ctx).brightness == Brightness.dark;
        final bg = isDark ? const Color(0xFF13151F) : Colors.white;

        return Container(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
          decoration: BoxDecoration(
            color: bg,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 36,
                  height: 4,
                  decoration: BoxDecoration(
                    color: isDark ? Colors.white24 : Colors.black12,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  const Icon(Icons.chat_bubble_outline_rounded, color: Color(0xFF25D366), size: 20),
                  const SizedBox(width: 8),
                  Text(
                    'WhatsApp Pitch • ${lead.businessName}',
                    style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14.5),
                  ),
                  const Spacer(),
                  IconButton(onPressed: () => Navigator.pop(ctx), icon: const Icon(Icons.close)),
                ],
              ),
              const SizedBox(height: 12),
              ...templates.where((t) => t.channel == 'WhatsApp').map((t) {
                final message = t.format(
                  businessName: lead.businessName,
                  services: lead.services,
                  location: lead.location,
                  website: lead.websiteLink,
                  handle: lead.instagramUsername,
                );

                return Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: isDark ? const Color(0xFF1A1D2B) : const Color(0xFFF8FAFC),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(t.title, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13)),
                          const Spacer(),
                          ElevatedButton.icon(
                            onPressed: () async {
                              Navigator.pop(ctx);
                              await OutreachService.openWhatsApp(lead.primaryPhone!, message: message);
                            },
                            icon: const Icon(Icons.send_rounded, size: 13, color: Colors.white),
                            label: const Text('Send', style: TextStyle(color: Colors.white, fontSize: 12)),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF25D366),
                              elevation: 0,
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        message,
                        maxLines: 4,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(fontSize: 12, height: 1.35, color: isDark ? Colors.white70 : Colors.black87),
                      ),
                    ],
                  ),
                );
              }),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final provider = context.watch<LeadProvider>();

    final leadIndex = provider.allLeads.indexWhere((l) => l.id == leadId);
    if (leadIndex == -1) {
      return Scaffold(
        appBar: AppBar(title: const Text('Prospect')),
        body: const Center(child: Text('This prospect does not exist.')),
      );
    }

    final lead = provider.allLeads[leadIndex];
    final callLogs = provider.logsForLead(lead.id);
    final priorityColor = AppTheme.getPriorityColor(lead.leadPriority);
    final cardBg = isDark ? const Color(0xFF13151F) : Colors.white;

    final monogram = lead.businessName.isNotEmpty
        ? lead.businessName.substring(0, lead.businessName.length >= 2 ? 2 : 1).toUpperCase()
        : 'NA';

    return Scaffold(
      appBar: AppBar(
        title: Text(
          lead.businessName,
          style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 16),
        ),
        actions: [
          IconButton(
            tooltip: 'Edit Prospect',
            icon: const Icon(Icons.edit_outlined, size: 20),
            onPressed: () => _showEditLeadModal(context, lead),
          ),
          IconButton(
            tooltip: 'Delete Prospect',
            icon: const Icon(Icons.delete_outline_rounded, size: 20, color: Color(0xFFEF4444)),
            onPressed: () {
              showDialog(
                context: context,
                builder: (ctx) => AlertDialog(
                  title: const Text('Delete Prospect?'),
                  content: Text('Remove ${lead.businessName} from your pipeline?'),
                  actions: [
                    TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFEF4444)),
                      onPressed: () {
                        provider.deleteLead(lead.id);
                        Navigator.pop(ctx);
                        Navigator.pop(context);
                      },
                      child: const Text('Delete', style: TextStyle(color: Colors.white)),
                    ),
                  ],
                ),
              );
            },
          ),
          const SizedBox(width: 4),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 1. Hero Summary Card (Borderless)
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: cardBg,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: isDark ? 0.25 : 0.03),
                    blurRadius: 12,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Container(
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(
                          color: isDark ? const Color(0xFF1C202E) : const Color(0xFFEFF6FF),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          monogram,
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            color: isDark ? const Color(0xFF60A5FA) : const Color(0xFF2563EB),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              lead.businessName,
                              style: const TextStyle(
                                fontWeight: FontWeight.w700,
                                fontSize: 17,
                                letterSpacing: -0.3,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              lead.services,
                              style: TextStyle(
                                fontSize: 12.5,
                                color: isDark ? const Color(0xFF94A3B8) : const Color(0xFF64748B),
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(
                          color: priorityColor.withValues(alpha: 0.15),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          lead.leadPriority.toUpperCase(),
                          style: TextStyle(
                            color: priorityColor,
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 0.5,
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 16),

                  // Pipeline Stage Segment Selector
                  Text(
                    'PIPELINE STAGE',
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.6,
                      color: isDark ? Colors.white38 : Colors.black38,
                    ),
                  ),
                  const SizedBox(height: 8),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        _buildStageTab(context, 'Outreach', lead.callStatus, const Color(0xFF2563EB), () {
                          provider.updateLeadStatus(lead.id, 'Outreach');
                        }),
                        _buildStageTab(context, 'Interested', lead.callStatus, const Color(0xFF10B981), () {
                          provider.updateLeadStatus(lead.id, 'Interested');
                        }),
                        _buildStageTab(context, 'Demo', lead.callStatus, const Color(0xFF8B5CF6), () {
                          provider.updateLeadStatus(lead.id, 'Demo');
                        }),
                        _buildStageTab(context, 'Deal', lead.callStatus, const Color(0xFF059669), () {
                          provider.updateLeadStatus(lead.id, 'Deal');
                        }),
                        _buildStageTab(context, 'Junk', lead.callStatus, const Color(0xFF64748B), () {
                          provider.updateLeadStatus(lead.id, 'Junk');
                        }),
                        _buildStageTab(context, 'Lost', lead.callStatus, const Color(0xFFEF4444), () {
                          LostReasonSheet.show(context, lead);
                        }),
                      ],
                    ),
                  ),

                  // If Lost: Display Reason Banner with 1-tap edit
                  if (lead.isLost && lead.lostReason.isNotEmpty) ...[
                    const SizedBox(height: 12),
                    InkWell(
                      onTap: () => LostReasonSheet.show(context, lead),
                      borderRadius: BorderRadius.circular(8),
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                        decoration: BoxDecoration(
                          color: const Color(0xFFEF4444).withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Row(
                          children: [
                            const Icon(Icons.info_outline_rounded, size: 15, color: Color(0xFFEF4444)),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                'Lost Reason: ${lead.lostReason}',
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: Color(0xFFEF4444),
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                            const Icon(Icons.edit_outlined, size: 14, color: Color(0xFFEF4444)),
                          ],
                        ),
                      ),
                    ),
                  ],

                  const SizedBox(height: 16),

                  // Primary Direct Actions (Call & WhatsApp)
                  if (lead.hasPhone) ...[
                    Row(
                      children: [
                        Expanded(
                          child: ElevatedButton.icon(
                            onPressed: () async {
                              await OutreachService.makePhoneCall(lead.primaryPhone!);
                              provider.recordCallAttempt(lead.id);
                            },
                            icon: const Icon(Icons.call_rounded, size: 16, color: Colors.white),
                            label: Text(
                              'Call ${lead.primaryPhone}',
                              style: const TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w700,
                                color: Colors.white,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF2563EB),
                              elevation: 0,
                              padding: const EdgeInsets.symmetric(vertical: 12),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        ElevatedButton.icon(
                          onPressed: () => _showWhatsAppPitchSheet(context, lead),
                          icon: const Icon(Icons.chat_bubble_outline_rounded, color: Colors.white, size: 16),
                          label: const Text('WhatsApp', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 13)),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF25D366),
                            elevation: 0,
                            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 14),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                  ],

                  // Secondary Channels (Maps, Instagram, Website, Email)
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      if (lead.location.isNotEmpty)
                        _buildActionPill(
                          icon: Icons.location_on_outlined,
                          label: 'Maps',
                          color: const Color(0xFFF59E0B),
                          onTap: () => OutreachService.openMaps(lead.location),
                          isDark: isDark,
                        ),
                      if (lead.hasInstagram)
                        _buildActionPill(
                          icon: Icons.camera_alt_outlined,
                          label: '@${lead.instagramUsername}',
                          color: const Color(0xFFE1306C),
                          onTap: () => OutreachService.openInstagram(lead.instagramUsername),
                          isDark: isDark,
                        ),
                      if (lead.hasWebsite)
                        _buildActionPill(
                          icon: Icons.language_rounded,
                          label: 'Website',
                          color: const Color(0xFF0EA5E9),
                          onTap: () => OutreachService.openUrl(lead.websiteLink),
                          isDark: isDark,
                        ),
                      if (lead.hasEmail)
                        _buildActionPill(
                          icon: Icons.email_outlined,
                          label: 'Email',
                          color: const Color(0xFFEA4335),
                          onTap: () => OutreachService.sendEmail(lead.email),
                          isDark: isDark,
                        ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 14),

            // 2. Company & Contact Details (Grouped List Style)
            Container(
              decoration: BoxDecoration(
                color: cardBg,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: isDark ? 0.25 : 0.03),
                    blurRadius: 12,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 14, 16, 8),
                    child: Text(
                      'Contact Information',
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 13,
                        color: isDark ? const Color(0xFF94A3B8) : const Color(0xFF64748B),
                        letterSpacing: 0.3,
                      ),
                    ),
                  ),
                  if (lead.allPhones.isNotEmpty)
                    ...lead.allPhones.map((phone) => _buildContactRow(
                          icon: Icons.phone_outlined,
                          label: 'Phone',
                          value: phone,
                          isDark: isDark,
                          onAction: () async {
                            await OutreachService.makePhoneCall(phone);
                            provider.recordCallAttempt(lead.id);
                          },
                          actionIcon: Icons.call_rounded,
                        )),
                  if (lead.location.isNotEmpty)
                    _buildContactRow(
                      icon: Icons.location_on_outlined,
                      label: 'Location',
                      value: lead.location,
                      isDark: isDark,
                      onAction: () => OutreachService.openMaps(lead.location),
                      actionIcon: Icons.map_rounded,
                    ),
                  if (lead.hasInstagram)
                    _buildContactRow(
                      icon: Icons.camera_alt_outlined,
                      label: 'Instagram',
                      value: '@${lead.instagramUsername}${lead.instagramFollowers > 0 ? ' • ${(lead.instagramFollowers / 1000).toStringAsFixed(1)}K followers' : ''}',
                      isDark: isDark,
                      onAction: () => OutreachService.openInstagram(lead.instagramUsername),
                      actionIcon: Icons.open_in_new_rounded,
                    ),
                  if (lead.hasWebsite)
                    _buildContactRow(
                      icon: Icons.language_rounded,
                      label: 'Website',
                      value: lead.websiteLink,
                      isDark: isDark,
                      onAction: () => OutreachService.openUrl(lead.websiteLink),
                      actionIcon: Icons.open_in_new_rounded,
                    ),
                  if (lead.hasEmail)
                    _buildContactRow(
                      icon: Icons.email_outlined,
                      label: 'Email',
                      value: lead.email,
                      isDark: isDark,
                      onAction: () => OutreachService.sendEmail(lead.email),
                      actionIcon: Icons.send_rounded,
                    ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
                    child: Text(
                      'Added by Yogesh • ${DateFormat('MMM d, yyyy').format(lead.updatedAt)}',
                      style: TextStyle(
                        fontSize: 11,
                        color: isDark ? Colors.white30 : Colors.black26,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 14),

            // 3. Notes & Context
            if (lead.notes.isNotEmpty) ...[
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: cardBg,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: isDark ? 0.25 : 0.03),
                      blurRadius: 12,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Prospect Context & Notes',
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 13,
                        color: isDark ? const Color(0xFF94A3B8) : const Color(0xFF64748B),
                        letterSpacing: 0.3,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      lead.notes,
                      style: TextStyle(
                        fontSize: 13,
                        height: 1.45,
                        color: isDark ? const Color(0xFFE2E8F0) : const Color(0xFF1E293B),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 14),
            ],

            // 4. Cadence Interaction Activity Log
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: cardBg,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: isDark ? 0.25 : 0.03),
                    blurRadius: 12,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        'Cadence Activity Timeline',
                        style: TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 13,
                          color: isDark ? const Color(0xFF94A3B8) : const Color(0xFF64748B),
                          letterSpacing: 0.3,
                        ),
                      ),
                      const Spacer(),
                      ElevatedButton.icon(
                        onPressed: () => CallLogDialog.show(context, lead),
                        icon: const Icon(Icons.add_rounded, size: 14, color: Colors.white),
                        label: const Text('Log Activity', style: TextStyle(fontSize: 12, color: Colors.white, fontWeight: FontWeight.w700)),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF2563EB),
                          elevation: 0,
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                          minimumSize: Size.zero,
                          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  if (callLogs.isEmpty) ...[
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      child: Text(
                        'No interactions logged yet. Calls and notes are tracked under Yogesh.',
                        style: TextStyle(
                          fontSize: 12,
                          color: isDark ? Colors.white38 : Colors.black38,
                        ),
                      ),
                    ),
                  ] else ...[
                    ...callLogs.map((log) => _buildTimelineItem(log, isDark)),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStageTab(BuildContext context, String title, String currentStatus, Color color, VoidCallback onTap) {
    final isSelected = currentStatus.toLowerCase() == title.toLowerCase();
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Padding(
      padding: const EdgeInsets.only(right: 6),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 6),
          decoration: BoxDecoration(
            color: isSelected
                ? color
                : (isDark ? const Color(0xFF1A1D2B) : const Color(0xFFF1F5F9)),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (isSelected) ...[
                const Icon(Icons.check_rounded, size: 12, color: Colors.white),
                const SizedBox(width: 4),
              ],
              Text(
                title,
                style: TextStyle(
                  fontSize: 11.5,
                  fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                  color: isSelected
                      ? Colors.white
                      : (isDark ? const Color(0xFF94A3B8) : const Color(0xFF475569)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildActionPill({
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onTap,
    required bool isDark,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.12),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 14, color: color),
            const SizedBox(width: 5),
            Text(
              label,
              style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: color),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildContactRow({
    required IconData icon,
    required String label,
    required String value,
    required bool isDark,
    required VoidCallback onAction,
    required IconData actionIcon,
  }) {
    return InkWell(
      onTap: onAction,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        child: Row(
          children: [
            Icon(icon, size: 16, color: isDark ? const Color(0xFF64748B) : const Color(0xFF94A3B8)),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: TextStyle(
                      fontSize: 10.5,
                      color: isDark ? const Color(0xFF64748B) : const Color(0xFF94A3B8),
                    ),
                  ),
                  const SizedBox(height: 1),
                  Text(
                    value,
                    style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            IconButton(
              icon: Icon(actionIcon, size: 16),
              color: const Color(0xFF2563EB),
              onPressed: onAction,
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTimelineItem(dynamic log, bool isDark) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 8,
            height: 8,
            margin: const EdgeInsets.only(top: 5),
            decoration: const BoxDecoration(
              color: Color(0xFF2563EB),
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      log.outcome,
                      style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13),
                    ),
                    const Spacer(),
                    Text(
                      DateFormat('MMM d, h:mm a').format(log.createdAt),
                      style: TextStyle(
                        fontSize: 11,
                        color: isDark ? const Color(0xFF64748B) : const Color(0xFF94A3B8),
                      ),
                    ),
                  ],
                ),
                if (log.notes.isNotEmpty) ...[
                  const SizedBox(height: 3),
                  Text(
                    log.notes,
                    style: TextStyle(
                      fontSize: 12,
                      color: isDark ? const Color(0xFFCBD5E1) : const Color(0xFF475569),
                    ),
                  ),
                ],
                const SizedBox(height: 2),
                Text(
                  'logged by ${log.loggedBy}',
                  style: TextStyle(
                    fontSize: 10.5,
                    color: isDark ? Colors.white30 : Colors.black26,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
