import 'package:flutter/material.dart';
import '../models/news.dart';

class NewsProvider extends ChangeNotifier {
  final List<News> _allNews = _generateMockNews();
  List<News> _favorites = [];
  List<News> _history = [];

  List<News> get allNews => _allNews;
  List<News> get favorites => _favorites;
  List<News> get history => _history;

  List<News> getNewsByChannel(String channel) {
    if (channel == '推荐') {
      return _allNews;
    }
    return _allNews.where((n) => n.channel == channel).toList();
  }

  void addToFavorites(News news) {
    if (!_favorites.any((n) => n.id == news.id)) {
      _favorites.add(news);
      notifyListeners();
    }
  }

  void removeFromFavorites(String newsId) {
    _favorites.removeWhere((n) => n.id == newsId);
    notifyListeners();
  }

  bool isFavorite(String newsId) {
    return _favorites.any((n) => n.id == newsId);
  }

  void addToHistory(News news) {
    _history.removeWhere((n) => n.id == news.id);
    _history.insert(0, news);
    if (_history.length > 100) {
      _history.removeLast();
    }
  }

  static List<News> _generateMockNews() {
    final now = DateTime.now();
    return [
      News(
        id: '1',
        title: '重磅！国务院发布最新政策，利好这些行业',
        source: '人民日报',
        imageUrl: 'https://picsum.photos/400/300?random=1',
        commentCount: 1234,
        publishTime: now.subtract(const Duration(hours: 2)),
        channel: '热点',
        content:
            '近日，国务院召开常务会议，部署进一步推动经济高质量发展的政策措施。会议指出，要加大宏观政策调控力度，加强各类政策协调配合，形成共促高质量发展的合力。\n\n会议强调，要围绕市场需求谋划政策，畅通政策传导机制，增强政策协同性，打好政策组合拳。要把发展经济的着力点放在实体经济上，推动产业转型升级。',
        comments: [
          Comment(
            id: 'c1',
            userName: '经济观察员',
            content: '这对实体经济是重大利好！',
            publishTime: now.subtract(const Duration(hours: 1)),
            likeCount: 56,
          ),
          Comment(
            id: 'c2',
            userName: '股市散户',
            content: '期待相关板块的表現',
            publishTime: now.subtract(const Duration(minutes: 30)),
            likeCount: 23,
          ),
        ],
      ),
      News(
        id: '2',
        title: '科技创新再突破！我国成功研发新型人工智能芯片',
        source: '科技日报',
        imageUrl: 'https://picsum.photos/400/300?random=2',
        imageUrl2: 'https://picsum.photos/400/300?random=3',
        imageUrl3: 'https://picsum.photos/400/300?random=4',
        commentCount: 856,
        publishTime: now.subtract(const Duration(hours: 4)),
        channel: '科技',
        content: '我国科研团队近日宣布，成功研发出新一代人工智能芯片，该芯片在性能和能效方面均达到国际领先水平。',
        comments: [
          Comment(
            id: 'c3',
            userName: '科技爱好者',
            content: '为科研人员点赞！',
            publishTime: now.subtract(const Duration(hours: 3)),
            likeCount: 89,
          ),
        ],
      ),
      News(
        id: '3',
        title: 'NBA季后赛：詹姆斯砍下40分，湖人逆转获胜',
        source: '体育快报',
        imageUrl: 'https://picsum.photos/400/300?random=5',
        commentCount: 2341,
        publishTime: now.subtract(const Duration(hours: 6)),
        channel: '体育',
        content: 'NBA季后赛激战正酣，洛杉矶湖人队在客场挑战金州勇士队，詹姆斯表现出色，全场砍下40分，带领球队完成逆转。',
      ),
      News(
        id: '4',
        title: '明星官宣新恋情，粉丝送上祝福',
        source: '娱乐八卦',
        imageUrl: 'https://picsum.photos/400/300?random=6',
        imageUrl2: 'https://picsum.photos/400/300?random=7',
        commentCount: 5678,
        publishTime: now.subtract(const Duration(hours: 8)),
        channel: '娱乐',
        content: '今日，知名演员在社交媒体上官宣新恋情，获得粉丝们的广泛祝福。',
      ),
      News(
        id: '5',
        title: 'A股三大指数集体上涨，券商板块领涨',
        source: '证券时报',
        imageUrl: 'https://picsum.photos/400/300?random=8',
        commentCount: 789,
        publishTime: now.subtract(const Duration(hours: 10)),
        channel: '财经',
        content: '今日A股市场延续上涨态势，三大指数集体收涨，券商板块表现强势。',
      ),
      News(
        id: '6',
        title: '王者荣耀新赛季开启，多项重磅更新来袭',
        source: '游戏天地',
        imageUrl: 'https://picsum.photos/400/300?random=9',
        imageUrl2: 'https://picsum.photos/400/300?random=10',
        commentCount: 3456,
        publishTime: now.subtract(const Duration(hours: 12)),
        channel: '游戏',
        content: '王者荣耀全新赛季正式开启，带来全新的英雄、皮肤和玩法系统。',
      ),
      News(
        id: '7',
        title: '健康专家提醒：春季养生注意这几点',
        source: '健康时报',
        imageUrl: 'https://picsum.photos/400/300?random=11',
        commentCount: 432,
        publishTime: now.subtract(const Duration(hours: 14)),
        channel: '健康',
        content: '春季是养生的好时节，健康专家提醒大家注意饮食调理和适度运动。',
      ),
      News(
        id: '8',
        title: '教育部发布新政策：加强中小学心理健康教育',
        source: '教育频道',
        imageUrl: 'https://picsum.photos/400/300?random=12',
        imageUrl2: 'https://picsum.photos/400/300?random=13',
        imageUrl3: 'https://picsum.photos/400/300?random=14',
        commentCount: 678,
        publishTime: now.subtract(const Duration(hours: 16)),
        channel: '教育',
        content: '教育部近日印发通知，要求加强中小学心理健康教育工作。',
      ),
      News(
        id: '9',
        title: '短视频平台火热，这些内容最受欢迎',
        source: '新媒体观察',
        imageUrl: 'https://picsum.photos/400/300?random=15',
        commentCount: 987,
        publishTime: now.subtract(const Duration(hours: 18)),
        channel: '图片',
        content: '短视频已成为人们日常娱乐的重要方式，哪些内容最受欢迎？',
      ),
      News(
        id: '10',
        title: '问答精选：如何提升工作效率？',
        source: '问答社区',
        imageUrl: 'https://picsum.photos/400/300?random=16',
        commentCount: 234,
        publishTime: now.subtract(const Duration(hours: 20)),
        channel: '问答',
        content: '职场人士如何提升工作效率？来看看大家的建议。',
      ),
      News(
        id: '11',
        title: '欧洲杯预选赛：意大利遭遇冷门，出线形势严峻',
        source: '足球报',
        imageUrl: 'https://picsum.photos/400/300?random=17',
        commentCount: 1567,
        publishTime: now.subtract(const Duration(hours: 22)),
        channel: '体育',
        content: '欧洲杯预选赛继续进行，意大利队意外失利，出线前景不容乐观。',
      ),
      News(
        id: '12',
        title: '电影票房突破50亿，春节档创历史新高',
        source: '影视观察',
        imageUrl: 'https://picsum.photos/400/300?random=18',
        imageUrl2: 'https://picsum.photos/400/300?random=19',
        commentCount: 3456,
        publishTime: now.subtract(const Duration(days: 1)),
        channel: '娱乐',
        content: '2024年春节档电影票房突破50亿元大关，创下历史新高。',
      ),
      News(
        id: '13',
        title: '新能源汽车销量创新高，渗透率超过50%',
        source: '汽车之家',
        imageUrl: 'https://picsum.photos/400/300?random=20',
        commentCount: 1234,
        publishTime: now.subtract(const Duration(days: 1, hours: 2)),
        channel: '科技',
        content: '最新数据显示，新能源汽车销量持续攀升，市场渗透率已超过50%。',
      ),
      News(
        id: '14',
        title: '围棋AI再突破：最新版本让顶尖棋手两子',
        source: '围棋天地',
        imageUrl: 'https://picsum.photos/400/300?random=21',
        commentCount: 876,
        publishTime: now.subtract(const Duration(days: 1, hours: 4)),
        channel: '科技',
        content: '人工智能围棋程序最新版本展现了超强实力，让顶尖职业棋手两子仍能获胜。',
      ),
      News(
        id: '15',
        title: '天气转暖，周末踏青好去处推荐',
        source: '生活频道',
        imageUrl: 'https://picsum.photos/400/300?random=22',
        imageUrl2: 'https://picsum.photos/400/300?random=23',
        commentCount: 543,
        publishTime: now.subtract(const Duration(days: 1, hours: 6)),
        channel: '图片',
        content: '周末天气晴好，推荐几个适合踏青的好去处。',
      ),
    ];
  }
}
