import 'package:flutter/material.dart';

import '../models/experience_item.dart';
import '../theme/app_theme.dart';
import 'hover_lift.dart';
import 'reveal_on_scroll.dart';
import 'section_title.dart';

class ExperienceSection extends StatelessWidget {
  const ExperienceSection({required this.experience, super.key});
  final List<ExperienceItem> experience;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        const SectionTitle(
          kicker: 'Experience',
          title: 'My Experience',
          subtitle: 'From BSCS at KFUEIT to shipping complete Flutter products with real backends.',
        ),
        const SizedBox(height: 28),
        for (int i = 0; i < experience.length; i++)
          RevealOnScroll(
            delay: Duration(milliseconds: i * 130),
            child: IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  Column(
                    children: <Widget>[
                      Container(
                        width: 16,
                        height: 16,
                        margin: const EdgeInsets.only(top: 24),
                        decoration: BoxDecoration(
                          gradient: AppTheme.accentGradient,
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: AppTheme.background,
                            width: 3,
                          ),
                          boxShadow: const <BoxShadow>[
                            BoxShadow(color: Color(0x55A026E8), blurRadius: 14),
                          ],
                        ),
                      ),
                      if (i < experience.length - 1)
                        Expanded(
                          child: Container(width: 2, color: AppTheme.border),
                        ),
                    ],
                  ),
                  const SizedBox(width: 20),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.only(bottom: 18),
                      child: HoverLift(
                        child: Container(
                          padding: const EdgeInsets.all(24),
                          decoration: BoxDecoration(
                            gradient: AppTheme.panelGradient,
                            borderRadius: BorderRadius.circular(6),
                            border: Border.all(color: AppTheme.border),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              Wrap(
                                spacing: 12,
                                runSpacing: 8,
                                crossAxisAlignment: WrapCrossAlignment.center,
                                children: <Widget>[
                                  Text(
                                    experience[i].role,
                                    style: Theme.of(context)
                                        .textTheme
                                        .titleLarge,
                                  ),
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 11,
                                      vertical: 5,
                                    ),
                                    decoration: BoxDecoration(
                                      color: const Color(0xFF1D1030),
                                      borderRadius: BorderRadius.circular(3),
                                      border: Border.all(
                                        color: const Color(0xFF3B1D5E),
                                      ),
                                    ),
                                    child: Text(
                                      experience[i].period,
                                      style: const TextStyle(
                                        color: AppTheme.accentLight,
                                        fontSize: 12,
                                        fontWeight: FontWeight.w800,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 6),
                              Text(
                                experience[i].place,
                                style: const TextStyle(
                                  color: AppTheme.accentLight,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              const SizedBox(height: 11),
                              Text(
                                experience[i].description,
                                style: Theme.of(context).textTheme.bodyMedium,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}
