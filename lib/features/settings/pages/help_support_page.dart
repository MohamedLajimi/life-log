import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:life_log/core/theme/app_colors.dart';
import 'package:life_log/core/theme/app_dimens.dart';
import 'package:life_log/core/theme/theme_extension.dart';
import 'package:url_launcher/url_launcher.dart';

class HelpSupportPage extends StatelessWidget {
  const HelpSupportPage({super.key});

  static const _supportEmail = 'support@lifelogapp.com';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('settings.help_support'.tr())),
      body: ListView(
        padding: AppDimens.pagePadding,
        children: [
          Card(
            child: Padding(
              padding: AppDimens.cardPaddingLarge,
              child: Column(
                children: [
                  Icon(
                    Icons.support_agent_rounded,
                    size: 48,
                    color: context.colorScheme.primary,
                  ),
                  const SizedBox(height: AppDimens.md),
                  Text(
                    'help.header'.tr(),
                    style: context.textTheme.titleMedium?.copyWith(
                      fontWeight: .w700,
                    ),
                    textAlign: .center,
                  ),
                  const SizedBox(height: AppDimens.xs),
                  Text(
                    'help.subheader'.tr(),
                    style: context.textTheme.bodySmall,
                    textAlign: .center,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: AppDimens.xxl),

          Text(
            'help.faq_title'.tr(),
            style: context.textTheme.titleSmall?.copyWith(
              fontWeight: .w700,
              letterSpacing: 1,
            ),
          ),
          const SizedBox(height: AppDimens.md),
          _FaqItem(question: 'help.faq_q1'.tr(), answer: 'help.faq_a1'.tr()),
          _FaqItem(question: 'help.faq_q2'.tr(), answer: 'help.faq_a2'.tr()),
          _FaqItem(question: 'help.faq_q3'.tr(), answer: 'help.faq_a3'.tr()),
          _FaqItem(question: 'help.faq_q4'.tr(), answer: 'help.faq_a4'.tr()),
          const SizedBox(height: AppDimens.xxl),

          Text(
            'help.contact_title'.tr(),
            style: context.textTheme.titleSmall?.copyWith(
              fontWeight: .w700,
              letterSpacing: 1,
            ),
          ),
          const SizedBox(height: AppDimens.md),
          Card(
            child: ListTile(
              leading: Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: AppColors.info.withValues(alpha: 0.12),
                  borderRadius: .circular(10),
                ),
                child: const Icon(
                  Icons.email_rounded,
                  color: AppColors.info,
                  size: 20,
                ),
              ),
              title: Text(
                'help.email_us'.tr(),
                style: context.textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              subtitle: Text(_supportEmail, style: context.textTheme.bodySmall),
              trailing: const Icon(
                Icons.arrow_forward_ios_rounded,
                size: 14,
                color: AppColors.textTertiary,
              ),
              onTap: () => _sendEmail(context),
            ),
          ),
          const SizedBox(height: AppDimens.huge),
        ],
      ),
    );
  }

  Future<void> _sendEmail(BuildContext context) async {
    final uri = Uri(
      scheme: 'mailto',
      path: _supportEmail,
      queryParameters: {'subject': 'LifeLog Support Request'},
    );
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }
}

class _FaqItem extends StatelessWidget {
  final String question;
  final String answer;

  const _FaqItem({required this.question, required this.answer});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const .only(bottom: AppDimens.sm),
      child: ExpansionTile(
        title: Text(
          question,
          style: context.textTheme.bodyMedium?.copyWith(fontWeight: .w600),
        ),
        childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        children: [
          Text(
            answer,
            style: context.textTheme.bodySmall?.copyWith(height: 1.5),
          ),
        ],
      ),
    );
  }
}
