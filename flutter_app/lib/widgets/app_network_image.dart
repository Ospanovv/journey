import 'package:flutter/material.dart';

import '../constants/app_colors.dart';

class AppNetworkImage extends StatefulWidget {
  const AppNetworkImage({
    super.key,
    this.url,
    this.urls = const <String>[],
    this.fit = BoxFit.cover,
    this.alignment = Alignment.center,
  }) : assert(url != null || urls.length > 0);

  final String? url;
  final List<String> urls;
  final BoxFit fit;
  final Alignment alignment;

  @override
  State<AppNetworkImage> createState() => _AppNetworkImageState();
}

class _AppNetworkImageState extends State<AppNetworkImage> {
  static final Set<String> _failedUrls = <String>{};
  static final Set<String> _workingUrls = <String>{};

  late List<String> _candidates;
  int _index = 0;

  @override
  void initState() {
    super.initState();
    _reinitializeCandidates();
  }

  @override
  void didUpdateWidget(covariant AppNetworkImage oldWidget) {
    super.didUpdateWidget(oldWidget);
    final oldList = <String>[
      if (oldWidget.url != null) oldWidget.url!,
      ...oldWidget.urls,
    ];
    final newList = <String>[
      if (widget.url != null) widget.url!,
      ...widget.urls,
    ];
    if (oldList.join('|') != newList.join('|')) {
      _reinitializeCandidates();
    }
  }

  void _reinitializeCandidates() {
    _candidates = _buildCandidates();
    _index = _preferredStartIndex(_candidates);
  }

  List<String> _buildCandidates() {
    final seen = <String>{};
    final candidates = <String>[];

    void add(String? value) {
      final url = value?.trim();
      if (url == null || url.isEmpty || seen.contains(url)) {
        return;
      }
      seen.add(url);
      candidates.add(url);
    }

    add(widget.url);
    for (final url in widget.urls) {
      add(url);
    }

    return candidates;
  }

  int _preferredStartIndex(List<String> candidates) {
    for (var i = 0; i < candidates.length; i++) {
      if (_workingUrls.contains(candidates[i])) {
        return i;
      }
    }
    for (var i = 0; i < candidates.length; i++) {
      if (!_failedUrls.contains(candidates[i])) {
        return i;
      }
    }
    return 0;
  }

  void _advanceCandidate() {
    for (var i = _index + 1; i < _candidates.length; i++) {
      if (!_failedUrls.contains(_candidates[i])) {
        if (mounted) {
          setState(() => _index = i);
        }
        return;
      }
    }
    if (_index < _candidates.length - 1 && mounted) {
      setState(() => _index = _index + 1);
    }
  }

  Widget _loadingPlaceholder() {
    return const ColoredBox(
      color: AppColors.gray200,
      child: Center(
        child: SizedBox(
          width: 20,
          height: 20,
          child: CircularProgressIndicator(
            strokeWidth: 2,
            color: AppColors.emerald600,
          ),
        ),
      ),
    );
  }

  Widget _finalPlaceholder() {
    return const ColoredBox(
      color: AppColors.gray200,
      child: Center(
        child: Icon(Icons.image_outlined, color: AppColors.gray500, size: 22),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_candidates.isEmpty) {
      return _finalPlaceholder();
    }

    final currentUrl = _candidates[_index];

    return Image.network(
      currentUrl,
      fit: widget.fit,
      alignment: widget.alignment,
      loadingBuilder: (context, child, loadingProgress) {
        if (loadingProgress == null) {
          _workingUrls.add(currentUrl);
          return child;
        }
        return _loadingPlaceholder();
      },
      errorBuilder: (context, error, stackTrace) {
        _failedUrls.add(currentUrl);
        if (_index < _candidates.length - 1) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (!mounted) {
              return;
            }
            _advanceCandidate();
          });
          return _loadingPlaceholder();
        }
        return _finalPlaceholder();
      },
    );
  }
}
