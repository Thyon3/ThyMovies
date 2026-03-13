import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// Modern search field with debouncing and suggestions
/// 
/// This widget provides an advanced search experience with:
/// - Debounced search to reduce API calls
/// - Search history
/// - Suggestions dropdown
/// - Clear button
/// - Loading states
class ModernSearchField extends StatefulWidget {
  final String? hintText;
  final String? initialValue;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final VoidCallback? onClear;
  final Future<List<String>> Function(String query)? getSuggestions;
  final bool showSuggestions;
  final bool showHistory;
  final int maxHistoryItems;
  final Duration debounceDelay;
  final int minCharsForSearch;
  final TextEditingController? controller;
  final FocusNode? focusNode;
  final TextInputType keyboardType;
  final TextInputAction textInputAction;
  final bool autocorrect;
  final bool enableSuggestions;
  final List<String>? history;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final EdgeInsets? contentPadding;
  final InputBorder? border;
  final TextStyle? textStyle;
  final TextStyle? hintStyle;
  final Color? fillColor;
  final bool filled;
  final double borderRadius;

  const ModernSearchField({
    super.key,
    this.hintText,
    this.initialValue,
    this.onChanged,
    this.onSubmitted,
    this.onClear,
    this.getSuggestions,
    this.showSuggestions = true,
    this.showHistory = true,
    this.maxHistoryItems = 10,
    this.debounceDelay = const Duration(milliseconds: 300),
    this.minCharsForSearch = 2,
    this.controller,
    this.focusNode,
    this.keyboardType = TextInputType.text,
    this.textInputAction = TextInputAction.search,
    this.autocorrect = true,
    this.enableSuggestions = true,
    this.history,
    this.prefixIcon,
    this.suffixIcon,
    this.contentPadding,
    this.border,
    this.textStyle,
    this.hintStyle,
    this.fillColor,
    this.filled = true,
    this.borderRadius = 12.0,
  });

  @override
  State<ModernSearchField> createState() => _ModernSearchFieldState();
}

class _ModernSearchFieldState extends State<ModernSearchField> {
  late TextEditingController _controller;
  late FocusNode _focusNode;
  Timer? _debounceTimer;
  List<String> _suggestions = [];
  List<String> _history = [];
  bool _isLoading = false;
  bool _showSuggestionsOverlay = false;
  OverlayEntry? _overlayEntry;

  @override
  void initState() {
    super.initState();
    _controller = widget.controller ?? TextEditingController(text: widget.initialValue);
    _focusNode = widget.focusNode ?? FocusNode();
    _history = widget.history?.toList() ?? [];
    
    _controller.addListener(_onTextChanged);
    _focusNode.addListener(_onFocusChanged);
  }

  @override
  void dispose() {
    _debounceTimer?.cancel();
    _removeOverlay();
    if (widget.controller == null) {
      _controller.dispose();
    }
    if (widget.focusNode == null) {
      _focusNode.dispose();
    }
    super.dispose();
  }

  void _onTextChanged() {
    final text = _controller.text;
    
    // Clear previous timer
    _debounceTimer?.cancel();
    
    // Update suggestions visibility
    if (text.isEmpty && _focusNode.hasFocus) {
      _showHistory();
    } else if (text.length >= widget.minCharsForSearch) {
      // Start debounced search
      _debounceTimer = Timer(widget.debounceDelay, () {
        _performSearch(text);
      });
    } else {
      _hideSuggestions();
    }
    
    widget.onChanged?.call(text);
  }

  void _onFocusChanged() {
    if (_focusNode.hasFocus) {
      if (_controller.text.isEmpty) {
        _showHistory();
      } else if (_controller.text.length >= widget.minCharsForSearch) {
        _showSuggestions();
      }
    } else {
      _hideSuggestions();
    }
  }

  Future<void> _performSearch(String query) async {
    if (widget.getSuggestions == null) return;
    
    setState(() {
      _isLoading = true;
    });
    
    try {
      final suggestions = await widget.getSuggestions!(query);
      setState(() {
        _suggestions = suggestions;
        _isLoading = false;
      });
      _showSuggestions();
    } catch (e) {
      setState(() {
        _isLoading = false;
      });
    }
  }

