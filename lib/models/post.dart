class Post {
  const Post({
    this.id,
    required this.title,
    required this.body,
    required this.author,
    required this.createdAt,
  });

  final int? id;
  final String title;
  final String body;
  final String author;
  final String createdAt;

  factory Post.fromMap(Map<String, dynamic> map) {
    return Post(
      id: map['id'] as int?,
      title: map['title'] as String? ?? '',
      body: map['body'] as String? ?? '',
      author: map['author'] as String? ?? '',
      createdAt: map['created_at'] as String? ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'body': body,
      'author': author,
      'created_at': createdAt,
    };
  }
}
