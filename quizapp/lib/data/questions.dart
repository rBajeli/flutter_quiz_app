import 'package:quizapp/models/questionmodel.dart';

// Each question has its text, four options, and the correct answer.
// The correct answer must exactly match one of the options.
const questions = [
  QuestionModel(
    'What are the main building blocks of Flutter UIs?',
    ['Widgets', 'Components', 'Blocks', 'Functions'],
    'Widgets',
  ),
  QuestionModel(
    'Which programming language is used to write Flutter apps?',
    ['Dart', 'Kotlin', 'Swift', 'JavaScript'],
    'Dart',
  ),
  QuestionModel(
    'Which method should you call to update the UI when data changes in a StatefulWidget?',
    ['setState()', 'initState()', 'updateUI()', 'dispose()'],
    'setState()',
  ),
  QuestionModel(
    'Which widget arranges its children vertically?',
    ['Column', 'Row', 'Center', 'SizedBox'],
    'Column',
  ),
  QuestionModel(
    'Which file lists the packages a Flutter project depends on?',
    ['pubspec.yaml', 'main.dart', 'package.json', 'analysis_options.yaml'],
    'pubspec.yaml',
  ),

  // Medium
  QuestionModel(
    'Which State method is called exactly once, when the State object is first created?',
    ['initState()', 'build()', 'didUpdateWidget()', 'setState()'],
    'initState()',
  ),
  QuestionModel(
    'Which widget makes a child fill the remaining space in a Row or Column?',
    ['Expanded', 'Padding', 'Align', 'Stack'],
    'Expanded',
  ),
  QuestionModel(
    'Which widget rebuilds its UI based on the result of a single Future?',
    ['FutureBuilder', 'StreamBuilder', 'LayoutBuilder', 'Builder'],
    'FutureBuilder',
  ),

  // Hard
  QuestionModel(
    'Which tree does Flutter use to handle layout and painting?',
    ['Render tree', 'Widget tree', 'Element tree', 'Semantics tree'],
    'Render tree',
  ),
  QuestionModel(
    'Which key gives you access to the State of a widget from elsewhere in the app?',
    ['GlobalKey', 'ValueKey', 'ObjectKey', 'UniqueKey'],
    'GlobalKey',
  ),
  QuestionModel(
    'Which widget lets its child repaint separately from the rest of the UI?',
    ['RepaintBoundary', 'ClipRect', 'Opacity', 'CustomPaint'],
    'RepaintBoundary',
  ),
];
