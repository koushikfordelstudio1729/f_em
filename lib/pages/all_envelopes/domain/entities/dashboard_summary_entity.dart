class DashboardSummaryEntity {
  final String? count;
  DashboardSummaryEntity({this.count});

  @override
  String toString() {
    return 'DashboardSummaryEntity(count: $count)';
  }
  Map<String, dynamic> toJson(){
    return{
        'count': count
    };
  }
  factory DashboardSummaryEntity.fromJson(Map<String, dynamic> json){
    return DashboardSummaryEntity(
        count: json['count']
    );
  }
}