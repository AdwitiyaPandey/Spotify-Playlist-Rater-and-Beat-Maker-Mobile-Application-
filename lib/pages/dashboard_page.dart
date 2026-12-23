import 'package:flutter/material.dart';
import '../widgets/bottom_navigation_widget.dart';

class DashboardPage extends StatelessWidget {
	const DashboardPage({super.key});

	@override
	Widget build(BuildContext context) {
		return Scaffold(
			backgroundColor: Colors.black,
			body: SizedBox.expand(),
      bottomNavigationBar: BottomNavigationWidget(),
		);
	}
}
