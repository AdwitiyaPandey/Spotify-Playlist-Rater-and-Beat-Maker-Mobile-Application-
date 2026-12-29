import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

const _green = Color(0xFF1ED760);
const _card = Color(0xFF1C1C1C);
const _muted = Color(0xFF9E9E9E);

class AnalyticsPage extends StatefulWidget {
  const AnalyticsPage({super.key});

  @override
  State<AnalyticsPage> createState() => _AnalyticsPageState();
}

class _AnalyticsPageState extends State<AnalyticsPage> {
  final _urlController = TextEditingController();

  @override
  void dispose() {
    _urlController.dispose();
    super.dispose();
  }

  Future<void> _paste() async {
    final data = await Clipboard.getData(Clipboard.kTextPlain);
    if (!mounted || data?.text == null) return;
    _urlController.text = data!.text!;
  }

  void _analyze() {
    // TODO: fetch the playlist and update the values below
    FocusScope.of(context).unfocus();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const Row(
              children: [
                Icon(Icons.analytics_outlined, color: _green),
                SizedBox(width: 12),
                Text(
                  'Playlist Analysis',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            _inputCard(),
            const SizedBox(height: 16),
            _playlistCard(),
            const SizedBox(height: 16),
            _ratingCard(),
          ],
        ),
      ),
    );
  }

  ButtonStyle _buttonStyle(Color background, Color foreground) {
    return FilledButton.styleFrom(
      backgroundColor: background,
      foregroundColor: foreground,
      padding: const EdgeInsets.symmetric(vertical: 16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    );
  }

  Widget _box({required Widget child}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: _card,
        borderRadius: BorderRadius.circular(12),
      ),
      child: child,
    );
  }

  Widget _playlistCard() {
    return _box(
      child: const Row(
        children: [
          Icon(Icons.album, color: _green, size: 40),
          SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Gunter',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  '42 tracks • 2 hr 18 min',
                  style: TextStyle(color: _muted),
                ),
                Text('Created by: Adwi', style: TextStyle(color: _muted)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _ratingCard() {
    return _box(
      child: const Column(
        children: [
          Text('Overall Rating', style: TextStyle(color: _muted)),
          SizedBox(height: 8),
          Text(
            '7.4',
            style: TextStyle(
              color: _green,
              fontSize: 32,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text('/ 10', style: TextStyle(color: _muted, fontSize: 12)),
          SizedBox(height: 8),
          Text(
            'Decent flow with slow transitions',
            style: TextStyle(color: _muted),
          ),
        ],
      ),
    );
  }

  Widget _inputCard() {
    return _box(
      child: Column(
        children: [
          TextField(
            controller: _urlController,
            style: const TextStyle(color: Colors.white, fontSize: 13),
            decoration: InputDecoration(
              hintText: 'Paste a Spotify playlist link',
              hintStyle: const TextStyle(color: _muted),
              filled: true,
              fillColor: Colors.black,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(24),
                borderSide: BorderSide.none,
              ),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: FilledButton.icon(
                  onPressed: _analyze,
                  icon: const Icon(Icons.search),
                  label: const Text('Analyze'),
                  style: _buttonStyle(_green, Colors.black),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: FilledButton.icon(
                  onPressed: _paste,
                  icon: const Icon(Icons.content_paste),
                  label: const Text('Paste'),
                  style: _buttonStyle(const Color(0xFF333333), Colors.white),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
