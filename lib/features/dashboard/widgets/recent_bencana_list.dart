import 'package:flutter/material.dart';
import 'package:sibena_web/core/theme/spacing.dart';
import 'package:sibena_web/features/bencana/models/bencana_model.dart';
import 'package:sibena_web/features/bencana/services/bencana_service.dart';
import 'package:sibena_web/features/bencana/pages/bencana_detail_page.dart';
import 'package:sibena_web/features/bencana/widgets/bencana_card.dart';

class RecentBencanaList extends StatelessWidget {
  final int limit;

  final Future<List<Bencana>> _future = BencanaService.fetchBencana();

  RecentBencanaList({super.key, this.limit = 5});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<Bencana>>(
      future: _future,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Padding(
            padding: EdgeInsets.all(Spacing.md),
            child: CircularProgressIndicator(),
          );
        }

        if (snapshot.hasError) {
          return const Padding(
            padding: EdgeInsets.all(Spacing.md),
            child: Text('Gagal memuat data bencana terbaru'),
          );
        }

        final list = snapshot.data ?? [];

        if (list.isEmpty) {
          return const Padding(
            padding: EdgeInsets.all(Spacing.md),
            child: Text('Belum ada data bencana'),
          );
        }

        final recent = list.take(limit).toList();

        return Column(
          children: recent.map((b) {
            return BencanaCard(
              b: b,
              compact: true,
              onTap: () {
                if (!context.mounted) return;

                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => BencanaDetailPage(bencana: b),
                  ),
                );
              },
            );
          }).toList(),
        );
      },
    );
  }
}
