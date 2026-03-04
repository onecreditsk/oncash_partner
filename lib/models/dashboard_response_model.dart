import 'dart:convert';

DashboardResponseModel dashboardResponseModelFromJson(String str) => DashboardResponseModel.fromJson(json.decode(str));

String dashboardResponseModelToJson(DashboardResponseModel data) => json.encode(data.toJson());

class DashboardResponseModel {
  bool? success;
  int? totalLeads;
  int? completedLeads;
  int? performance;
  int? cancelledLeads;
  int? droppedLeads;
  int? totalExecutives;
  int? newLeads;
  int? inProgressLeads;
  String? name;
  int? pickLeadsCount;
  double? rating;

  DashboardResponseModel({
    this.success,
    this.totalLeads,
    this.completedLeads,
    this.performance,
    this.cancelledLeads,
    this.droppedLeads,
    this.totalExecutives,
    this.newLeads,
    this.inProgressLeads,
    this.pickLeadsCount,
    this.name,
    this.rating
  });

  DashboardResponseModel copyWith({
    bool? success,
    int? totalLeads,
    int? completedLeads,
    int? performance,
    int? cancelledLeads,
    int? droppedLeads,
    int? totalExecutives,
    int? newLeads,
    int? inProgressLeads,
    int? pickLeadsCount,
    String? name,
    double? rating,
  }) =>
      DashboardResponseModel(
        success: success ?? this.success,
        totalLeads: totalLeads ?? this.totalLeads,
        completedLeads: completedLeads ?? this.completedLeads,
        performance: performance ?? this.performance,
        cancelledLeads: cancelledLeads ?? this.cancelledLeads,
        droppedLeads: droppedLeads ?? this.droppedLeads,
        totalExecutives: totalExecutives ?? this.totalExecutives,
        newLeads: newLeads ?? this.newLeads,
        inProgressLeads: inProgressLeads ?? this.inProgressLeads,
        pickLeadsCount: pickLeadsCount ?? this.pickLeadsCount,
        name: name ?? this.name,
        rating: rating,
      );

  factory DashboardResponseModel.fromJson(Map<String, dynamic> json) => DashboardResponseModel(
    success: json["success"],
    totalLeads: json["total_leads"],
    completedLeads: json["completed_leads"],
    performance: json["performance"],
    cancelledLeads: json["cancelled_leads"],
    droppedLeads: json["dropped_leads"],
    totalExecutives: json["total_executives"],
    newLeads: json["new_leads"],
    inProgressLeads: json["in_progress_leads"],
    pickLeadsCount: json["pick_lead_count"],
    name: json["name"],
    rating: json["rating"],
  );

  Map<String, dynamic> toJson() => {
    "success": success,
    "total_leads": totalLeads,
    "completed_leads": completedLeads,
    "performance": performance,
    "cancelled_leads": cancelledLeads,
    "dropped_leads": droppedLeads,
    "total_executives": totalExecutives,
    "new_leads": newLeads,
    "in_progress_leads": inProgressLeads,
    "pick_lead_count": pickLeadsCount,
    "name": name,
    "rating": rating,
  };
}
