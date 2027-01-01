target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$folds@HH@@YAHHH@Z"(i32 6, i32 1)
  %t1 = icmp eq i32 %t0, 17
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = call i32 @"??$calls@HH@@YAHHH@Z"(i32 6, i32 1)
  %t3 = icmp eq i32 %t2, 17
  br label %L2
L2:
  %t4 = phi i1 [ false, %L0 ], [ %t3, %L1 ]
  br i1 %t4, label %L3, label %L4
L3:
  %t5 = call i32 @"??$lists@HH@@YAHHH@Z"(i32 6, i32 1)
  %t6 = icmp eq i32 %t5, 78
  br label %L4
L4:
  %t7 = phi i1 [ false, %L2 ], [ %t6, %L3 ]
  br i1 %t7, label %L5, label %L6
L5:
  br label %L7
L6:
  br label %L7
L7:
  %t8 = phi i32 [ 0, %L5 ], [ 1, %L6 ]
  ret i32 %t8
}

define internal i32 @"lambda.2"(ptr %closure, i8 %a0, i8 %a1) {
L0:
  %v43 = alloca [1 x i8], align 1
  %v44 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v43, align 1
  store i8 %a1, ptr %v44, align 1
  %t0 = add nsw i32 0, 2
  %t1 = add nsw i32 %t0, 3
  ret i32 %t1
}

define internal i32 @"lambda.0"(ptr %closure) {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %v43 = alloca ptr, align 8
  %v44 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v43, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v44, align 8
  %t0 = load i8, ptr %m1, align 1
  %t1 = load i8, ptr %m2, align 1
  %t2 = call i32 @"lambda.2"(ptr %m0, i8 %t1, i8 %t0)
  %t3 = load ptr, ptr %v44, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

define internal i32 @"lambda.5"(ptr %closure, i8 %a0, i8 %a1) {
L0:
  %v43 = alloca [1 x i8], align 1
  %v44 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v43, align 1
  store i8 %a1, ptr %v44, align 1
  %t0 = add nsw i32 0, 2
  %t1 = add nsw i32 %t0, 3
  ret i32 %t1
}

define internal i32 @"lambda.3"(ptr %closure) {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %v43 = alloca ptr, align 8
  %v44 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v43, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v44, align 8
  %t0 = load i8, ptr %m1, align 1
  %t1 = load i8, ptr %m2, align 1
  %t2 = call i32 @"lambda.5"(ptr %m0, i8 %t1, i8 %t0)
  %t3 = load ptr, ptr %v43, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

define linkonce_odr dso_local i32 @"??$folds@HH@@YAHHH@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %v43 = alloca i32, align 4
  %v44 = alloca i32, align 4
  store i32 %a0, ptr %v43, align 4
  store i32 %a1, ptr %v44, align 4
  store ptr %v43, ptr %m0, align 8
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  store ptr %v44, ptr %t0, align 8
  %t1 = call i32 @"lambda.0"(ptr %m0)
  store ptr %v43, ptr %m1, align 8
  %t2 = getelementptr inbounds i8, ptr %m1, i64 8
  store ptr %v44, ptr %t2, align 8
  %t3 = call i32 @"lambda.3"(ptr %m1)
  %t4 = call i32 @"??$sum@HH@@YAHHH@Z"(i32 %t3, i32 %t1)
  ret i32 %t4
}

$"??$folds@HH@@YAHHH@Z" = comdat any

define internal i32 @"lambda.8"(ptr %closure, i8 %a0, i8 %a1) {
L0:
  %v43 = alloca [1 x i8], align 1
  %v44 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v43, align 1
  store i8 %a1, ptr %v44, align 1
  %t0 = call i32 @"??$sum@HH@@YAHHH@Z"(i32 2, i32 3)
  ret i32 %t0
}

define internal i32 @"lambda.6"(ptr %closure) {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %v43 = alloca ptr, align 8
  %v44 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v43, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v44, align 8
  %t0 = load ptr, ptr %v44, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i8, ptr %m1, align 1
  %t3 = load i8, ptr %m2, align 1
  %t4 = call i32 @"lambda.8"(ptr %m0, i8 %t3, i8 %t2)
  %t5 = add nsw i32 %t1, %t4
  ret i32 %t5
}

define internal i32 @"lambda.11"(ptr %closure, i8 %a0, i8 %a1) {
L0:
  %v43 = alloca [1 x i8], align 1
  %v44 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v43, align 1
  store i8 %a1, ptr %v44, align 1
  %t0 = call i32 @"??$sum@HH@@YAHHH@Z"(i32 2, i32 3)
  ret i32 %t0
}

define internal i32 @"lambda.9"(ptr %closure) {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %v43 = alloca ptr, align 8
  %v44 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v43, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v44, align 8
  %t0 = load ptr, ptr %v43, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i8, ptr %m1, align 1
  %t3 = load i8, ptr %m2, align 1
  %t4 = call i32 @"lambda.11"(ptr %m0, i8 %t3, i8 %t2)
  %t5 = add nsw i32 %t1, %t4
  ret i32 %t5
}

define linkonce_odr dso_local i32 @"??$calls@HH@@YAHHH@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %v43 = alloca i32, align 4
  %v44 = alloca i32, align 4
  store i32 %a0, ptr %v43, align 4
  store i32 %a1, ptr %v44, align 4
  store ptr %v43, ptr %m0, align 8
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  store ptr %v44, ptr %t0, align 8
  %t1 = call i32 @"lambda.6"(ptr %m0)
  store ptr %v43, ptr %m1, align 8
  %t2 = getelementptr inbounds i8, ptr %m1, i64 8
  store ptr %v44, ptr %t2, align 8
  %t3 = call i32 @"lambda.9"(ptr %m1)
  %t4 = call i32 @"??$sum@HH@@YAHHH@Z"(i32 %t3, i32 %t1)
  ret i32 %t4
}