  void _showHistory() {
    if (!widget.showHistory || _history.isEmpty) return;
    
    _showSuggestionsOverlay(_history.map((item) => _SuggestionItem(
      text: item,
      onTap: () => _selectSuggestion(item),
      onRemove: () => _removeFromHistory(item),
      showRemove: true,
    )).toList());
  }

  void _showSuggestions() {
    if (!widget.showSuggestions) return;
    
    final items = <Widget>[];
    
    // Add suggestions
    for (final suggestion in _suggestions) {
      items.add(_SuggestionItem(
        text: suggestion,
        onTap: () => _selectSuggestion(suggestion),
      ));
    }
    
    if (items.isEmpty && _isLoading) {
      items.add(_LoadingSuggestion());
    }
    
    _showSuggestionsOverlay(items);
  }

  void _showSuggestionsOverlay(List<Widget> items) {
    if (items.isEmpty) {
      _hideSuggestions();
      return;
    }
    
    _removeOverlay();
    
    final renderBox = context.findRenderObject() as RenderBox;
    final position = renderBox.localToGlobal(Offset.zero);
    final size = renderBox.size;
    
    _overlayEntry = OverlayEntry(
      builder: (context) => Positioned(
        left: position.dx,
        top: position.dy + size.height,
        width: size.width,
        child: Material(
          elevation: 8,
          borderRadius: BorderRadius.circular(widget.borderRadius),
          child: Container(
            constraints: const BoxConstraints(maxHeight: 200),
            child: ListView(
              shrinkWrap: true,
              padding: EdgeInsets.zero,
              children: items,
            ),
          ),
        ),
      ),
    );
    
    Overlay.of(context).insert(_overlayEntry!);
    setState(() {
      _showSuggestionsOverlay = true;
    });
  }

  void _hideSuggestions() {
    _removeOverlay();
    setState(() {
      _showSuggestionsOverlay = false;
    });
  }

  void _removeOverlay() {
    _overlayEntry?.remove();
    _overlayEntry = null;
  }

  void _selectSuggestion(String suggestion) {
    _controller.text = suggestion;
    _controller.selection = TextSelection.fromPosition(
      TextPosition(offset: suggestion.length),
    );
    _hideSuggestions();
    _addToHistory(suggestion);
    widget.onSubmitted?.call(suggestion);
  }

  void _addToHistory(String query) {
    if (!widget.showHistory) return;
    
    setState(() {
      _history.remove(query);
      _history.insert(0, query);
      if (_history.length > widget.maxHistoryItems) {
        _history = _history.take(widget.maxHistoryItems).toList();
      }
    });
  }

  void _removeFromHistory(String item) {
    setState(() {
      _history.remove(item);
    });
    
    if (_history.isEmpty) {
      _hideSuggestions();
    } else {
      _showHistory();
    }
  }

