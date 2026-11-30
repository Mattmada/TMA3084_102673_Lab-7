import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:material_ui/material_ui.dart';

class ServiceIconOption {
  final String key;
  final String label;
  final IconData icon;

  const ServiceIconOption({
    required this.key,
    required this.label,
    required this.icon,
  });
}

const List<ServiceIconOption> serviceIconOptions = <ServiceIconOption>[
  ServiceIconOption(key: 'support_agent', label: 'IT Support', icon: Icons.support_agent),
  ServiceIconOption(key: 'computer', label: 'Hardware', icon: Icons.computer),
  ServiceIconOption(key: 'design_services', label: 'Design', icon: Icons.design_services),
  ServiceIconOption(key: 'build', label: 'Maintenance', icon: Icons.build),
  ServiceIconOption(key: 'cloud', label: 'Cloud', icon: Icons.cloud),
  ServiceIconOption(key: 'security', label: 'Security', icon: Icons.security),
  ServiceIconOption(key: 'cleaning_services', label: 'Facility', icon: Icons.cleaning_services),
  ServiceIconOption(key: 'local_shipping', label: 'Logistics', icon: Icons.local_shipping),
  ServiceIconOption(key: 'school', label: 'Training', icon: Icons.school),
  ServiceIconOption(key: 'handyman', label: 'Repair', icon: Icons.handyman),
];

IconData iconDataFromKey(String key) {
  for (final ServiceIconOption option in serviceIconOptions) {
    if (option.key == key) {
      return option.icon;
    }
  }
  return Icons.miscellaneous_services;
}

class ServiceItem {
  final String id;
  final String title;
  final String description;
  final String iconKey;
  final DateTime? createdAt;

  const ServiceItem({
    required this.id,
    required this.title,
    required this.description,
    required this.iconKey,
    this.createdAt,
  });

  factory ServiceItem.fromFirestore(
    DocumentSnapshot<Map<String, dynamic>> doc,
  ) {
    final Map<String, dynamic> data = doc.data() ?? <String, dynamic>{};
    final dynamic rawTimestamp = data['createdAt'];
    DateTime? parsedDate;
    if (rawTimestamp is Timestamp) {
      parsedDate = rawTimestamp.toDate();
    }

    return ServiceItem(
      id: doc.id,
      title: (data['title'] as String?) ?? '',
      description: (data['description'] as String?) ?? '',
      iconKey: (data['icon'] as String?) ?? 'support_agent',
      createdAt: parsedDate,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'title': title,
      'description': description,
      'icon': iconKey,
    };
  }
}