$"??$calls@HH@@YAHHH@Z" = comdat any

define internal i32 @"lambda.14"(ptr %closure, i8 %a0, i8 %a1) {
L0:
  %v43 = alloca ptr, align 8
  %v44 = alloca ptr, align 8
  %v299 = alloca [1 x i8], align 1
  %v300 = alloca [1 x i8], align 1
  %v40 = alloca [3 x i32], align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v43, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v44, align 8
  store i8 %a0, ptr %v299, align 1
  store i8 %a1, ptr %v300, align 1
  call void @llvm.memset.p0.i64(ptr align 4 %v40, i8 0, i64 12, i1 false)
  store i32 2, ptr %v40, align 4
  %t0 = getelementptr inbounds i8, ptr %v40, i64 4
  store i32 3, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v40, i64 8
  store i32 7, ptr %t1, align 4
  %t2 = sext i32 0 to i64
  %t3 = mul i64 %t2, 4
  %t4 = getelementptr inbounds i8, ptr %v40, i64 %t3
  %t5 = load i32, ptr %t4, align 4
  %t6 = sext i32 1 to i64
  %t7 = mul i64 %t6, 4
  %t8 = getelementptr inbounds i8, ptr %v40, i64 %t7
  %t9 = load i32, ptr %t8, align 4
  %t10 = mul nsw i32 %t9, 10
  %t11 = add nsw i32 %t5, %t10
  %t12 = load ptr, ptr %v44, align 8
  %t13 = load i32, ptr %t12, align 4
  %t14 = add nsw i32 %t11, %t13
  ret i32 %t14
}

define internal i32 @"lambda.12"(ptr %closure) {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %v43 = alloca ptr, align 8
  %v44 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v43, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v44, align 8
  %t0 = load ptr, ptr %v44, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v43, align 8
  store ptr %t2, ptr %m0, align 8
  %t3 = getelementptr inbounds i8, ptr %m0, i64 8
  %t4 = load ptr, ptr %v44, align 8
  store ptr %t4, ptr %t3, align 8
  %t5 = load i8, ptr %m1, align 1
  %t6 = load i8, ptr %m2, align 1
  %t7 = call i32 @"lambda.14"(ptr %m0, i8 %t6, i8 %t5)
  %t8 = add nsw i32 %t1, %t7
  ret i32 %t8
}

