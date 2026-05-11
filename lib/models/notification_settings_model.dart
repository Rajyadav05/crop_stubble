class NotificationSettingsModel {
  final bool listingAlerts;
  final bool orderAlerts;
  final bool logisticsAlerts;
  final bool paymentAlerts;
  final bool systemAlerts;

  NotificationSettingsModel({
    this.listingAlerts = true,
    this.orderAlerts = true,
    this.logisticsAlerts = true,
    this.paymentAlerts = true,
    this.systemAlerts = true,
  });

  Map<String, dynamic> toJson() => {
    'listing_alerts': listingAlerts,
    'order_alerts': orderAlerts,
    'logistics_alerts': logisticsAlerts,
    'payment_alerts': paymentAlerts,
    'system_alerts': systemAlerts,
  };

  factory NotificationSettingsModel.fromJson(Map<String, dynamic> json) {
    return NotificationSettingsModel(
      listingAlerts: json['listing_alerts'] as bool? ?? true,
      orderAlerts: json['order_alerts'] as bool? ?? true,
      logisticsAlerts: json['logistics_alerts'] as bool? ?? true,
      paymentAlerts: json['payment_alerts'] as bool? ?? true,
      systemAlerts: json['system_alerts'] as bool? ?? true,
    );
  }

  NotificationSettingsModel copyWith({
    bool? listingAlerts,
    bool? orderAlerts,
    bool? logisticsAlerts,
    bool? paymentAlerts,
    bool? systemAlerts,
  }) {
    return NotificationSettingsModel(
      listingAlerts: listingAlerts ?? this.listingAlerts,
      orderAlerts: orderAlerts ?? this.orderAlerts,
      logisticsAlerts: logisticsAlerts ?? this.logisticsAlerts,
      paymentAlerts: paymentAlerts ?? this.paymentAlerts,
      systemAlerts: systemAlerts ?? this.systemAlerts,
    );
  }
}
