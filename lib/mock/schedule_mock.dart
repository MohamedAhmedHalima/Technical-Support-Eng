const scheduleMock = <int, List<Map<String, String>>>{
  DateTime.saturday: [
    {
      'time': '09:00 AM',
      'clinic': 'Al Noor Medical Center',
      'clinicAr': 'مركز النور الطبي',
      'device': 'Philips IntelliVue MX450',
      'status': 'Preventive Maintenance',
    },
    {
      'time': '10:30 AM',
      'clinic': 'Al Shifa Clinic',
      'clinicAr': 'عيادة الشفاء',
      'device': 'Candela GentleMax Pro',
      'status': 'Visit Scheduled',
    },
    {
      'time': '03:30 PM',
      'clinic': 'Care Plus Polyclinic',
      'clinicAr': 'مجمع كير بلس الطبي',
      'device': 'Mindray BeneVision N22',
      'status': 'Inspection in Progress',
    },
  ],
  DateTime.monday: [
    {
      'time': '11:00 AM',
      'clinic': 'Riyadh Care Hospital',
      'clinicAr': 'مستشفى رعاية الرياض',
      'device': 'Drager Savina 300',
      'status': 'Visit Scheduled',
    },
  ],
  DateTime.wednesday: [
    {
      'time': '01:15 PM',
      'clinic': 'Al Amal Polyclinic',
      'clinicAr': 'مجمع الأمل الطبي',
      'device': 'Mindray DC-70',
      'status': 'Preventive Maintenance',
    },
  ],
};
