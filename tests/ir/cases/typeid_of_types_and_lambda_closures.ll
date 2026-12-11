target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?check@@YAHXZ"()
  ret i32 %t0
}

define internal void @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %v22 = alloca i32, align 4
  store i32 %a0, ptr %v22, align 4
  ret void
}

define linkonce_odr dso_local i32 @"?check@@YAHXZ"() comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %v21 = alloca [1 x i8], align 1
  %v23 = alloca ptr, align 8
  %v24 = alloca ptr, align 8
  %v25 = alloca ptr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v21, ptr align 1 %m0, i64 1, i1 false)
  store ptr @"??_R0?AUA@@@8", ptr %v23, align 8
  store ptr @"??_R0?AUA@@@8", ptr %v24, align 8
  %t0 = call ptr @"??$info@V<lambda_1>@?0??check@@YAHXZ@@@YAAEBVtype_info@@XZ"()
  store ptr %t0, ptr %v25, align 8
  %t1 = load ptr, ptr %v23, align 8
  %t2 = load ptr, ptr %v24, align 8
  %t3 = icmp eq ptr %t1, %t2
  br i1 %t3, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t4 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  %t5 = load ptr, ptr %v23, align 8
  %t6 = load ptr, ptr %v25, align 8
  %t7 = icmp ne ptr %t5, %t6
  br i1 %t7, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t8 = phi i32 [ 10, %L4 ], [ 0, %L5 ]
  %t9 = add nsw i32 %t4, %t8
  %t10 = call ptr @"??$info@H@@YAAEBVtype_info@@XZ"()
  %t11 = icmp eq ptr @"??_R0H@8", %t10
  br i1 %t11, label %L7, label %L8
L7:
  br label %L9
L8:
  br label %L9
L9:
  %t12 = phi i32 [ 100, %L7 ], [ 0, %L8 ]
  %t13 = add nsw i32 %t9, %t12
  ret i32 %t13
}

$"?check@@YAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??$info@V<lambda_1>@?0??check@@YAHXZ@@@YAAEBVtype_info@@XZ"() comdat {
L0:
  ret ptr @"??_R0?AV<lambda_1>@?0??check@@YAHXZ@@8"
}

$"??$info@V<lambda_1>@?0??check@@YAHXZ@@@YAAEBVtype_info@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$info@H@@YAAEBVtype_info@@XZ"() comdat {
L0:
  ret ptr @"??_R0H@8"
}

$"??$info@H@@YAAEBVtype_info@@XZ" = comdat any

@"??_7type_info@@6B@" = external constant ptr

$"??_R0?AUA@@@8" = comdat any

@"??_R0?AUA@@@8" = linkonce_odr global { ptr, ptr, [8 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [8 x i8] c".?AUA@@\00" }, comdat

$"??_R0H@8" = comdat any

@"??_R0H@8" = linkonce_odr global { ptr, ptr, [3 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [3 x i8] c".H\00" }, comdat

$"??_R0?AV<lambda_1>@?0??check@@YAHXZ@@8" = comdat any

@"??_R0?AV<lambda_1>@?0??check@@YAHXZ@@8" = linkonce_odr global { ptr, ptr, [33 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [33 x i8] c".?AV<lambda_1>@?0??check@@YAHXZ@\00" }, comdat

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

