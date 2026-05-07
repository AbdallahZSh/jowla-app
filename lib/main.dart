import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
// تأكد أن "jowla_shop" هو اسم مشروعك في pubspec.yaml
import 'package:jowla_shop/features/category/bloc/category_bloc.dart';
import 'package:jowla_shop/features/category/bloc/category_event.dart';
import 'package:jowla_shop/features/category/data/category_repository.dart';
import 'package:jowla_shop/features/category/screens/category_screen.dart';

import 'core/di/injection.dart';
import 'features/cart/bloc/cart_bloc.dart';
void main() {

  WidgetsFlutterBinding.ensureInitialized();

   Firebase.initializeApp(); // 🔴 لازم أول شيء

  final getIt = GetIt.instance;

  setupDependencies();

  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => CartBloc()), // السلة متاحة دائماً
      ],
      child: const JowlaApp(),
    ),
  );
}

class JowlaApp extends StatelessWidget {
  const JowlaApp({super.key});

  @override
  Widget build(BuildContext context) {
    // MultiBlocProvider يسمح لنا بتوفير أكثر من Bloc في نفس الوقت
    return MultiBlocProvider(
      providers: [
        // 1. توفير الـ CartBloc في الجذر (Root) ليكون متاحاً في كل مكان
        BlocProvider<CartBloc>(
          create: (context) => CartBloc(),
        ),
        // 2. توفير الـ CategoryBloc للشاشة الرئيسية
        BlocProvider<CategoryBloc>(
          create: (context) => CategoryBloc(CategoryRepository())..add(FetchCategories()),
        ),
      ],
      child: MaterialApp(
        title: 'Jowla Shop',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          primarySwatch: Colors.blue,
          useMaterial3: true,
        ),
        home: const CategoryScreen(),
      ),
    );
  }
}