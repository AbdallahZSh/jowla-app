//هذا الملف نحدد فيه "ماذا يريد المستخدم أن يفعل؟" (في حالتنا: يريد جلب الفئات).
import 'package:equatable/equatable.dart';

sealed class CategoryEvent extends Equatable {
  @override
  List<Object> get props => [];
}

// الحدث المسؤول عن طلب الفئات من الإنترنت [cite: 37]
class FetchCategories extends CategoryEvent {}