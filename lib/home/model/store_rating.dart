class StoreRating {
  String? storeId;
  String? userId;
  String? rating;
  String? comment;
  String? email;
  String? name;
  String? id;
  String? createdAt;
  int? v;

  StoreRating({
    this.storeId,
    this.userId,
    this.rating,
    this.comment,
    this.email,
    this.name,
    this.id,
    this.createdAt,
    this.v,
  });

  StoreRating copyWith({
    String? storeId,
    String? userId,
    String? rating,
    String? comment,
    String? email,
    String? name,
    String? id,
    String? createdAt,
    int? v,
  }) {
    return StoreRating(
      storeId: storeId ?? this.storeId,
      userId: userId ?? this.userId,
      rating: rating ?? this.rating,
      comment: comment ?? this.comment,
      email: email ?? this.email,
      name: name ?? this.name,
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      v: v ?? this.v,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'storeId': storeId,
      'userId': userId,
      'rating': rating,
      'comment': comment,
      'email': email,
      'name': name,
      '_id': id,
      'createdAt': createdAt,
      '__v': v,
    };
  }

  factory StoreRating.fromJson(Map<String, dynamic> json) {
    return StoreRating(
      storeId: json['storeId'] as String?,
      userId: json['userId'] as String?,
      rating: json['rating'] as String?,
      comment: json['comment'] as String?,
      email: json['email'] as String?,
      name: json['name'] as String?,
      id: json['_id'] as String?,
      createdAt: json['createdAt'] as String?,
      v: json['__v'] as int?,
    );
  }

  @override
  String toString() =>
      "StoreRating(storeId: $storeId,userId: $userId,rating: $rating,comment: $comment,email: $email,name: $name,id: $id,createdAt: $createdAt,v: $v)";

  @override
  int get hashCode => Object.hash(
      storeId, userId, rating, comment, email, name, id, createdAt, v);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is StoreRating &&
          runtimeType == other.runtimeType &&
          storeId == other.storeId &&
          userId == other.userId &&
          rating == other.rating &&
          comment == other.comment &&
          email == other.email &&
          name == other.name &&
          id == other.id &&
          createdAt == other.createdAt &&
          v == other.v;
}
