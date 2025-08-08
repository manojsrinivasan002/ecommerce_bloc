import 'package:flutter/Material.dart';
import 'package:flutter/cupertino.dart';

class SearchFieldDelegate extends SliverPersistentHeaderDelegate {
  final TextField _searchBar;

  SearchFieldDelegate(this._searchBar);

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    return Container(
      decoration: BoxDecoration(color: Colors.grey.shade100),
      height: 60,
      child: _searchBar,
    );
  }

  @override
  double get maxExtent => 60;

  @override
  double get minExtent => 60;

  @override
  bool shouldRebuild(covariant SliverPersistentHeaderDelegate oldDelegate) =>
      true;
}
