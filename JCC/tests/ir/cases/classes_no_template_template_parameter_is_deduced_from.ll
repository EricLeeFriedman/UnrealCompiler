target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?f@@YAHZZ"(...) {
L0:
  ret i32 1
}

define dso_local i32 @"?g@@YAHZZ"(...) {
L0:
  ret i32 4
}

define dso_local i32 @"?n@@YAHZZ"(...) {
L0:
  ret i32 99
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [1 x i8], align 1
  %m5 = alloca [1 x i8], align 1
  %v51 = alloca [1 x i8], align 1
  %v52 = alloca [1 x i8], align 1
  %v53 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %v51, i64 1, i1 false)
  %t0 = load i8, ptr %m0, align 1
  %t1 = call i32 (...) @"?f@@YAHZZ"(i8 %t0)
  %t2 = load i8, ptr %m1, align 1
  %t3 = call i32 @"??$f@UFoo@@H@@YAHU?$Foo@H@@@Z"(i8 %t2)
  %t4 = mul nsw i32 %t3, 10
  %t5 = add nsw i32 %t1, %t4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m2, ptr align 1 %v53, i64 1, i1 false)
  %t6 = load i8, ptr %m2, align 1
  %t7 = call i32 (...) @"?f@@YAHZZ"(i8 %t6)
  %t8 = mul nsw i32 %t7, 100
  %t9 = add nsw i32 %t5, %t8
  %t10 = call i32 (...) @"?g@@YAHZZ"(ptr %v51)
  %t11 = mul nsw i32 %t10, 1000
  %t12 = add nsw i32 %t9, %t11
  %t13 = call i32 @"??$g@UFoo@@H@@YAHPEBU?$Foo@H@@@Z"(ptr %v52)
  %t14 = mul nsw i32 %t13, 10000
  %t15 = add nsw i32 %t12, %t14
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m4, ptr align 1 %m3, i64 1, i1 false)
  %t16 = load i8, ptr %m4, align 1
  %t17 = call i32 (...) @"?n@@YAHZZ"(i8 %t16)
  %t18 = load i8, ptr %m5, align 1
  %t19 = call i32 @"??$n@UY@@$02@@YAHU?$Y@$02@@@Z"(i8 %t18)
  %t20 = mul nsw i32 %t19, 100
  %t21 = add nsw i32 %t17, %t20
  %t22 = mul nsw i32 %t21, 100000
  %t23 = add nsw i32 %t15, %t22
  ret i32 %t23
}

define linkonce_odr dso_local i32 @"??$f@UFoo@@H@@YAHU?$Foo@H@@@Z"(i8 %a0) comdat {
L0:
  %v15 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v15, align 1
  ret i32 2
}

$"??$f@UFoo@@H@@YAHU?$Foo@H@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$g@UFoo@@H@@YAHPEBU?$Foo@H@@@Z"(ptr %a0) comdat {
L0:
  %v21 = alloca ptr, align 8
  store ptr %a0, ptr %v21, align 8
  ret i32 3
}

$"??$g@UFoo@@H@@YAHPEBU?$Foo@H@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$n@UY@@$02@@YAHU?$Y@$02@@@Z"(i8 %a0) comdat {
L0:
  %v38 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v38, align 1
  ret i32 3
}

$"??$n@UY@@$02@@YAHU?$Y@$02@@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

