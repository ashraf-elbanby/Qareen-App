import 'package:flutter/material.dart';
import '../../domain/entities/ayah.dart';
import 'mushaf_page.dart';

class QuranPageView extends StatefulWidget {
  final String surahName;
  final List<Ayah> ayahs;
  final int surahId;
  final int? currentAyah;
  final int? selectedAyah; // ◄◄◄ جديد
  final Function(int?)? onSelectAyah; // ◄◄◄ جديد
  final VoidCallback? onNextSurah;
  final VoidCallback? onPreviousSurah;

  const QuranPageView({
    super.key,
    required this.surahName,
    required this.ayahs,
    required this.surahId,
    required this.currentAyah,
    this.selectedAyah, // ◄◄◄
    this.onSelectAyah, // ◄◄◄
    this.onNextSurah,
    this.onPreviousSurah,
  });

  @override
  State<QuranPageView> createState() => _QuranPageViewState();
}

class _QuranPageViewState extends State<QuranPageView> {
  final PageController _pageController = PageController();
  DateTime? _lastSwipeTime;

  @override
  void didUpdateWidget(covariant QuranPageView oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (widget.currentAyah != null &&
        widget.currentAyah != oldWidget.currentAyah) {
      _jumpToPageOfAyah(widget.currentAyah!);
    }
  }

  void _jumpToPageOfAyah(int ayahNumber) {
    final ayah = widget.ayahs.firstWhere(
      (e) => e.ayahNumber == ayahNumber,
      orElse: () => widget.ayahs.first,
    );

    final pages = widget.ayahs.map((e) => e.page).toSet().toList()..sort();
    final targetPageIndex = pages.indexOf(ayah.page);

    if (targetPageIndex != -1 && _pageController.hasClients) {
      _pageController.animateToPage(
        targetPageIndex,
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final pages = <int, List<Ayah>>{};
    for (var ayah in widget.ayahs) {
      pages.putIfAbsent(ayah.page, () => []);
      pages[ayah.page]!.add(ayah);
    }

    final sortedPages = pages.entries.toList()
      ..sort((a, b) => a.key.compareTo(b.key));

    return NotificationListener<ScrollNotification>(
      onNotification: (notification) {
        if (notification is OverscrollNotification) {
          final now = DateTime.now();
          if (_lastSwipeTime != null &&
              now.difference(_lastSwipeTime!).inMilliseconds < 1000) {
            return false;
          }

          final metrics = notification.metrics;
          final isAtEnd = metrics.pixels >= metrics.maxScrollExtent;
          final isAtStart = metrics.pixels <= metrics.minScrollExtent;
          final delta = notification.dragDetails?.primaryDelta;
          if (delta == null) return false;

          if (isAtEnd && delta < 0) {
            _lastSwipeTime = now;
            widget.onNextSurah?.call();
          }
          if (isAtStart && delta > 0) {
            _lastSwipeTime = now;
            widget.onPreviousSurah?.call();
          }
        }
        return false;
      },
      child: PageView.builder(
        controller: _pageController,
        reverse: true,
        physics: const BouncingScrollPhysics(),
        itemCount: sortedPages.length,
        itemBuilder: (context, index) {
          final entry = sortedPages[index];
          return MushafPage(
            page: entry.key,
            ayahs: entry.value,
            surahName: widget.surahName,
            surahId: widget.surahId,
            currentAyah: widget.currentAyah,
            selectedAyah: widget.selectedAyah, // ◄◄◄
            onSelectAyah: widget.onSelectAyah, // ◄◄◄
            isFirstPageOfSurah: entry.value.any((e) => e.ayahNumber == 1),
          );
        },
      ),
    );
  }
}
