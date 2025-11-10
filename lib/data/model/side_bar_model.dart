class SideBarModel {
  final String? key;
  final String icon;
  final String title;
  final int? index;
  final List<SideBarModel>? subItems;

  const SideBarModel({
    this.key,
    required this.index,
    required this.icon,
    required this.title,
    this.subItems,
  });
}
