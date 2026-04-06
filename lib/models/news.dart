class News {
  final String id;
  final String title;
  final String source;
  final String? imageUrl;
  final String? imageUrl2;
  final String? imageUrl3;
  final int commentCount;
  final DateTime publishTime;
  final String channel;
  final String? content;
  final List<Comment>? comments;

  News({
    required this.id,
    required this.title,
    required this.source,
    this.imageUrl,
    this.imageUrl2,
    this.imageUrl3,
    required this.commentCount,
    required this.publishTime,
    required this.channel,
    this.content,
    this.comments,
  });

  int get imageCount {
    int count = 0;
    if (imageUrl != null && imageUrl!.isNotEmpty) count++;
    if (imageUrl2 != null && imageUrl2!.isNotEmpty) count++;
    if (imageUrl3 != null && imageUrl3!.isNotEmpty) count++;
    return count;
  }
}

class Comment {
  final String id;
  final String userName;
  final String content;
  final DateTime publishTime;
  final int likeCount;

  Comment({
    required this.id,
    required this.userName,
    required this.content,
    required this.publishTime,
    required this.likeCount,
  });
}
