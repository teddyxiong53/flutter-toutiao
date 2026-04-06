import 'package:flutter/material.dart';
import '../models/news.dart';

class Channel {
  final String id;
  final String name;
  bool isSelected;

  Channel({required this.id, required this.name, this.isSelected = false});
}

class ChannelProvider extends ChangeNotifier {
  final List<Channel> _channels = [
    Channel(id: '推荐', name: '推荐', isSelected: true),
    Channel(id: '热点', name: '热点'),
    Channel(id: '视频', name: '视频'),
    Channel(id: '图片', name: '图片'),
    Channel(id: '问答', name: '问答'),
    Channel(id: '科技', name: '科技'),
    Channel(id: '体育', name: '体育'),
    Channel(id: '娱乐', name: '娱乐'),
    Channel(id: '财经', name: '财经'),
    Channel(id: '游戏', name: '游戏'),
    Channel(id: '健康', name: '健康'),
    Channel(id: '教育', name: '教育'),
  ];

  List<Channel> get channels => _channels;
  Channel? get selectedChannel => _channels.firstWhere((c) => c.isSelected);

  void selectChannel(String channelId) {
    for (var channel in _channels) {
      channel.isSelected = channel.id == channelId;
    }
    notifyListeners();
  }

  void reorderChannels(int oldIndex, int newIndex) {
    if (oldIndex < newIndex) {
      newIndex -= 1;
    }
    final channel = _channels.removeAt(oldIndex);
    _channels.insert(newIndex, channel);
    notifyListeners();
  }

  void removeChannel(int index) {
    if (index > 0) {
      _channels.removeAt(index);
      notifyListeners();
    }
  }

  void addChannel(Channel channel) {
    _channels.add(channel);
    notifyListeners();
  }
}
