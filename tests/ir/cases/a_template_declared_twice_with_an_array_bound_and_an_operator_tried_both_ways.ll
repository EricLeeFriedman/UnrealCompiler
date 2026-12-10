target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v54 = alloca [4 x i8], align 4
  %v55 = alloca [8 x i8], align 4
  %v56 = alloca [8 x i8], align 1
  %v57 = alloca [8 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v54, i8 0, i64 4, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v55, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v57, i8 0, i64 8, i1 false)
  store ptr null, ptr %v57, align 8
  %t0 = call i32 @"??$eq@H@@YAHAEBU?$Vec@$00H@@0@Z"(ptr %v54, ptr %v54)
  %t1 = call i32 @"??$eq@$01H@@YAHAEBU?$Vec@$01H@@0@Z"(ptr %v55, ptr %v55)
  %t2 = mul nsw i32 10, %t1
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"??$fmt@$07@@YAHPEBDAEAY07DH@Z"(ptr @.str.0, ptr %v56, i32 1)
  %t5 = mul nsw i32 100, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = call zeroext i1 @"??$?8UP@@@@YA_N$$TAEBUP@@@Z"(ptr null, ptr %v57)
  br i1 %t7, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t8 = phi i32 [ 1000, %L1 ], [ 0, %L2 ]
  %t9 = add nsw i32 %t6, %t8
  ret i32 %t9
}

define linkonce_odr dso_local i32 @"??$eq@H@@YAHAEBU?$Vec@$00H@@0@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v18 = alloca ptr, align 8
  %v19 = alloca ptr, align 8
  store ptr %a0, ptr %v18, align 8
  store ptr %a1, ptr %v19, align 8
  ret i32 1
}

$"??$eq@H@@YAHAEBU?$Vec@$00H@@0@Z" = comdat any

define linkonce_odr dso_local i32 @"??$eq@$01H@@YAHAEBU?$Vec@$01H@@0@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v24 = alloca ptr, align 8
  %v25 = alloca ptr, align 8
  store ptr %a0, ptr %v24, align 8
  store ptr %a1, ptr %v25, align 8
  ret i32 2
}

$"??$eq@$01H@@YAHAEBU?$Vec@$01H@@0@Z" = comdat any

define linkonce_odr dso_local i32 @"??$fmt@$07@@YAHPEBDAEAY07DH@Z"(ptr %a0, ptr %a1, i32 %a2) comdat {
L0:
  %v35 = alloca ptr, align 8
  %v36 = alloca ptr, align 8
  %v37 = alloca i32, align 4
  store ptr %a0, ptr %v35, align 8
  store ptr %a1, ptr %v36, align 8
  store i32 %a2, ptr %v37, align 4
  %t0 = load i32, ptr %v37, align 4
  %t1 = add nsw i32 8, %t0
  ret i32 %t1
}

$"??$fmt@$07@@YAHPEBDAEAY07DH@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$?8UP@@@@YA_N$$TAEBUP@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v49 = alloca ptr, align 8
  %v50 = alloca ptr, align 8
  store ptr %a0, ptr %v49, align 8
  store ptr %a1, ptr %v50, align 8
  %t0 = load ptr, ptr %v50, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = icmp eq ptr %t1, null
  ret i1 %t2
}

$"??$?8UP@@@@YA_N$$TAEBUP@@@Z" = comdat any

@.str.0 = private unnamed_addr constant [2 x i8] c"x\00", align 1

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

