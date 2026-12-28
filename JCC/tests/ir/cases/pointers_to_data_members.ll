target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?f@@YAHAEAUM@@PEQ1@H@Z"(ptr %a0, i32 %a1) {
L0:
  %v22 = alloca ptr, align 8
  %v23 = alloca i32, align 4
  store ptr %a0, ptr %v22, align 8
  store i32 %a1, ptr %v23, align 4
  %t0 = load ptr, ptr %v22, align 8
  %t1 = load i32, ptr %v23, align 4
  %t2 = sext i32 %t1 to i64
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load i32, ptr %t3, align 4
  ret i32 %t4
}

define dso_local i32 @"?g@@YAHPEAUM@@PEQ1@H@Z"(ptr %a0, i32 %a1) {
L0:
  %v25 = alloca ptr, align 8
  %v26 = alloca i32, align 4
  store ptr %a0, ptr %v25, align 8
  store i32 %a1, ptr %v26, align 4
  %t0 = load ptr, ptr %v25, align 8
  %t1 = load i32, ptr %v26, align 4
  %t2 = sext i32 %t1 to i64
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load i32, ptr %t3, align 4
  ret i32 %t4
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v29 = alloca [12 x i8], align 4
  %v30 = alloca i32, align 4
  %v31 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v29, i8 0, i64 12, i1 false)
  store i32 1, ptr %v29, align 4
  %t0 = getelementptr inbounds i8, ptr %v29, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v29, i64 8
  store i32 3, ptr %t1, align 4
  store i32 4, ptr %v30, align 4
  store i32 -1, ptr %v31, align 4
  %t2 = load i32, ptr %v30, align 4
  %t3 = call i32 @"?f@@YAHAEAUM@@PEQ1@H@Z"(ptr %v29, i32 %t2)
  %t4 = call i32 @"?g@@YAHPEAUM@@PEQ1@H@Z"(ptr %v29, i32 8)
  %t5 = mul nsw i32 %t4, 10
  %t6 = add nsw i32 %t3, %t5
  %t7 = call ptr @"??$get@UM@@PEQ1@H@@YAAEAHAEAUM@@PEQ0@H@Z"(ptr %v29, i32 0)
  %t8 = load i32, ptr %t7, align 4
  %t9 = mul nsw i32 %t8, 100
  %t10 = add nsw i32 %t6, %t9
  %t11 = load i32, ptr %v31, align 4
  %t12 = icmp eq i32 %t11, -1
  br i1 %t12, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t13 = phi i32 [ 1000, %L1 ], [ 0, %L2 ]
  %t14 = add nsw i32 %t10, %t13
  %t15 = trunc i64 4 to i32
  %t16 = mul nsw i32 %t15, 10000
  %t17 = add nsw i32 %t14, %t16
  ret i32 %t17
}

define linkonce_odr dso_local ptr @"??$get@UM@@PEQ1@H@@YAAEAHAEAUM@@PEQ0@H@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v18 = alloca ptr, align 8
  %v19 = alloca i32, align 4
  store ptr %a0, ptr %v18, align 8
  store i32 %a1, ptr %v19, align 4
  %t0 = load ptr, ptr %v18, align 8
  %t1 = load i32, ptr %v19, align 4
  %t2 = sext i32 %t1 to i64
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  ret ptr %t3
}

$"??$get@UM@@PEQ1@H@@YAAEAHAEAUM@@PEQ0@H@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

