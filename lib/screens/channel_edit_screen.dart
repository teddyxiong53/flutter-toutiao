import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/channel_provider.dart';

class ChannelEditScreen extends StatefulWidget {
  const ChannelEditScreen({super.key});

  @override
  State<ChannelEditScreen> createState() => _ChannelEditScreenState();
}

class _ChannelEditScreenState extends State<ChannelEditScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('频道管理'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('完成', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
      body: Consumer<ChannelProvider>(
        builder: (context, provider, _) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Padding(
                padding: EdgeInsets.all(16),
                child: Text(
                  '我的频道',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
              Expanded(
                child: ReorderableListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: provider.channels.length,
                  onReorder: (oldIndex, newIndex) {
                    provider.reorderChannels(oldIndex, newIndex);
                  },
                  itemBuilder: (context, index) {
                    final channel = provider.channels[index];
                    return Container(
                      key: ValueKey(channel.id),
                      margin: const EdgeInsets.only(bottom: 12),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 12,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: Colors.grey[300]!),
                      ),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.drag_handle,
                            color: Colors.grey,
                            size: 20,
                          ),
                          const SizedBox(width: 12),
                          Text(
                            channel.name,
                            style: const TextStyle(fontSize: 16),
                          ),
                          if (index != 0)
                            GestureDetector(
                              onTap: () => provider.removeChannel(index),
                              child: const Padding(
                                padding: EdgeInsets.only(left: 8),
                                child: Icon(
                                  Icons.close,
                                  size: 16,
                                  color: Colors.grey,
                                ),
                              ),
                            ),
                        ],
                      ),
                    );
                  },
                ),
              ),
              const Padding(
                padding: EdgeInsets.all(16),
                child: Text(
                  '点击添加频道',
                  style: TextStyle(fontSize: 14, color: Colors.grey),
                ),
              ),
              Wrap(
                spacing: 12,
                runSpacing: 12,
                children: [
                  _buildAddChannel('数码'),
                  _buildAddChannel('美食'),
                  _buildAddChannel('家居'),
                  _buildAddChannel('宠物'),
                  _buildAddChannel('旅行'),
                  _buildAddChannel('时尚'),
                  _buildAddChannel('星座'),
                  _buildAddChannel('小说'),
                ],
              ),
              const SizedBox(height: 32),
            ],
          );
        },
      ),
    );
  }

  Widget _buildAddChannel(String name) {
    return GestureDetector(
      onTap: () {
        context.read<ChannelProvider>().addChannel(
          Channel(id: name, name: name),
        );
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.grey[300]!),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.add, size: 16, color: Colors.grey),
            const SizedBox(width: 4),
            Text(name, style: const TextStyle(fontSize: 14)),
          ],
        ),
      ),
    );
  }
}
