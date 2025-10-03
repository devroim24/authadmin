class Agent {
  final String hocode;
  final String name;
  final String rsserver;
  final String ccserver;
  final String dbserver;
  final bool active;
  final String activekey;

  Agent({
    required this.hocode,
    required this.name,
    required this.rsserver,
    required this.ccserver,
    required this.dbserver,
    required this.active,
    required this.activekey,
  });

  factory Agent.fromJson(Map<String, dynamic> json) {
    return Agent(
      hocode: json['hocode'],
      name: json['name'],
      rsserver: json['rsserver'],
      ccserver: json['ccserver'],
      dbserver: json['dbserver'],
      active: json['active'] == 'true', // Convert string to boolean
      activekey: json['activekey'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'hocode': hocode,
      'name': name,
      'rsserver': rsserver,
      'ccserver': ccserver,
      'dbserver': dbserver,
      'active': active.toString(), // Convert boolean to string for API
      'activekey': activekey,
    };
  }
}
