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

  Future<void> _exportSummary() async {
    const summary =
        'Gunter Playlist Analysis\n'
        'Overall Rating: 7.4 / 10\n'
        'Genre Balance: 74%\n'
        'Energy Consistency: 68%\n'
        'Tempo Flow: 84%\n'
        'Suggestions:\n'
        '- Track 25 feels a bit too long; consider trimming or mixing it later in the mix.\n'
        '- Consider adding 2-4 more tracks for smoother transitions.';

    await Clipboard.setData(const ClipboardData(text: summary));
    if (!mounted) return;
    ScaffoldMessenger.of(context)
        .showSnackBar(const SnackBar(content: Text('Playlist summary copied')));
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
            const SizedBox(height: 16),
            _heuristicCard(),
            const SizedBox(height: 16),
            _suggestionsCard(),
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

  Widget _box({
    required Widget child,
    EdgeInsetsGeometry padding = const EdgeInsets.all(16),
  }) {
    return Container(
      width: double.infinity,
      padding: padding,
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
      child: Column(
        children: [
          const Text('Overall Rating', style: TextStyle(color: _muted)),
          const SizedBox(height: 8),
          const Text(
            '7.4',
            style: TextStyle(
              color: _green,
              fontSize: 32,
              fontWeight: FontWeight.bold,
            ),
          ),
          const Text('/ 10', style: TextStyle(color: _muted, fontSize: 12)),
          const SizedBox(height: 8),
          const Text(
            'Decent flow with slow transitions',
            style: TextStyle(color: _muted),
          ),
        ],
      ),
    );
  }

  Widget _heuristicCard() {
    return _box(
      padding: const EdgeInsets.fromLTRB(12, 12, 12, 16),
      child: Column(
        children: [
          const Row(
            children: [
              Expanded(
                child: Text(
                  'Heuristic Metrics',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              Text(
                'Audio Analysis',
                style: TextStyle(color: _muted, fontSize: 11),
              ),
            ],
          ),
          const SizedBox(height: 12),
          _metricRow(label: 'Genre Balance', detail: 'Moderate mix', value: 74),
          const SizedBox(height: 10),
          _metricRow(label: 'Energy Consistency', value: 68),
          const SizedBox(height: 10),
          _metricRow(label: 'Tempo Flow', value: 84),
        ],
      ),
    );
  }

  Widget _metricRow({
    required String label,
    String? detail,
    required int value,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: RichText(
                text: TextSpan(
                  children: [
                    TextSpan(
                      text: label,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 11,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    if (detail != null)
                      TextSpan(
                        text: '  $detail',
                        style: const TextStyle(color: _muted, fontSize: 9),
                      ),
                  ],
                ),
              ),
            ),
            Text(
              '$value%',
              style: const TextStyle(
                color: _green,
                fontSize: 11,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        ClipRRect(
          borderRadius: BorderRadius.circular(999),
          child: SizedBox(
            height: 7,
            child: Stack(
              children: [
                Container(color: const Color(0xFF4A4A4A)),
                Align(
                  alignment: Alignment.centerLeft,
                  child: FractionallySizedBox(
                    widthFactor: value / 100,
                    child: Container(color: _green),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _suggestionsCard() {
    return _box(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.lightbulb_outline, color: _green, size: 16),
              SizedBox(width: 8),
              Text(
                'Suggestions to Improve',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          _suggestion(
            'Track 25 feels a bit too long; consider trimming or mixing it later in the mix.',
          ),
          const SizedBox(height: 8),
          _suggestion(
            'Consider adding 2-4 more tracks for smoother transitions.',
          ),
          const SizedBox(height: 14),
          SizedBox(
            width: double.infinity,
            child: TextButton.icon(
              onPressed: _exportSummary,
              icon: const Icon(Icons.download_outlined, size: 15),
              label: const Text('Export Summary'),
              style: TextButton.styleFrom(
                foregroundColor: _muted,
                padding: const EdgeInsets.symmetric(vertical: 10),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _suggestion(String text) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.black,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.circle, color: _green, size: 5),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(color: _muted, fontSize: 10, height: 1.4),
            ),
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
