import 'package:docmind/core/utlis/constants.dart';
import 'package:docmind/summary/presentation/views/summary_view.dart';
import 'package:docmind/summary/presentation/widgets/background_notice.dart';
import 'package:docmind/summary/presentation/widgets/document_header.dart';
import 'package:docmind/summary/presentation/widgets/failure_banner.dart';
import 'package:docmind/summary/presentation/widgets/key_takeaway.dart';
import 'package:docmind/summary/presentation/widgets/original_pdf_profile.dart';
import 'package:docmind/summary/presentation/widgets/summart_top_bar.dart';
import 'package:docmind/summary/presentation/widgets/summary_card.dart';
import 'package:flutter/material.dart';

class SummaryViewBody extends StatelessWidget {
  const SummaryViewBody({
    super.key,
    required this.status,
    this.currentPage = 18,
    this.totalPages = 24,
    this.onRetry,
    this.onViewAllTakeaways,
    this.onOpenOriginalPdf,
  });

  final SummaryStatus status;
  final int currentPage;
  final int totalPages;
  final VoidCallback? onRetry;
  final VoidCallback? onViewAllTakeaways;
  final VoidCallback? onOpenOriginalPdf;

  @override
  Widget build(BuildContext context) {
    final isLoading = status == SummaryStatus.loading;
    final isSuccess = status == SummaryStatus.success;
    final isFailure = status == SummaryStatus.failure;
    final progress = totalPages == 0
        ? 0.0
        : (currentPage / totalPages).clamp(0.0, 1.0);

    return SafeArea(
      child: Padding(
        padding: edgeInsets,
        child: CustomScrollView(
          slivers: [
            const SliverToBoxAdapter(
              child: SummaryTopBar(selectText: 'PDF Summary document'),
            ),
            const SliverToBoxAdapter(child: SizedBox(height: 18)),
            SliverToBoxAdapter(
              child: DocumentHeader(
                title: 'Q3 Financial Report',
                meta: 'PDF  •  $totalPages pages  •  Added today',
                status: status,
              ),
            ),
            const SliverToBoxAdapter(child: SizedBox(height: 18)),
            if (isFailure) ...[
              SliverToBoxAdapter(
                child: FailureBanner(
                  title: 'We could not read this file',
                  message:
                      'The PDF looks password-protected or damaged. Unlock it and try again, or pick another file.',
                  onTap: onRetry,
                ),
              ),
            ] else ...[
              SliverToBoxAdapter(
                child: SummaryCard(
                  isLoading: isLoading,
                  sectionsCount: 6,
                  currentPage: currentPage,
                  totalPages: totalPages,
                  progress: progress,
                ),
              ),
              const SliverToBoxAdapter(child: SizedBox(height: 22)),
              SliverToBoxAdapter(
                child: KeyTakeawaysSection(
                  isLoading: isLoading,
                  onViewAll: onViewAllTakeaways,
                ),
              ),
              if (isSuccess) ...[
                const SliverToBoxAdapter(child: SizedBox(height: 16)),
                SliverToBoxAdapter(
                  child: OriginalPdfTile(
                    pageCount: totalPages,
                    sizeLabel: '4.2 MB',
                    onTap: onOpenOriginalPdf,
                  ),
                ),
              ],
              if (isLoading) ...[
                const SliverToBoxAdapter(child: SizedBox(height: 16)),
                const SliverToBoxAdapter(child: BackgroundNotice()),
              ],
            ],
            const SliverToBoxAdapter(child: SizedBox(height: 24)),
          ],
        ),
      ),
    );
  }
}  

//TODO 1- view all keys view  2- all summary view 