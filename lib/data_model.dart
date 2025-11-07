// Model Classes
class ApiResponse {
  final String status;
  final int statusCode;
  final String message;
  final String timestamp;
  final Data data;
  final Pagination pagination;
  final Links links;
  final Meta meta;

  ApiResponse({
    required this.status,
    required this.statusCode,
    required this.message,
    required this.timestamp,
    required this.data,
    required this.pagination,
    required this.links,
    required this.meta,
  });

  factory ApiResponse.fromJson(Map<String, dynamic> json) {
    return ApiResponse(
      status: json['status'],
      statusCode: json['statusCode'],
      message: json['message'],
      timestamp: json['timestamp'],
      data: Data.fromJson(json['data']),
      pagination: Pagination.fromJson(json['pagination']),
      links: Links.fromJson(json['links']),
      meta: Meta.fromJson(json['meta']),
    );
  }
}

class Data {
  final List<User> users;

  Data({required this.users});

  factory Data.fromJson(Map<String, dynamic> json) {
    var list = json['users'] as List;
    List<User> usersList = list.map((i) => User.fromJson(i)).toList();
    return Data(users: usersList);
  }
}

class User {
  final int id;
  final String username;
  final String email;
  final String firstName;
  final String lastName;
  final int age;
  final bool isActive;
  final String role;
  final String createdAt;
  final String updatedAt;
  final Profile profile;
  final Preferences preferences;

  User({
    required this.id,
    required this.username,
    required this.email,
    required this.firstName,
    required this.lastName,
    required this.age,
    required this.isActive,
    required this.role,
    required this.createdAt,
    required this.updatedAt,
    required this.profile,
    required this.preferences,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      username: json['username'],
      email: json['email'],
      firstName: json['firstName'],
      lastName: json['lastName'],
      age: json['age'],
      isActive: json['isActive'],
      role: json['role'],
      createdAt: json['createdAt'],
      updatedAt: json['updatedAt'],
      profile: Profile.fromJson(json['profile']),
      preferences: Preferences.fromJson(json['preferences']),
    );
  }
}

class Profile {
  final String avatar;
  final String bio;
  final String location;
  final String phoneNumber;

  Profile({
    required this.avatar,
    required this.bio,
    required this.location,
    required this.phoneNumber,
  });

  factory Profile.fromJson(Map<String, dynamic> json) {
    return Profile(
      avatar: json['avatar'],
      bio: json['bio'],
      location: json['location'],
      phoneNumber: json['phoneNumber'],
    );
  }
}

class Preferences {
  final String theme;
  final bool notifications;
  final String language;

  Preferences({
    required this.theme,
    required this.notifications,
    required this.language,
  });

  factory Preferences.fromJson(Map<String, dynamic> json) {
    return Preferences(
      theme: json['theme'],
      notifications: json['notifications'],
      language: json['language'],
    );
  }
}

class Pagination {
  final int currentPage;
  final int totalPages;
  final int pageSize;
  final int totalRecords;
  final bool hasNextPage;
  final bool hasPreviousPage;

  Pagination({
    required this.currentPage,
    required this.totalPages,
    required this.pageSize,
    required this.totalRecords,
    required this.hasNextPage,
    required this.hasPreviousPage,
  });

  factory Pagination.fromJson(Map<String, dynamic> json) {
    return Pagination(
      currentPage: json['currentPage'],
      totalPages: json['totalPages'],
      pageSize: json['pageSize'],
      totalRecords: json['totalRecords'],
      hasNextPage: json['hasNextPage'],
      hasPreviousPage: json['hasPreviousPage'],
    );
  }
}

class Links {
  final String self;
  final String? next;
  final String? previous;
  final String first;
  final String last;

  Links({
    required this.self,
    this.next,
    this.previous,
    required this.first,
    required this.last,
  });

  factory Links.fromJson(Map<String, dynamic> json) {
    return Links(
      self: json['self'],
      next: json['next'],
      previous: json['previous'],
      first: json['first'],
      last: json['last'],
    );
  }
}

class Meta {
  final String apiVersion;
  final String requestId;
  final String processingTime;

  Meta({
    required this.apiVersion,
    required this.requestId,
    required this.processingTime,
  });

  factory Meta.fromJson(Map<String, dynamic> json) {
    return Meta(
      apiVersion: json['apiVersion'],
      requestId: json['requestId'],
      processingTime: json['processingTime'],
    );
  }
}