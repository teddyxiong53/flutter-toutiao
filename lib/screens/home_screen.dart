import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/channel_provider.dart';
import '../providers/news_provider.dart';
import '../widgets/news_card.dart';
import '../screens/detail_screen.dart';
import '../screens/channel_edit_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final ScrollController _scrollController = ScrollController();
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    final channelProvider = context.read<ChannelProvider>();
    _tabController = TabController(
      length: channelProvider.channels.length,
      vsync: this,
    );
    _tabController.addListener(() {
      if (!_tabController.indexIsChanging) {
        final channel = channelProvider.channels[_tabController.index];
        channelProvider.selectChannel(channel.id);
      }
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    _scrollController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: Column(
        children: [
          _buildSearchBar(),
          _buildChannelTabs(),
          Expanded(child: _buildNewsList()),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return Container(
      color: const Color(0xFFFF0000),
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
      child: Row(
        children: [
          Expanded(
            child: Container(
              height: 36,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
              ),
              child: TextField(
                controller: _searchController,
                decoration: const InputDecoration(
                  hintText: '搜索资讯',
                  prefixIcon: Icon(Icons.search, color: Colors.grey, size: 20),
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(vertical: 8),
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          const Icon(Icons.message_outlined, color: Colors.white, size: 24),
        ],
      ),
    );
  }

  Widget _buildChannelTabs() {
    return Consumer<ChannelProvider>(
      builder: (context, provider, _) {
        if (_tabController.length != provider.channels.length) {
          _tabController.dispose();
          _tabController = TabController(
            length: provider.channels.length,
            vsync: this,
          );
          _tabController.addListener(() {
            if (!_tabController.indexIsChanging) {
              final channel = provider.channels[_tabController.index];
              provider.selectChannel(channel.id);
            }
          });
        }
        return Container(
          color: Colors.white,
          child: Row(
            children: [
              Expanded(
                child: TabBar(
                  controller: _tabController,
                  isScrollable: true,
                  tabAlignment: TabAlignment.start,
                  labelColor: const Color(0xFFFF0000),
                  unselectedLabelColor: Colors.black87,
                  labelStyle: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                  unselectedLabelStyle: const TextStyle(fontSize: 16),
                  indicatorColor: const Color(0xFFFF0000),
                  indicatorWeight: 2,
                  indicatorSize: TabBarIndicatorSize.label,
                  tabs: provider.channels
                      .map((c) => Tab(text: c.name))
                      .toList(),
                ),
              ),
              GestureDetector(
                onTap: () => _showChannelEdit(context),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 12,
                  ),
                  child: const Icon(Icons.add, color: Colors.black54, size: 20),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  void _showChannelEdit(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const ChannelEditScreen()),
    );
  }

  Widget _buildNewsList() {
    return Consumer2<ChannelProvider, NewsProvider>(
      builder: (context, channelProvider, newsProvider, _) {
        final channel = channelProvider.selectedChannel;
        if (channel == null) {
          return const Center(child: CircularProgressIndicator());
        }
        final news = newsProvider.getNewsByChannel(channel.id);
        if (news.isEmpty) {
          return const Center(child: Text('暂无数据'));
        }
        return ListView.builder(
          controller: _scrollController,
          padding: const EdgeInsets.all(12),
          itemCount: news.length,
          itemBuilder: (context, index) {
            final item = news[index];
            return GestureDetector(
              onTap: () {
                newsProvider.addToHistory(item);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => DetailScreen(news: item)),
                );
              },
              child: NewsCard(news: item),
            );
          },
        );
      },
    );
  }
}
