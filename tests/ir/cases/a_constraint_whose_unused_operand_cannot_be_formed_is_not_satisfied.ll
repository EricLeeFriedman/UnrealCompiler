target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?f@@YAHZZ"(...) {
L0:
  ret i32 2
}

define dso_local i32 @"?g@@YAHZZ"(...) {
L0:
  ret i32 2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %v47 = alloca [1 x i8], align 1
  %v48 = alloca [1 x i8], align 1
  %t0 = mul nsw i32 1111, 10
  br i1 true, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t1 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  %t2 = add nsw i32 %t0, %t1
  br i1 true, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t3 = phi i32 [ 2, %L4 ], [ 0, %L5 ]
  %t4 = add nsw i32 %t2, %t3
  %t5 = mul nsw i32 %t4, 10000
  %t6 = load i8, ptr %m0, align 1
  %t7 = call i32 @"??$f@UY@@@@YAHUY@@@Z"(i8 %t6)
  %t8 = mul nsw i32 %t7, 1000
  %t9 = add nsw i32 %t5, %t8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m1, ptr align 1 %v48, i64 1, i1 false)
  %t10 = load i8, ptr %m1, align 1
  %t11 = call i32 (...) @"?f@@YAHZZ"(i8 %t10)
  %t12 = mul nsw i32 %t11, 100
  %t13 = add nsw i32 %t9, %t12
  %t14 = load i8, ptr %m2, align 1
  %t15 = call i32 @"??$g@UY@@@@YAHUY@@@Z"(i8 %t14)
  %t16 = mul nsw i32 %t15, 10
  %t17 = add nsw i32 %t13, %t16
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m3, ptr align 1 %v48, i64 1, i1 false)
  %t18 = load i8, ptr %m3, align 1
  %t19 = call i32 (...) @"?g@@YAHZZ"(i8 %t18)
  %t20 = add nsw i32 %t17, %t19
  ret i32 %t20
}

define linkonce_odr dso_local i32 @"??$f@UY@@@@YAHUY@@@Z"(i8 %a0) comdat {
L0:
  %v34 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v34, align 1
  ret i32 1
}

$"??$f@UY@@@@YAHUY@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$g@UY@@@@YAHUY@@@Z"(i8 %a0) comdat {
L0:
  %v39 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v39, align 1
  ret i32 1
}

$"??$g@UY@@@@YAHUY@@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

