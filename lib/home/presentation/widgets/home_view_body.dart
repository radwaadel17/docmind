import 'package:docmind/core/utlis/app_colors.dart';
import 'package:docmind/core/utlis/assets.dart';
import 'package:docmind/core/utlis/constants.dart';
import 'package:docmind/core/utlis/routes_name.dart';
import 'package:docmind/core/utlis/text_styles.dart';
import 'package:docmind/home/models/document_model.dart';
import 'package:docmind/home/presentation/widgets/document_card.dart';
import 'package:docmind/home/presentation/widgets/empty_documents_section.dart';
import 'package:docmind/home/presentation/widgets/home_filter_chips.dart';
import 'package:docmind/home/presentation/widgets/home_header.dart';
import 'package:docmind/home/presentation/widgets/home_top_bar.dart';
import 'package:docmind/home/presentation/widgets/upload_banner_card.dart';
import 'package:flutter/material.dart';


class HomeViewBody extends StatefulWidget {
  const HomeViewBody({
    super.key,
    this.greeting = 'Good evening',
    this.documents = const [],
    this.onUploadTap,
    this.onSearchTap,
    this.onProfileTap,
    this.onSeeAllTap,
    this.onDocumentTap,
  });

  final String greeting;
  final List<DocumentItem> documents;
  final VoidCallback? onUploadTap;
  final VoidCallback? onSearchTap;
  final VoidCallback? onProfileTap;
  final VoidCallback? onSeeAllTap;
  final ValueChanged<DocumentItem>? onDocumentTap;

  @override
  State<HomeViewBody> createState() => _HomeViewBodyState();
}

class _HomeViewBodyState extends State<HomeViewBody> {
  DocumentStatus _selectedFilter = DocumentStatus.all;

  List<DocumentItem> get _filteredDocuments {
    switch (_selectedFilter) {
      case DocumentStatus.all:
        return widget.documents;
      case DocumentStatus.ready:
        return widget.documents
            .where((d) => d.status == DocumentStatus.ready)
            .toList();
      case DocumentStatus.processing:
        return widget.documents
            .where((d) => d.status == DocumentStatus.processing)
            .toList();
      case DocumentStatus.failed : 
      return widget.documents.where((d) => d.status 
      == DocumentStatus.failed).toList();
    }
  }
  void _onUploadTap(){
     Navigator.pushNamed(context, RoutesName.uploadScreen) ; 
  }

  @override
  Widget build(BuildContext context) {
    final readyCount = widget.documents.where((d)=> d.status == DocumentStatus.ready).length ;
    final processingCount = widget.documents
        .where((d) => d.status == DocumentStatus.processing)
        .length;
    final isEmpty = widget.documents.isEmpty;
    final visibleDocs = _filteredDocuments;

    return Stack(
      children:[ Positioned.fill(
        child: SafeArea(
          child: CustomScrollView(
            slivers: [
              HomeTopBar(
                userName: 'RA',
                searchIconSvg: Assets.assetsIconsSearch,
              ),
              HomeHeader(widget: widget, isEmpty: isEmpty, readyCount: 
              readyCount, processingCount: processingCount),
              if (isEmpty) ...[ // spread operator to include multiple widgets when the condition is true
                SliverPadding(
                  padding: edgeInsets,
                  sliver: SliverToBoxAdapter(
                    child: EmptyDocumentsSection(onUploadTap: _onUploadTap),
                  ),
                ),
              ] else ...[
                SliverPadding(
                  padding: edgeInsets,
                  sliver: SliverToBoxAdapter(
                    child: UploadBannerCard(onTap: _onUploadTap),
                  ),
                ),
                SliverPadding(
                  padding: edgeInsets,
                  sliver: SliverToBoxAdapter(
                    child: HomeFilterChips(
                      selectedFilter: _selectedFilter,
                      onChanged: (filter) => setState(() => _selectedFilter = filter),
                    ),
                  ),
                ),
                SliverPadding(
                  padding: edgeInsets,
                  sliver: SliverToBoxAdapter(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Recent documents',
                          style: AppTextStyles.textStyle16SemiBold(context).copyWith(color: AppColors.ink),
                        ),
                        GestureDetector(
                          onTap: widget.onSeeAllTap,
                          child: Text(
                            'See all',
                            style: AppTextStyles.textStyle14Regular(context)
                                .copyWith(color: AppColors.primary),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SliverPadding(
                  padding:  edgeInsets,
                  sliver: SliverList.separated(
                    itemCount: visibleDocs.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      final item = visibleDocs[index];
                      return DocumentCard(
                        item: item,
                        onTap: () => widget.onDocumentTap?.call(item),
                      );
                    },
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
      Positioned(
        bottom: 15,
        right: 15,
        left: 15,
        child: Padding(
          padding: edgeInsets,
          child: Text(
            'Answers come with the pages they were found on.',
            textAlign: TextAlign.center,
            style: AppTextStyles.textStyle13Regular(context),
          ),
        ),
      ),
      ] 
    );
  }
}


