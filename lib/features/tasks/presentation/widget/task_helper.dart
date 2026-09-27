
enum  TaskStatus { warning, info }
  const  filters = ['New', 'Active', 'Waiting', 'Completed'];
  const  tasks = [
  TaskData(
    id: '#MT-00125',
    status: 'Visit Scheduled',
    clinic: 'Al Shifa Clinic',
    branch: 'Riyadh Branch',
    device: 'Candela GentleMax Pro',
    problem: 'Laser output drops during treatment',
    date: 'Today, Sep 20',
    time: '10:30 AM',
    service: 'Corrective Maintenance',
    priority: 'High',
    action: 'Start Trip',
    statusColor:  TaskStatus.warning,
  ),
  TaskData(
    id: '#MT-00109',
    status: 'Inspection In Progress',
    clinic: 'Care Plus Polyclinic',
    branch: 'North Riyadh',
    device: 'Mindray BeneVision N22',
    problem: 'ECG signal artifact',
    date: 'Today, Sep 20',
    time: '03:30 PM',
    service: 'Corrective Maintenance',
    priority: 'Follow-up',
    action: 'Continue Inspection',
    statusColor:  TaskStatus.info,
  ),
];
class  TaskData {
  const  TaskData({required this.id, required this.status, required this.clinic, required this.branch, required this.device, required this.problem, required this.date, required this.time, required this.service, required this.priority, required this.action, required this.statusColor});
  final String id, status, clinic, branch, device, problem, date, time, service, priority, action;
  final  TaskStatus statusColor;
}