define internal i32 @"lambda.17"(ptr %closure, i8 %a0, i8 %a1) {
L0:
  %v43 = alloca ptr, align 8
  %v44 = alloca ptr, align 8
  %v299 = alloca [1 x i8], align 1
  %v300 = alloca [1 x i8], align 1
  %v40 = alloca [3 x i32], align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v43, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v44, align 8
  store i8 %a0, ptr %v299, align 1
  store i8 %a1, ptr %v300, align 1
  call void @llvm.memset.p0.i64(ptr align 4 %v40, i8 0, i64 12, i1 false)
  store i32 2, ptr %v40, align 4
  %t0 = getelementptr inbounds i8, ptr %v40, i64 4
  store i32 3, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v40, i64 8
  store i32 7, ptr %t1, align 4
  %t2 = sext i32 0 to i64
  %t3 = mul i64 %t2, 4
  %t4 = getelementptr inbounds i8, ptr %v40, i64 %t3
  %t5 = load i32, ptr %t4, align 4
  %t6 = sext i32 1 to i64
  %t7 = mul i64 %t6, 4
  %t8 = getelementptr inbounds i8, ptr %v40, i64 %t7
  %t9 = load i32, ptr %t8, align 4
  %t10 = mul nsw i32 %t9, 10
  %t11 = add nsw i32 %t5, %t10
  %t12 = load ptr, ptr %v43, align 8
  %t13 = load i32, ptr %t12, align 4
  %t14 = add nsw i32 %t11, %t13
  ret i32 %t14
}

define internal i32 @"lambda.15"(ptr %closure) {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %v43 = alloca ptr, align 8
  %v44 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v43, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v44, align 8
  %t0 = load ptr, ptr %v43, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v43, align 8
  store ptr %t2, ptr %m0, align 8
  %t3 = getelementptr inbounds i8, ptr %m0, i64 8
  %t4 = load ptr, ptr %v44, align 8
  store ptr %t4, ptr %t3, align 8
  %t5 = load i8, ptr %m1, align 1
  %t6 = load i8, ptr %m2, align 1
  %t7 = call i32 @"lambda.17"(ptr %m0, i8 %t6, i8 %t5)
  %t8 = add nsw i32 %t1, %t7
  ret i32 %t8
}

define linkonce_odr dso_local i32 @"??$lists@HH@@YAHHH@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %v43 = alloca i32, align 4
  %v44 = alloca i32, align 4
  store i32 %a0, ptr %v43, align 4
  store i32 %a1, ptr %v44, align 4
  store ptr %v43, ptr %m0, align 8
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  store ptr %v44, ptr %t0, align 8
  %t1 = call i32 @"lambda.12"(ptr %m0)
  store ptr %v43, ptr %m1, align 8
  %t2 = getelementptr inbounds i8, ptr %m1, i64 8
  store ptr %v44, ptr %t2, align 8
  %t3 = call i32 @"lambda.15"(ptr %m1)
  %t4 = call i32 @"??$sum@HH@@YAHHH@Z"(i32 %t3, i32 %t1)
  ret i32 %t4
}

$"??$lists@HH@@YAHHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$sum@HH@@YAHHH@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v18 = alloca i32, align 4
  %v43 = alloca i32, align 4
  store i32 %a0, ptr %v18, align 4
  store i32 %a1, ptr %v43, align 4
  %t0 = load i32, ptr %v18, align 4
  %t1 = load i32, ptr %v43, align 4
  %t2 = call i32 @"??$sum@H$$V@@YAHH@Z"(i32 %t1)
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

$"??$sum@HH@@YAHHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$sum@H$$V@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v18 = alloca i32, align 4
  store i32 %a0, ptr %v18, align 4
  %t0 = load i32, ptr %v18, align 4
  %t1 = call i32 @"?sum@@YAHXZ"()
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

$"??$sum@H$$V@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?sum@@YAHXZ"() comdat {
L0:
  ret i32 0
}

$"?sum@@YAHXZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

