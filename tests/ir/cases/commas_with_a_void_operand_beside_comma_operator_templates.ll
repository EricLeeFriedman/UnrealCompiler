target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

$"?calls@@3HA" = comdat any

@"?calls@@3HA" = linkonce_odr dso_local global i32 0, comdat, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %v28 = alloca [1 x i8], align 1
  %v29 = alloca [1 x i8], align 1
  %v30 = alloca [1 x i8], align 1
  %v31 = alloca [1 x i8], align 1
  call void @llvm.memset.p0.i64(ptr align 1 %v28, i8 0, i64 1, i1 false)
  %t0 = zext i1 true to i8
  store i8 %t0, ptr %v28, align 1
  call void @"?act@@YAXH@Z"(i32 3)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v29, ptr align 1 %v28, i64 1, i1 false)
  %t1 = call zeroext i1 @"?test@@YA_NH@Z"(i32 5)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %v28, i64 1, i1 false)
  %t2 = load i8, ptr %m0, align 1
  %t3 = call i8 @"??Q@YA?AUR@@_NU0@@Z"(i1 zeroext %t1, i8 %t2)
  store i8 %t3, ptr %m1, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v30, ptr align 1 %m1, i64 1, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m2, ptr align 1 %v28, i64 1, i1 false)
  %t4 = load i8, ptr %m2, align 1
  %t5 = call i8 @"??$?QH@@YA?AUR@@HU0@@Z"(i32 7, i8 %t4)
  store i8 %t5, ptr %m3, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v31, ptr align 1 %m3, i64 1, i1 false)
  %t6 = load i32, ptr @"?calls@@3HA", align 4
  %t7 = load i8, ptr %v29, align 1
  %t8 = trunc i8 %t7 to i1
  br i1 %t8, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t9 = phi i32 [ 100, %L1 ], [ 0, %L2 ]
  %t10 = add nsw i32 %t6, %t9
  %t11 = load i8, ptr %v30, align 1
  %t12 = trunc i8 %t11 to i1
  br i1 %t12, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t13 = phi i32 [ 1000, %L4 ], [ 0, %L5 ]
  %t14 = add nsw i32 %t10, %t13
  %t15 = load i8, ptr %v31, align 1
  %t16 = trunc i8 %t15 to i1
  br i1 %t16, label %L7, label %L8
L7:
  br label %L9
L8:
  br label %L9
L9:
  %t17 = phi i32 [ 10000, %L7 ], [ 0, %L8 ]
  %t18 = add nsw i32 %t14, %t17
  ret i32 %t18
}

define linkonce_odr dso_local void @"?act@@YAXH@Z"(i32 %a0) comdat {
L0:
  %v23 = alloca i32, align 4
  store i32 %a0, ptr %v23, align 4
  %t0 = load i32, ptr %v23, align 4
  %t1 = load i32, ptr @"?calls@@3HA", align 4
  %t2 = add nsw i32 %t1, %t0
  store i32 %t2, ptr @"?calls@@3HA", align 4
  ret void
}

$"?act@@YAXH@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"?test@@YA_NH@Z"(i32 %a0) comdat {
L0:
  %v25 = alloca i32, align 4
  store i32 %a0, ptr %v25, align 4
  %t0 = load i32, ptr %v25, align 4
  %t1 = load i32, ptr @"?calls@@3HA", align 4
  %t2 = add nsw i32 %t1, %t0
  store i32 %t2, ptr @"?calls@@3HA", align 4
  ret i1 false
}

$"?test@@YA_NH@Z" = comdat any

define linkonce_odr dso_local i8 @"??Q@YA?AUR@@_NU0@@Z"(i1 zeroext %a0, i8 %a1) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %v18 = alloca i8, align 1
  %v19 = alloca [1 x i8], align 1
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v18, align 1
  store i8 %a1, ptr %v19, align 1
  call void @llvm.memset.p0.i64(ptr align 1 %m0, i8 0, i64 1, i1 false)
  %t1 = load i8, ptr %v18, align 1
  %t2 = trunc i8 %t1 to i1
  %t3 = zext i1 %t2 to i8
  store i8 %t3, ptr %m0, align 1
  %t4 = load i8, ptr %m0, align 1
  ret i8 %t4
}

$"??Q@YA?AUR@@_NU0@@Z" = comdat any

define linkonce_odr dso_local i8 @"??$?QH@@YA?AUR@@HU0@@Z"(i32 %a0, i8 %a1) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %v14 = alloca i32, align 4
  %v15 = alloca [1 x i8], align 1
  store i32 %a0, ptr %v14, align 4
  store i8 %a1, ptr %v15, align 1
  call void @llvm.memset.p0.i64(ptr align 1 %m0, i8 0, i64 1, i1 false)
  %t0 = zext i1 true to i8
  store i8 %t0, ptr %m0, align 1
  %t1 = load i8, ptr %m0, align 1
  ret i8 %t1
}

$"??$?QH@@YA?AUR@@HU0@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

