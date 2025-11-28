import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'app.dart';
import 'core/constants/hive_box_names.dart';
import 'core/di/injection.dart';
import 'data/local/models/movie_entity.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Hive.initFlutter();
  Hive.registerAdapter(MovieEntityAdapter());
  await Hive.openBox<MovieEntity>(HiveBoxNames.bookmarks);
  await Hive.openBox<MovieEntity>(HiveBoxNames.movies);
  await Hive.openBox(HiveBoxNames.cache);

  await setupDependencies();
  verifyDependencies();

  runApp(const MoviesApp());
}
