// Model Classes
class ApiResponse {
  String? status;
  int? statusCode;
  String? message;
  String? timestamp;
  Data? data;
  Pagination? pagination;
  Links? links;
  Meta? meta;

  ApiResponse({
    this.status,
    this.statusCode,
    this.message,
    this.timestamp,
    this.data,
    this.pagination,
    this.links,
    this.meta,
  });

  factory ApiResponse.fromJson(Map<String, dynamic> json) {
    return ApiResponse(
      status: json['status'],
      statusCode: json['statusCode'],
      message: json['message'],
      timestamp: json['timestamp'],
      data: json['data'] != null ? Data.fromJson(json['data']) : null,
      pagination: json['pagination'] != null ? Pagination.fromJson(json['pagination']) : null,
      links: json['links'] != null ? Links.fromJson(json['links']) : null,
      meta: json['meta'] != null ? Meta.fromJson(json['meta']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'statusCode': statusCode,
      'message': message,
      'timestamp': timestamp,
      'data': data?.toJson(),
      'pagination': pagination?.toJson(),
      'links': links?.toJson(),
      'meta': meta?.toJson(),
    };
  }
}

class Data {
  List<User>? users;

  Data({this.users});

  factory Data.fromJson(Map<String, dynamic> json) {
    return Data(
      users: json['users'] != null
          ? (json['users'] as List).map((user) => User.fromJson(user)).toList()
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'users': users?.map((user) => user.toJson()).toList(),
    };
  }
}

class User {
  int? id;
  String? username;
  String? email;
  String? firstName;
  String? lastName;
  int? age;
  bool? isActive;
  String? role;
  String? createdAt;
  String? updatedAt;
  Profile? profile;
  Preferences? preferences;

  User({
    this.id,
    this.username,
    this.email,
    this.firstName,
    this.lastName,
    this.age,
    this.isActive,
    this.role,
    this.createdAt,
    this.updatedAt,
    this.profile,
    this.preferences,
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
      profile: json['profile'] != null ? Profile.fromJson(json['profile']) : null,
      preferences: json['preferences'] != null ? Preferences.fromJson(json['preferences']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'username': username,
      'email': email,
      'firstName': firstName,
      'lastName': lastName,
      'age': age,
      'isActive': isActive,
      'role': role,
      'createdAt': createdAt,
      'updatedAt': updatedAt,
      'profile': profile?.toJson(),
      'preferences': preferences?.toJson(),
    };
  }
}

class Profile {
  String? avatar;
  String? bio;
  String? location;
  String? phoneNumber;

  Profile({
    this.avatar,
    this.bio,
    this.location,
    this.phoneNumber,
  });

  factory Profile.fromJson(Map<String, dynamic> json) {
    return Profile(
      avatar: json['avatar'],
      bio: json['bio'],
      location: json['location'],
      phoneNumber: json['phoneNumber'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'avatar': avatar,
      'bio': bio,
      'location': location,
      'phoneNumber': phoneNumber,
    };
  }
}

class Preferences {
  String? theme;
  bool? notifications;
  String? language;

  Preferences({
    this.theme,
    this.notifications,
    this.language,
  });

  factory Preferences.fromJson(Map<String, dynamic> json) {
    return Preferences(
      theme: json['theme'],
      notifications: json['notifications'],
      language: json['language'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'theme': theme,
      'notifications': notifications,
      'language': language,
    };
  }
}

class Pagination {
  int? currentPage;
  int? totalPages;
  int? pageSize;
  int? totalRecords;
  bool? hasNextPage;
  bool? hasPreviousPage;

  Pagination({
    this.currentPage,
    this.totalPages,
    this.pageSize,
    this.totalRecords,
    this.hasNextPage,
    this.hasPreviousPage,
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

  Map<String, dynamic> toJson() {
    return {
      'currentPage': currentPage,
      'totalPages': totalPages,
      'pageSize': pageSize,
      'totalRecords': totalRecords,
      'hasNextPage': hasNextPage,
      'hasPreviousPage': hasPreviousPage,
    };
  }
}

class Links {
  String? self;
  String? next;
  String? previous;
  String? first;
  String? last;

  Links({
    this.self,
    this.next,
    this.previous,
    this.first,
    this.last,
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

  Map<String, dynamic> toJson() {
    return {
      'self': self,
      'next': next,
      'previous': previous,
      'first': first,
      'last': last,
    };
  }
}

class Meta {
  String? apiVersion;
  String? requestId;
  String? processingTime;

  Meta({
    this.apiVersion,
    this.requestId,
    this.processingTime,
  });

  factory Meta.fromJson(Map<String, dynamic> json) {
    return Meta(
      apiVersion: json['apiVersion'],
      requestId: json['requestId'],
      processingTime: json['processingTime'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'apiVersion': apiVersion,
      'requestId': requestId,
      'processingTime': processingTime,
    };
  }
}