
import 'package:flutter/material.dart';
import 'CouponListItem.dart';
import 'CollectionItem.dart';


class CouponListView extends StatefulWidget {
  final VoidCallback onPressed;

  const CouponListView(this.onPressed, {super.key});

  @override
  State<CouponListView> createState() => _CouponListViewState();
}

class _CouponListViewState extends State<CouponListView> {
  String? selectedTag;

  final List<CollectionItem> items = const [
    CollectionItem(
      title: 'お気に入りのゲーム',
      category: 'ゲーム',
      tags: ['ゲーム', 'お気に入り', '購入済み'],
    ),
    CollectionItem(
      title: '音楽CDコレクション',
      category: '音楽',
      tags: ['音楽', '購入済み'],
    ),
    CollectionItem(
      title: '限定フィギュア',
      category: 'フィギュア',
      tags: ['フィギュア', 'お気に入り', '限定品'],
    ),
    CollectionItem(
      title: '積みゲーリスト',
      category: 'ゲーム',
      tags: ['ゲーム', '未プレイ'],
    ),
    CollectionItem(
      title: 'お気に入りのアルバム',
      category: '音楽',
      tags: ['音楽', 'お気に入り'],
    ),
    CollectionItem(
      title: '新作フィギュア',
      category: 'フィギュア',
      tags: ['フィギュア', '購入済み'],
    ),
  ];

  final List<String> tags = const [
    'ゲーム',
    '音楽',
    'フィギュア',
    'お気に入り',
    '購入済み',
    '未プレイ',
    '限定品',
  ];

  @override
  Widget build(BuildContext context) {
    final filteredItems = selectedTag == null
        ? items
        : items
            .where((item) => item.tags.contains(selectedTag))
            .toList();

    return Material(
      color: Colors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.fromLTRB(16, 20, 16, 8),
            child: Text(
              'My Collection',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              'タグでコレクションを絞り込む',
              style: TextStyle(color: Colors.grey),
            ),
          ),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                ChoiceChip(
                  label: const Text('すべて'),
                  selected: selectedTag == null,
                  onSelected: (_) {
                    setState(() {
                      selectedTag = null;
                    });
                  },
                ),
                const SizedBox(width: 8),
                ...tags.map(
                  (tag) => Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ChoiceChip(
                      label: Text(tag),
                      selected: selectedTag == tag,
                      onSelected: (_) {
                        setState(() {
                          selectedTag = selectedTag == tag ? null : tag;
                        });
                      },
                    ),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            child: Text(
              '${filteredItems.length} 件のアイテム',
              style: const TextStyle(color: Colors.grey),
            ),
          ),
          Expanded(
            child: filteredItems.isEmpty
                ? const Center(child: Text('該当するアイテムはありません'))
                : ListView.builder(
                    itemCount: filteredItems.length,
                    itemBuilder: (context, index) {
                      return CouponListItem(
                        item: filteredItems[index],
                        onPressed: widget.onPressed,
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
