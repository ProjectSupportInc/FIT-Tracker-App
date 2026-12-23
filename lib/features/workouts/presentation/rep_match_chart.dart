import 'package:flutter/material.dart';

/// Indexed by the tracker’s rep number so a missing score stays a gap.
class RepMatchChart extends StatelessWidget {
  const RepMatchChart({super.key, required this.matches, required this.count});

  final List<int?> matches;
  final int count;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    const barWidth = 34.0;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Movement consistency', style: theme.textTheme.titleMedium),
        const Text('Rep 1 is your reference. Taller bars mean a closer match.'),
        SizedBox(
          height: 76,
          width: count * barWidth,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            reverse: true,
            itemExtent: barWidth,
            itemCount: count,
            itemBuilder: (context, index) {
              final rep = count - index;
              final score = rep <= matches.length ? matches[rep - 1] : null;
              final description = score != null
                  ? '$score percent match'
                  : rep == 1
                      ? 'reference'
                      : 'no score';
              return Semantics(
                label: 'Rep $rep, $description',
                excludeSemantics: true,
                child:
                    Column(mainAxisAlignment: MainAxisAlignment.end, children: [
                  if (score != null)
                    Container(
                      height: 3 + 47 * score / 100,
                      width: 16,
                      decoration: BoxDecoration(
                        color: colors.primary,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    )
                  else
                    Icon(rep == 1 ? Icons.diamond_outlined : Icons.remove,
                        size: 14, color: colors.onSurfaceVariant),
                  const SizedBox(height: 4),
                  SizedBox(
                    height: 20,
                    child:
                        FittedBox(fit: BoxFit.scaleDown, child: Text('$rep')),
                  ),
                ]),
              );
            },
          ),
        ),
      ],
    );
  }
}
