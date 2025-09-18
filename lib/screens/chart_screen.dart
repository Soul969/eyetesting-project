
import 'package:flutter/material.dart';
import 'dart:math';

class ChartScreen extends StatefulWidget {
	final bool singleLetterMode;
	ChartScreen({this.singleLetterMode = false});

	@override
	State<ChartScreen> createState() => _ChartScreenState();
}

class _ChartScreenState extends State<ChartScreen> {
	static const List<String> snellenLetters = ['C', 'D', 'E', 'F', 'L', 'N', 'O', 'P', 'T', 'Z'];
	static const List<int> lettersPerRow = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10];
	static const int numRows = 10;

	// Example font sizes for demonstration; should be calibrated
	List<double> fontSizes = [
		64, 56, 48, 40, 32, 28, 24, 20, 16, 12
	];

	late List<List<String>> chartRows;

	@override
	void initState() {
		super.initState();
		chartRows = _generateChartRows();
	}

	List<List<String>> _generateChartRows() {
		final rand = Random();
		return List.generate(numRows, (row) {
			return List.generate(lettersPerRow[row], (col) {
				return snellenLetters[rand.nextInt(snellenLetters.length)];
			});
		});
	}

	@override
	Widget build(BuildContext context) {
		return Scaffold(
			appBar: AppBar(title: Text(widget.singleLetterMode ? 'Single Letter Mode' : 'Snellen Chart')),
			body: Center(
				child: widget.singleLetterMode
						? _buildSingleLetterMode()
						: _buildFullChartMode(),
			),
			floatingActionButton: FloatingActionButton(
				onPressed: () {
					// TODO: Start test and navigate to results
				},
				child: Icon(Icons.play_arrow),
			),
		);
	}

	Widget _buildFullChartMode() {
		return Column(
			mainAxisAlignment: MainAxisAlignment.center,
			children: List.generate(numRows, (row) {
				return Padding(
					padding: const EdgeInsets.symmetric(vertical: 4.0),
					child: Row(
						mainAxisAlignment: MainAxisAlignment.center,
						children: chartRows[row].map((letter) {
							return Padding(
								padding: const EdgeInsets.symmetric(horizontal: 2.0),
								child: Text(
									letter,
									style: TextStyle(
										fontSize: fontSizes[row].toDouble(),
										fontWeight: FontWeight.bold,
									),
								),
							);
						}).toList(),
					),
				);
			}),
		);
	}

	Widget _buildSingleLetterMode() {
		// For demonstration, show a random letter at a random size
		final rand = Random();
		final row = rand.nextInt(numRows);
		final letter = snellenLetters[rand.nextInt(snellenLetters.length)];
		return Text(
			letter,
			style: TextStyle(
				fontSize: fontSizes[row].toDouble(),
				fontWeight: FontWeight.bold,
			),
		);
	}
}
