import 'package:material_ui/material_ui.dart';

class LoopxoraMark extends StatelessWidget {
  const LoopxoraMark({super.key});

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Loopxora logo',
      child: Container(
        width: 86,
        height: 86,
        decoration: BoxDecoration(
          color: const Color(0xFF1DB954),
          borderRadius: BorderRadius.circular(18),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [_logoPill(), const SizedBox(width: 10), _logoPill()],
        ),
      ),
    );
  }

  Widget _logoPill() {
    return Container(
      width: 15,
      height: 42,
      decoration: BoxDecoration(
        border: Border.all(color: Colors.white, width: 1.5),
        borderRadius: BorderRadius.circular(6),
      ),
    );
  }
}
