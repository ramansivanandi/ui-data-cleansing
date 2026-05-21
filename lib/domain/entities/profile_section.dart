class ProfileItem {
  final String key;
  final String label;
  final String? subtitle;
  final String icon;
  final String status;

  const ProfileItem({
    required this.key,
    required this.label,
    this.subtitle,
    required this.icon,
    this.status = 'pending',
  });

  ProfileItem copyWith({String? status}) => ProfileItem(
        key: key,
        label: label,
        subtitle: subtitle,
        icon: icon,
        status: status ?? this.status,
      );
}

class ProfileSection {
  final String? title;
  final List<ProfileItem> items;

  const ProfileSection({this.title, required this.items});
}