  void _clearSearch() {
    _controller.clear();
    _hideSuggestions();
    widget.onClear?.call();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextField(
          controller: _controller,
          focusNode: _focusNode,
          keyboardType: widget.keyboardType,
          textInputAction: widget.textInputAction,
          autocorrect: widget.autocorrect,
          enableSuggestions: widget.enableSuggestions,
          style: widget.textStyle,
          decoration: InputDecoration(
            hintText: widget.hintText ?? 'Search...',
            hintStyle: widget.hintStyle,
            prefixIcon: widget.prefixIcon ?? const Icon(Icons.search),
            suffixIcon: _buildSuffixIcon(),
            contentPadding: widget.contentPadding ?? const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 12,
            ),
            border: widget.border ?? OutlineInputBorder(
              borderRadius: BorderRadius.circular(widget.borderRadius),
            ),
            enabledBorder: widget.border ?? OutlineInputBorder(
              borderRadius: BorderRadius.circular(widget.borderRadius),
              borderSide: BorderSide(
                color: Theme.of(context).colorScheme.outline,
              ),
            ),
            focusedBorder: widget.border ?? OutlineInputBorder(
              borderRadius: BorderRadius.circular(widget.borderRadius),
              borderSide: BorderSide(
                color: Theme.of(context).colorScheme.primary,
                width: 2,
              ),
            ),
            fillColor: widget.fillColor ?? Theme.of(context).colorScheme.surface,
            filled: widget.filled,
          ),
          onSubmitted: (value) {
            _hideSuggestions();
            if (value.isNotEmpty) {
              _addToHistory(value);
            }
            widget.onSubmitted?.call(value);
          },
        ),
      ],
    );
  }

  Widget _buildSuffixIcon() {
    if (_controller.text.isNotEmpty) {
      return widget.suffixIcon ?? IconButton(
        icon: const Icon(Icons.clear),
        onPressed: _clearSearch,
      );
    }
    
    if (_isLoading) {
      return const SizedBox(
        width: 20,
        height: 20,
        child: CircularProgressIndicator(strokeWidth: 2),
      );
    }
    
    return widget.suffixIcon ?? const SizedBox.shrink();
  }
}

/// Individual suggestion item widget
class _SuggestionItem extends StatelessWidget {
  final String text;
  final VoidCallback onTap;
  final VoidCallback? onRemove;
  final bool showRemove;

  const _SuggestionItem({
    required this.text,
    required this.onTap,
    this.onRemove,
    this.showRemove = false,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      dense: true,
      leading: showRemove ? const Icon(Icons.history) : const Icon(Icons.search),
      title: Text(text),
      trailing: showRemove
          ? IconButton(
              icon: const Icon(Icons.close, size: 16),
              onPressed: onRemove,
            )
          : null,
      onTap: onTap,
    );
  }
}

/// Loading suggestion item
class _LoadingSuggestion extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return const ListTile(
      dense: true,
      leading: SizedBox(
        width: 20,
        height: 20,
        child: CircularProgressIndicator(strokeWidth: 2),
      ),
      title: Text('Searching...'),
    );
  }
}

/// Search results widget with filtering
class SearchResults<T> extends StatelessWidget {
  final List<T> items;
  final String query;
  final Widget Function(BuildContext context, T item, String query) itemBuilder;
  final Widget? emptyWidget;
  final ScrollController? scrollController;
  final EdgeInsets? padding;

  const SearchResults({
    super.key,
    required this.items,
    required this.query,
    required this.itemBuilder,
    this.emptyWidget,
    this.scrollController,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty && query.isNotEmpty) {
      return emptyWidget ?? _buildEmptyWidget();
    }

    return ListView.builder(
      controller: scrollController,
      padding: padding,
      itemCount: items.length,
      itemBuilder: (context, index) {
        return itemBuilder(context, items[index], query);
      },
    );
  }

  Widget _buildEmptyWidget() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.search_off,
            size: 64,
            color: Theme.of(context).disabledColor,
          ),
          const SizedBox(height: 16),
          Text(
            'No results found',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          Text(
            'Try searching with different keywords',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: Theme.of(context).disabledColor,
            ),
          ),
        ],
      ),
    );
  }
}

/// Search provider for state management
class SearchProvider<T> extends ChangeNotifier {
  List<T> _allItems = [];
  List<T> _filteredItems = [];
  String _query = '';
  bool _isLoading = false;

  List<T> get items => _filteredItems;
  List<T> get allItems => _allItems;
  String get query => _query;
  bool get isLoading => _isLoading;

  void setItems(List<T> items) {
    _allItems = items;
    _filterItems();
  }

  void search(String query) {
    _query = query;
    _filterItems();
  }

  void _filterItems() {
    if (_query.isEmpty) {
      _filteredItems = _allItems;
    } else {
      _filteredItems = _allItems.where((item) {
        // This should be overridden by specific implementations
        return item.toString().toLowerCase().contains(_query.toLowerCase());
      }).toList();
    }
    notifyListeners();
  }

  void setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }
}
