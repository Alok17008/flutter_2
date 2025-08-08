import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/home_bloc.dart';
import '../di/injectable.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String searchQuery = '';

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<HomeBloc>()..add(const HomeEvent.loadBonds()),
      child: Scaffold(
        backgroundColor: const Color(0xFFF5F6F8),
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          toolbarHeight: 80,
          title: const Padding(
            padding: EdgeInsets.only(left: 8.0),
            child: Text(
              'Home',
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
                fontSize: 26,
              ),
            ),
          ),
          centerTitle: false,
          automaticallyImplyLeading: false,
        ),
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              const SizedBox(height: 16),
              TextField(
                decoration: InputDecoration(
                  hintText: 'Search by Issuer Name or ISIN',
                  prefixIcon: const Icon(Icons.search, color: Colors.grey),
                  filled: true,
                  fillColor: Colors.white,
                  contentPadding: const EdgeInsets.symmetric(vertical: 18.0),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                ),
                onChanged: (query) {
                  setState(() => searchQuery = query);
                  context.read<HomeBloc>().add(HomeEvent.searchBonds(query));
                },
              ),
              const SizedBox(height: 20),
              Text(
                searchQuery.isEmpty ? 'SUGGESTED RESULTS' : 'SEARCH RESULTS',
                style: const TextStyle(
                  color: Colors.grey,
                  fontWeight: FontWeight.bold,
                  fontSize: 10,
                  letterSpacing: 1,
                ),
              ),
              const SizedBox(height: 12),
              Expanded(
                child: BlocBuilder<HomeBloc, HomeState>(
                  builder: (context, state) {
                    return state.when(
                      initial: () =>
                          const Center(child: CircularProgressIndicator()),
                      loading: () =>
                          const Center(child: CircularProgressIndicator()),
                      loaded: (bonds) => Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: ListView.separated(
                          itemCount: bonds.length,
                          separatorBuilder: (_, __) => searchQuery.isNotEmpty
                              ? const Divider(
                                  height: 1,
                                  thickness: 1,
                                  color: Color(0xFFE5E7EB),
                                  indent: 16,
                                  endIndent: 16,
                                )
                              : const SizedBox.shrink(),
                          itemBuilder: (context, index) {
                            final bond = bonds[index];
                            return Material(
                              color: Colors.transparent,
                              child: InkWell(
                                borderRadius: BorderRadius.circular(16),
                                onTap: () {
                                  Navigator.pushNamed(
                                    context,
                                    '/detail',
                                    arguments: bond.isin,
                                  );
                                },
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 12,
                                    horizontal: 16,
                                  ),
                                  child: Row(
                                    children: [
                                      Container(
                                        width: 40,
                                        height: 40,
                                        padding: EdgeInsets.all(5),
                                        decoration: BoxDecoration(
                                          color: Colors.white,
                                          shape: BoxShape.circle,
                                          border: Border.all(
                                            color: Color(0xFFE5E7EB),
                                            width: 0.4,
                                          ),
                                        ),
                                        child: CircleAvatar(
                                          radius: 31,
                                          backgroundColor: Colors.grey[200],
                                          backgroundImage: bond.logo != null
                                              ? NetworkImage(bond.logo!)
                                              : null,
                                          child: bond.logo == null
                                              ? const Icon(
                                                  Icons.business,
                                                  color: Colors.grey,
                                                )
                                              : null,
                                        ),
                                      ),
                                      const SizedBox(width: 16),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            _highlightText(
                                              bond.isin,
                                              searchQuery,
                                              const TextStyle(
                                                fontWeight: FontWeight.bold,
                                                fontSize: 14,
                                              ),
                                            ),
                                            const SizedBox(height: 2),
                                            Row(
                                              children: [
                                                _highlightText(
                                                  bond.rating ?? '',
                                                  searchQuery,
                                                  const TextStyle(
                                                    color: Colors.grey,
                                                    fontWeight: FontWeight.w500,
                                                    fontSize: 10,
                                                  ),
                                                ),
                                                if (bond.rating != null &&
                                                    bond.companyName != null)
                                                  const Text(
                                                    '  •  ',
                                                    style: TextStyle(
                                                      color: Colors.grey,
                                                    ),
                                                  ),
                                                _highlightText(
                                                  bond.companyName ?? '',
                                                  searchQuery,
                                                  const TextStyle(
                                                    color: Colors.grey,
                                                    fontWeight: FontWeight.w500,
                                                    fontSize: 10,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                      const Icon(
                                        Icons.chevron_right,
                                        color: Color(0xFF1447E6),
                                        size: 16,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                      error: (msg) => Center(child: Text(msg)),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}


Widget _highlightText(String text, String query, TextStyle style) {
  bool isBondTitle = RegExp(r'^[A-Z0-9]{8,}$').hasMatch(text);
  int highlightStart = text.length - 4;
  if (highlightStart < 0) highlightStart = 0;

  TextStyle highlightStyle = style.copyWith(
    fontWeight: FontWeight.bold,
    fontSize: (style.fontSize ?? 14) + 2,
  );
  TextStyle normalStyle = style.copyWith(
    fontWeight: FontWeight.normal,
    color: const Color(0xFF1E2939),
  );

  if (query.isEmpty) {
    if (!isBondTitle) return Text(text, style: style);
    return RichText(
      text: TextSpan(
        children: [
          TextSpan(text: text.substring(0, highlightStart), style: normalStyle),
          TextSpan(text: text.substring(highlightStart), style: highlightStyle),
        ],
        style: style.copyWith(color: style.color ?? Colors.black),
      ),
    );
  }


  final words = query
      .trim()
      .split(RegExp(r'\s+'))
      .where((w) => w.isNotEmpty)
      .toList();
  if (words.isEmpty) {
    if (!isBondTitle) return Text(text, style: style);
    return RichText(
      text: TextSpan(
        children: [
          TextSpan(text: text.substring(0, highlightStart), style: normalStyle),
          TextSpan(text: text.substring(highlightStart), style: highlightStyle),
        ],
        style: style.copyWith(color: style.color ?? Colors.black),
      ),
    );
  }
  final spans = <InlineSpan>[];
  int i = 0;
  final lowerText = text.toLowerCase();
  while (i < text.length) {
    int matchIndex = -1;
    int matchLength = 0;
    String? matchedWord;
    for (final word in words) {
      if (word.isEmpty) continue;
      final lowerWord = word.toLowerCase();
      if (lowerText.substring(i).startsWith(lowerWord)) {
        matchIndex = i;
        matchLength = lowerWord.length;
        matchedWord = text.substring(i, i + matchLength);
        break;
      }
    }
    
    bool inLast4 = isBondTitle && i >= highlightStart;
    if (matchIndex == i && matchedWord != null) {
      spans.add(
        TextSpan(
          text: matchedWord,
          style: (inLast4 ? highlightStyle : normalStyle).copyWith(
            backgroundColor: const Color(0x29D97706), 
          ),
        ),
      );
      i += matchLength;
    } else {
      spans.add(
        TextSpan(text: text[i], style: inLast4 ? highlightStyle : normalStyle),
      );
      i++;
    }
  }
  return RichText(
    text: TextSpan(
      children: spans,
      style: style.copyWith(color: style.color ?? Colors.black),
    ),
  );
}
