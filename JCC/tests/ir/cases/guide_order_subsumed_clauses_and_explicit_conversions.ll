target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v58 = alloca [8 x i8], align 8
  %v59 = alloca [1 x i8], align 1
  %v60 = alloca i8, align 1
  %v63 = alloca [8 x i8], align 8
  %t0 = call ptr @"??$?0$04@?$Span@H$04@@QEAA@AEAY04H@Z"(ptr %v58, ptr @"static.57.0")
  %t1 = zext i1 true to i8
  store i8 %t1, ptr %v60, align 1
  call void @llvm.memset.p0.i64(ptr align 8 %v63, i8 0, i64 8, i1 false)
  %t2 = sext i32 40 to i64
  store i64 %t2, ptr %v63, align 8
  %t3 = trunc i64 5 to i32
  %t4 = mul nsw i32 %t3, 100
  %t5 = call i32 @"??A?$Iter@H@@QEBAHH@Z"(ptr %v59, i32 0)
  %t6 = mul nsw i32 %t5, 10
  %t7 = add nsw i32 %t4, %t6
  %t8 = load i8, ptr %v60, align 1
  %t9 = trunc i8 %t8 to i1
  br i1 %t9, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t10 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  %t11 = add nsw i32 %t7, %t10
  %t12 = call i32 @"??$?BH@Wide@@QEBAHXZ"(ptr %v63)
  %t13 = mul nsw i32 %t12, 1000
  %t14 = add nsw i32 %t11, %t13
  %t15 = srem i32 %t14, 251
  ret i32 %t15
}

define linkonce_odr dso_local ptr @"??$?0$04@?$Span@H$04@@QEAA@AEAY04H@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v18 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v18, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v18, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??$?0$04@?$Span@H$04@@QEAA@AEAY04H@Z" = comdat any

define linkonce_odr dso_local i32 @"??A?$Iter@H@@QEBAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v46 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v46, align 4
  ret i32 1
}

$"??A?$Iter@H@@QEBAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$?BH@Wide@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i64, ptr %t0, align 8
  %t2 = trunc i64 %t1 to i32
  ret i32 %t2
}

$"??$?BH@Wide@@QEBAHXZ" = comdat any

@"static.57.0" = internal global [20 x i8] c"\01\00\00\00\02\00\00\00\03\00\00\00\04\00\00\00\05\00\00\00", align 16

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

