target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?c_1@@YAHXZ"() {
L0:
  %t0 = call i32 (...) @"??$ask1@U?$Box@H@@H@@YAHZZ"(i32 0)
  ret i32 %t0
}

define dso_local i32 @"?c_2@@YAHXZ"() {
L0:
  %t0 = call i32 (...) @"??$ask2@U?$Box@H@@H@@YAHZZ"(i32 0)
  ret i32 %t0
}

define dso_local i32 @"?c_5@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  %t0 = load i32, ptr %m0, align 4
  %t1 = call i32 @"??$a5@U?$Box@H@@H@@YAHU?$Box@H@@H@Z"(i32 %t0, i32 1)
  ret i32 %t1
}

define dso_local i32 @"?c_6@@YAHXZ"() {
L0:
  %t0 = call i32 (...) @"??$ask6@U?$Box@H@@H@@YAHZZ"(i32 0)
  ret i32 %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v179 = alloca i32, align 4
  store i32 0, ptr %v179, align 4
  %t0 = load i32, ptr %v179, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?c_1@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v179, align 4
  %t4 = load i32, ptr %v179, align 4
  %t5 = mul i32 %t4, 31
  %t6 = call i32 @"?c_2@@YAHXZ"()
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v179, align 4
  %t8 = load i32, ptr %v179, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"?c_5@@YAHXZ"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v179, align 4
  %t12 = load i32, ptr %v179, align 4
  %t13 = mul i32 %t12, 31
  %t14 = call i32 @"?c_6@@YAHXZ"()
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v179, align 4
  %t16 = load i32, ptr %v179, align 4
  %t17 = and i32 %t16, 2147483647
  ret i32 %t17
}

define linkonce_odr dso_local i32 @"??$ask1@U?$Box@H@@H@@YAHZZ"(...) comdat {
L0:
  %t0 = sub nsw i32 0, 1
  ret i32 %t0
}

$"??$ask1@U?$Box@H@@H@@YAHZZ" = comdat any

define linkonce_odr dso_local i32 @"??$ask2@U?$Box@H@@H@@YAHZZ"(...) comdat {
L0:
  %t0 = sub nsw i32 0, 1
  ret i32 %t0
}

$"??$ask2@U?$Box@H@@H@@YAHZZ" = comdat any

define linkonce_odr dso_local i32 @"??$a5@U?$Box@H@@H@@YAHU?$Box@H@@H@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v147 = alloca [4 x i8], align 4
  %v148 = alloca i32, align 4
  store i32 %a0, ptr %v147, align 4
  store i32 %a1, ptr %v148, align 4
  %t0 = sub nsw i32 0, 1
  ret i32 %t0
}

$"??$a5@U?$Box@H@@H@@YAHU?$Box@H@@H@Z" = comdat any

define linkonce_odr dso_local i32 @"??$ask6@U?$Box@H@@H@@YAHZZ"(...) comdat {
L0:
  %t0 = sub nsw i32 0, 1
  ret i32 %t0
}

$"??$ask6@U?$Box@H@@H@@YAHZZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

