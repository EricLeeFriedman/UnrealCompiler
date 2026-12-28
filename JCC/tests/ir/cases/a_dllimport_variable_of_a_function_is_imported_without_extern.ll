target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?Limit@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?GStep@@3HA", align 4
  %t1 = add nsw i32 %t0, 2
  store i32 %t1, ptr @"?GStep@@3HA", align 4
  %t2 = load i32, ptr @"?GLimit@@3HA", align 4
  %t3 = load i32, ptr @"?GStep@@3HA", align 4
  %t4 = mul nsw i32 %t2, %t3
  ret i32 %t4
}

define internal i32 @"lambda.0"(ptr %closure) {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?GPoint@@3UFPoint@@A", i64 4
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?PointX@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v25 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v25, ptr align 1 %m0, i64 1, i1 false)
  %t0 = load i32, ptr @"?GPoint@@3UFPoint@@A", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = call i32 @"lambda.0"(ptr %v25)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define dso_local i32 @"?Owner@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?GOwner@@3UFOwner@@A", align 4
  ret i32 %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?Limit@@YAHXZ"()
  %t1 = call i32 @"?PointX@@YAHXZ"()
  %t2 = mul nsw i32 %t1, 100
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"?Owner@@YAHXZ"()
  %t5 = mul nsw i32 %t4, 10000
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"??$Of@H@@YAHH@Z"(i32 1)
  %t8 = add nsw i32 %t6, %t7
  ret i32 %t8
}

define linkonce_odr dso_local i32 @"??$Of@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v29 = alloca i32, align 4
  store i32 %a0, ptr %v29, align 4
  %t0 = load i32, ptr @"?GOf@@3HA", align 4
  %t1 = load i32, ptr %v29, align 4
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

$"??$Of@H@@YAHH@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

@"?GLimit@@3HA" = external dllimport global i32, align 4

@"?GStep@@3HA" = external dllimport global i32, align 4

@"?GPoint@@3UFPoint@@A" = external dllimport global [8 x i8], align 4

@"?GOwner@@3UFOwner@@A" = external dllimport global [4 x i8], align 4

@"?GOf@@3HA" = external dllimport global i8, align 1

