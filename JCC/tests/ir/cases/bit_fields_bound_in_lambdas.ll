target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?bad@@3HA" = dso_local global i32 0, align 4

@"?at@@3HA" = dso_local global i32 0, align 4

define dso_local void @"?check@@YAX_N@Z"(i1 zeroext %a0) {
L0:
  %v27 = alloca i8, align 1
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v27, align 1
  %t1 = load i32, ptr @"?at@@3HA", align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr @"?at@@3HA", align 4
  %t3 = load i8, ptr %v27, align 1
  %t4 = trunc i8 %t3 to i1
  %t5 = xor i1 %t4, true
  br i1 %t5, label %L1, label %L2
L1:
  %t6 = load i32, ptr @"?bad@@3HA", align 4
  %t7 = icmp eq i32 %t6, 0
  br label %L2
L2:
  %t8 = phi i1 [ false, %L0 ], [ %t7, %L1 ]
  br i1 %t8, label %L3, label %L4
L3:
  %t9 = load i32, ptr @"?at@@3HA", align 4
  store i32 %t9, ptr @"?bad@@3HA", align 4
  br label %L4
L4:
  ret void
}

define internal void @"lambda.2"(ptr %closure) {
L0:
  %v43 = alloca ptr, align 8
  %v44 = alloca ptr, align 8
  %v46 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v43, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v44, align 8
  %c2 = getelementptr inbounds i8, ptr %closure, i64 16
  %r2 = load ptr, ptr %c2, align 8
  store ptr %r2, ptr %v46, align 8
  %t0 = load ptr, ptr %v43, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = trunc i8 %t1 to i3
  %t3 = sext i3 %t2 to i32
  %t4 = sub nsw i32 0, 2
  %t5 = icmp eq i32 %t3, %t4
  br i1 %t5, label %L1, label %L2
L1:
  %t6 = load ptr, ptr %v44, align 8
  %t7 = load i8, ptr %t6, align 1
  %t8 = lshr i8 %t7, 3
  %t9 = trunc i8 %t8 to i4
  %t10 = zext i4 %t9 to i32
  %t11 = icmp eq i32 %t10, 9
  br label %L2
L2:
  %t12 = phi i1 [ false, %L0 ], [ %t11, %L1 ]
  br i1 %t12, label %L3, label %L4
L3:
  %t13 = load ptr, ptr %v46, align 8
  %t14 = load i8, ptr %t13, align 1
  %t15 = trunc i8 %t14 to i1
  br label %L4
L4:
  %t16 = phi i1 [ false, %L2 ], [ %t15, %L3 ]
  call void @"?check@@YAX_N@Z"(i1 zeroext %t16)
  ret void
}

define internal void @"lambda.3"(ptr %closure) {
L0:
  %v43 = alloca ptr, align 8
  %v44 = alloca ptr, align 8
  %v46 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v43, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v44, align 8
  %c2 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c2, ptr %v46, align 8
  %t0 = load ptr, ptr %v43, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = sub nsw i32 0, 2
  %t3 = icmp eq i32 %t1, %t2
  br i1 %t3, label %L1, label %L2
L1:
  %t4 = load ptr, ptr %v44, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = icmp eq i32 %t5, 9
  br label %L2
L2:
  %t7 = phi i1 [ false, %L0 ], [ %t6, %L1 ]
  br i1 %t7, label %L3, label %L4
L3:
  %t8 = load ptr, ptr %v46, align 8
  %t9 = load i8, ptr %t8, align 1
  %t10 = trunc i8 %t9 to i1
  br label %L4
L4:
  %t11 = phi i1 [ false, %L2 ], [ %t10, %L3 ]
  call void @"?check@@YAX_N@Z"(i1 zeroext %t11)
  ret void
}

define internal void @"lambda.1"(ptr %closure) {
L0:
  %m0 = alloca [24 x i8], align 8
  %m1 = alloca [12 x i8], align 4
  %v43 = alloca ptr, align 8
  %v44 = alloca ptr, align 8
  %v46 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v43, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v44, align 8
  %c2 = getelementptr inbounds i8, ptr %closure, i64 16
  %r2 = load ptr, ptr %c2, align 8
  store ptr %r2, ptr %v46, align 8
  %t0 = load ptr, ptr %v43, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = trunc i8 %t1 to i3
  %t3 = sext i3 %t2 to i32
  %t4 = sub nsw i32 0, 2
  %t5 = icmp eq i32 %t3, %t4
  br i1 %t5, label %L1, label %L2
L1:
  %t6 = load ptr, ptr %v44, align 8
  %t7 = load i8, ptr %t6, align 1
  %t8 = lshr i8 %t7, 3
  %t9 = trunc i8 %t8 to i4
  %t10 = zext i4 %t9 to i32
  %t11 = icmp eq i32 %t10, 9
  br label %L2
L2:
  %t12 = phi i1 [ false, %L0 ], [ %t11, %L1 ]
  br i1 %t12, label %L3, label %L4
L3:
  %t13 = load ptr, ptr %v46, align 8
  %t14 = load i8, ptr %t13, align 1
  %t15 = trunc i8 %t14 to i1
  br label %L4
L4:
  %t16 = phi i1 [ false, %L2 ], [ %t15, %L3 ]
  call void @"?check@@YAX_N@Z"(i1 zeroext %t16)
  %t17 = load ptr, ptr %v43, align 8
  store ptr %t17, ptr %m0, align 8
  %t18 = getelementptr inbounds i8, ptr %m0, i64 8
  %t19 = load ptr, ptr %v44, align 8
  store ptr %t19, ptr %t18, align 8
  %t20 = getelementptr inbounds i8, ptr %m0, i64 16
  %t21 = load ptr, ptr %v46, align 8
  store ptr %t21, ptr %t20, align 8
  call void @"lambda.2"(ptr %m0)
  %t22 = load ptr, ptr %v43, align 8
  %t23 = load i8, ptr %t22, align 1
  %t24 = trunc i8 %t23 to i3
  %t25 = sext i3 %t24 to i32
  store i32 %t25, ptr %m1, align 4
  %t26 = getelementptr inbounds i8, ptr %m1, i64 4
  %t27 = load ptr, ptr %v44, align 8
  %t28 = load i8, ptr %t27, align 1
  %t29 = lshr i8 %t28, 3
  %t30 = trunc i8 %t29 to i4
  %t31 = zext i4 %t30 to i32
  store i32 %t31, ptr %t26, align 4
  %t32 = getelementptr inbounds i8, ptr %m1, i64 8
  %t33 = load ptr, ptr %v46, align 8
  %t34 = load i8, ptr %t33, align 1
  %t35 = trunc i8 %t34 to i1
  %t36 = zext i1 %t35 to i8
  store i8 %t36, ptr %t32, align 1
  call void @"lambda.3"(ptr %m1)
  ret void
}

define internal void @"lambda.5"(ptr %closure, i32 %a0) {
L0:
  %v43 = alloca ptr, align 8
  %v44 = alloca ptr, align 8
  %v47 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v43, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v44, align 8
  store i32 %a0, ptr %v47, align 4
  %t0 = load ptr, ptr %v43, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = trunc i8 %t1 to i3
  %t3 = sext i3 %t2 to i32
  %t4 = load i32, ptr %v47, align 4
  %t5 = add nsw i32 %t3, %t4
  %t6 = sub nsw i32 0, 1
  %t7 = icmp eq i32 %t5, %t6
  br i1 %t7, label %L1, label %L2
L1:
  %t8 = load ptr, ptr %v44, align 8
  %t9 = load i8, ptr %t8, align 1
  %t10 = lshr i8 %t9, 3
  %t11 = trunc i8 %t10 to i4
  %t12 = zext i4 %t11 to i32
  %t13 = icmp eq i32 %t12, 9
  br label %L2
L2:
  %t14 = phi i1 [ false, %L0 ], [ %t13, %L1 ]
  call void @"?check@@YAX_N@Z"(i1 zeroext %t14)
  ret void
}

define internal void @"lambda.6"(ptr %closure) {
L0:
  %v49 = alloca ptr, align 8
  %v50 = alloca ptr, align 8
  %v52 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v49, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v50, align 8
  %c2 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c2, ptr %v52, align 8
  %t0 = load ptr, ptr %v49, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = icmp eq i32 %t1, 100
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = load ptr, ptr %v50, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = icmp eq i32 %t4, 109
  br label %L2
L2:
  %t6 = phi i1 [ false, %L0 ], [ %t5, %L1 ]
  br i1 %t6, label %L3, label %L4
L3:
  %t7 = load ptr, ptr %v52, align 8
  %t8 = load i8, ptr %t7, align 1
  %t9 = trunc i8 %t8 to i1
  %t10 = xor i1 %t9, true
  br label %L4
L4:
  %t11 = phi i1 [ false, %L2 ], [ %t10, %L3 ]
  call void @"?check@@YAX_N@Z"(i1 zeroext %t11)
  ret void
}

define internal i32 @"lambda.0"(ptr %closure) {
L0:
  %m0 = alloca [12 x i8], align 4
  %v49 = alloca ptr, align 8
  %v50 = alloca ptr, align 8
  %v52 = alloca ptr, align 8
  %v54 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v49, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v50, align 8
  %c2 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c2, ptr %v52, align 8
  %t0 = load ptr, ptr %v49, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %v54, align 4
  %t2 = load ptr, ptr %v49, align 8
  store i32 100, ptr %t2, align 4
  %t3 = load ptr, ptr %v50, align 8
  store i32 109, ptr %t3, align 4
  %t4 = load ptr, ptr %v52, align 8
  %t5 = zext i1 false to i8
  store i8 %t5, ptr %t4, align 1
  %t6 = load ptr, ptr %v49, align 8
  %t7 = load i32, ptr %t6, align 4
  store i32 %t7, ptr %m0, align 4
  %t8 = getelementptr inbounds i8, ptr %m0, i64 4
  %t9 = load ptr, ptr %v50, align 8
  %t10 = load i32, ptr %t9, align 4
  store i32 %t10, ptr %t8, align 4
  %t11 = getelementptr inbounds i8, ptr %m0, i64 8
  %t12 = load ptr, ptr %v52, align 8
  %t13 = load i8, ptr %t12, align 1
  %t14 = trunc i8 %t13 to i1
  %t15 = zext i1 %t14 to i8
  store i8 %t15, ptr %t11, align 1
  call void @"lambda.6"(ptr %m0)
  %t16 = load i32, ptr %v54, align 4
  ret i32 %t16
}

define internal void @"lambda.7"(ptr %closure) {
L0:
  %v50 = alloca ptr, align 8
  %v55 = alloca ptr, align 8
  %v51 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v50, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v55, align 8
  %c2 = getelementptr inbounds i8, ptr %closure, i64 8
  %r2 = load ptr, ptr %c2, align 8
  store ptr %r2, ptr %v51, align 8
  %t0 = load ptr, ptr %v50, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = icmp eq i32 %t1, 9
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = load ptr, ptr %v55, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = sub nsw i32 0, 2
  %t6 = icmp eq i32 %t4, %t5
  br label %L2
L2:
  %t7 = phi i1 [ false, %L0 ], [ %t6, %L1 ]
  call void @"?check@@YAX_N@Z"(i1 zeroext %t7)
  %t8 = load ptr, ptr %v51, align 8
  store i32 6, ptr %t8, align 4
  ret void
}

define internal void @"lambda.8"(ptr %closure) {
L0:
  %v57 = alloca ptr, align 8
  %v58 = alloca ptr, align 8
  %v60 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v57, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v58, align 8
  %c2 = getelementptr inbounds i8, ptr %closure, i64 16
  %r2 = load ptr, ptr %c2, align 8
  store ptr %r2, ptr %v60, align 8
  %t0 = load ptr, ptr %v57, align 8
  %t1 = trunc i32 1 to i8
  %t2 = load i8, ptr %t0, align 1
  %t3 = and i8 %t2, -8
  %t4 = and i8 %t1, 7
  %t5 = shl i8 %t4, 0
  %t6 = or i8 %t3, %t5
  store i8 %t6, ptr %t0, align 1
  %t7 = load ptr, ptr %v58, align 8
  %t8 = load i8, ptr %t7, align 1
  %t9 = lshr i8 %t8, 3
  %t10 = trunc i8 %t9 to i4
  %t11 = zext i4 %t10 to i32
  %t12 = add nsw i32 %t11, 3
  %t13 = trunc i32 %t12 to i8
  %t14 = load i8, ptr %t7, align 1
  %t15 = and i8 %t14, -121
  %t16 = and i8 %t13, 15
  %t17 = shl i8 %t16, 3
  %t18 = or i8 %t15, %t17
  store i8 %t18, ptr %t7, align 1
  %t19 = load ptr, ptr %v60, align 8
  %t20 = zext i1 false to i8
  %t21 = load i8, ptr %t19, align 1
  %t22 = and i8 %t21, -2
  %t23 = and i8 %t20, 1
  %t24 = shl i8 %t23, 0
  %t25 = or i8 %t22, %t24
  store i8 %t25, ptr %t19, align 1
  ret void
}

define internal void @"lambda.10"(ptr %closure, i32 %a0) {
L0:
  %v57 = alloca ptr, align 8
  %v58 = alloca ptr, align 8
  %v61 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v57, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v58, align 8
  store i32 %a0, ptr %v61, align 4
  %t0 = load ptr, ptr %v57, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = icmp eq i32 %t1, 1
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = load ptr, ptr %v58, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = icmp eq i32 %t4, 12
  br label %L2
L2:
  %t6 = phi i1 [ false, %L0 ], [ %t5, %L1 ]
  call void @"?check@@YAX_N@Z"(i1 zeroext %t6)
  ret void
}

define internal void @"lambda.11"(ptr %closure) {
L0:
  %v63 = alloca ptr, align 8
  %v64 = alloca ptr, align 8
  %v65 = alloca ptr, align 8
  %v66 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v63, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 2
  store ptr %c1, ptr %v64, align 8
  %c2 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c2, ptr %v65, align 8
  %c3 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c3, ptr %v66, align 8
  %t0 = load ptr, ptr %v63, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = sub nsw i32 0, 7
  %t3 = sext i8 %t1 to i32
  %t4 = icmp eq i32 %t3, %t2
  br i1 %t4, label %L1, label %L2
L1:
  %t5 = load ptr, ptr %v64, align 8
  %t6 = load i16, ptr %t5, align 2
  %t7 = sext i16 %t6 to i32
  %t8 = icmp eq i32 %t7, 200
  br label %L2
L2:
  %t9 = phi i1 [ false, %L0 ], [ %t8, %L1 ]
  br i1 %t9, label %L3, label %L4
L3:
  %t10 = load ptr, ptr %v65, align 8
  %t11 = load i8, ptr %t10, align 1
  %t12 = sext i8 %t11 to i32
  %t13 = sext i8 2 to i32
  %t14 = icmp eq i32 %t12, %t13
  br label %L4
L4:
  %t15 = phi i1 [ false, %L2 ], [ %t14, %L3 ]
  br i1 %t15, label %L5, label %L6
L5:
  %t16 = load ptr, ptr %v66, align 8
  %t17 = load i64, ptr %t16, align 8
  %t18 = sext i32 38 to i64
  %t19 = shl i64 1, %t18
  %t20 = sub nsw i64 0, %t19
  %t21 = icmp eq i64 %t17, %t20
  br label %L6
L6:
  %t22 = phi i1 [ false, %L4 ], [ %t21, %L5 ]
  call void @"?check@@YAX_N@Z"(i1 zeroext %t22)
  ret void
}

define internal void @"lambda.13"(ptr %closure) {
L0:
  %v63 = alloca ptr, align 8
  %v64 = alloca ptr, align 8
  %v65 = alloca ptr, align 8
  %v66 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v63, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 2
  store ptr %c1, ptr %v64, align 8
  %c2 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c2, ptr %v65, align 8
  %c3 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c3, ptr %v66, align 8
  %t0 = load ptr, ptr %v63, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = sub nsw i32 0, 7
  %t3 = sext i8 %t1 to i32
  %t4 = icmp eq i32 %t3, %t2
  br i1 %t4, label %L1, label %L2
L1:
  %t5 = load ptr, ptr %v64, align 8
  %t6 = load i16, ptr %t5, align 2
  %t7 = sext i16 %t6 to i32
  %t8 = icmp eq i32 %t7, 200
  br label %L2
L2:
  %t9 = phi i1 [ false, %L0 ], [ %t8, %L1 ]
  br i1 %t9, label %L3, label %L4
L3:
  %t10 = load ptr, ptr %v65, align 8
  %t11 = load i8, ptr %t10, align 1
  %t12 = sext i8 %t11 to i32
  %t13 = sext i8 2 to i32
  %t14 = icmp eq i32 %t12, %t13
  br label %L4
L4:
  %t15 = phi i1 [ false, %L2 ], [ %t14, %L3 ]
  br i1 %t15, label %L5, label %L6
L5:
  %t16 = load ptr, ptr %v66, align 8
  %t17 = load i64, ptr %t16, align 8
  %t18 = sext i32 38 to i64
  %t19 = shl i64 1, %t18
  %t20 = sub nsw i64 0, %t19
  %t21 = icmp eq i64 %t17, %t20
  br label %L6
L6:
  %t22 = phi i1 [ false, %L4 ], [ %t21, %L5 ]
  call void @"?check@@YAX_N@Z"(i1 zeroext %t22)
  ret void
}

define internal void @"lambda.12"(ptr %closure) {
L0:
  %m0 = alloca [16 x i8], align 8
  %v63 = alloca ptr, align 8
  %v64 = alloca ptr, align 8
  %v65 = alloca ptr, align 8
  %v66 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v63, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 2
  store ptr %c1, ptr %v64, align 8
  %c2 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c2, ptr %v65, align 8
  %c3 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c3, ptr %v66, align 8
  %t0 = load ptr, ptr %v63, align 8
  %t1 = load i8, ptr %t0, align 1
  store i8 %t1, ptr %m0, align 1
  %t2 = getelementptr inbounds i8, ptr %m0, i64 2
  %t3 = load ptr, ptr %v64, align 8
  %t4 = load i16, ptr %t3, align 2
  store i16 %t4, ptr %t2, align 2
  %t5 = getelementptr inbounds i8, ptr %m0, i64 4
  %t6 = load ptr, ptr %v65, align 8
  %t7 = load i8, ptr %t6, align 1
  store i8 %t7, ptr %t5, align 1
  %t8 = getelementptr inbounds i8, ptr %m0, i64 8
  %t9 = load ptr, ptr %v66, align 8
  %t10 = load i64, ptr %t9, align 8
  store i64 %t10, ptr %t8, align 8
  call void @"lambda.13"(ptr %m0)
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [24 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [12 x i8], align 4
  %m3 = alloca [16 x i8], align 8
  %m4 = alloca [24 x i8], align 8
  %m5 = alloca [8 x i8], align 4
  %m6 = alloca [16 x i8], align 8
  %m7 = alloca [16 x i8], align 8
  %v41 = alloca [12 x i8], align 4
  %v42 = alloca [12 x i8], align 4
  %v43 = alloca ptr, align 8
  %v44 = alloca ptr, align 8
  %v45 = alloca ptr, align 8
  %v46 = alloca ptr, align 8
  %v48 = alloca [12 x i8], align 4
  %v49 = alloca ptr, align 8
  %v50 = alloca ptr, align 8
  %v51 = alloca ptr, align 8
  %v52 = alloca ptr, align 8
  %v53 = alloca [12 x i8], align 4
  %v57 = alloca ptr, align 8
  %v58 = alloca ptr, align 8
  %v59 = alloca ptr, align 8
  %v60 = alloca ptr, align 8
  %v62 = alloca [16 x i8], align 8
  %v63 = alloca ptr, align 8
  %v64 = alloca ptr, align 8
  %v65 = alloca ptr, align 8
  %v66 = alloca ptr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v41, i8 0, i64 12, i1 false)
  %t0 = sub nsw i32 0, 2
  %t1 = load i32, ptr %v41, align 1
  %t2 = and i32 %t1, -8
  %t3 = and i32 %t0, 7
  %t4 = shl i32 %t3, 0
  %t5 = or i32 %t2, %t4
  store i32 %t5, ptr %v41, align 1
  %t6 = load i32, ptr %v41, align 1
  %t7 = and i32 %t6, -121
  %t8 = and i32 9, 15
  %t9 = shl i32 %t8, 3
  %t10 = or i32 %t7, %t9
  store i32 %t10, ptr %v41, align 1
  %t11 = getelementptr inbounds i8, ptr %v41, i64 4
  store i32 5, ptr %t11, align 4
  %t12 = getelementptr inbounds i8, ptr %v41, i64 8
  %t13 = zext i1 true to i8
  %t14 = load i8, ptr %t12, align 1
  %t15 = and i8 %t14, -2
  %t16 = and i8 %t13, 1
  %t17 = shl i8 %t16, 0
  %t18 = or i8 %t15, %t17
  store i8 %t18, ptr %t12, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v42, ptr align 4 %v41, i64 12, i1 false)
  store ptr %v42, ptr %v43, align 8
  store ptr %v42, ptr %v44, align 8
  %t19 = getelementptr inbounds i8, ptr %v42, i64 4
  store ptr %t19, ptr %v45, align 8
  %t20 = getelementptr inbounds i8, ptr %v42, i64 8
  store ptr %t20, ptr %v46, align 8
  %t21 = load ptr, ptr %v43, align 8
  store ptr %t21, ptr %m0, align 8
  %t22 = getelementptr inbounds i8, ptr %m0, i64 8
  %t23 = load ptr, ptr %v44, align 8
  store ptr %t23, ptr %t22, align 8
  %t24 = getelementptr inbounds i8, ptr %m0, i64 16
  %t25 = load ptr, ptr %v46, align 8
  store ptr %t25, ptr %t24, align 8
  call void @"lambda.1"(ptr %m0)
  %t26 = load ptr, ptr %v43, align 8
  store ptr %t26, ptr %m1, align 8
  %t27 = getelementptr inbounds i8, ptr %m1, i64 8
  %t28 = load ptr, ptr %v44, align 8
  store ptr %t28, ptr %t27, align 8
  call void @"lambda.5"(ptr %m1, i32 1)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v48, ptr align 4 %v41, i64 12, i1 false)
  store ptr %v48, ptr %v49, align 8
  store ptr %v48, ptr %v50, align 8
  %t29 = getelementptr inbounds i8, ptr %v48, i64 4
  store ptr %t29, ptr %v51, align 8
  %t30 = getelementptr inbounds i8, ptr %v48, i64 8
  store ptr %t30, ptr %v52, align 8
  %t31 = load ptr, ptr %v49, align 8
  %t32 = load i8, ptr %t31, align 1
  %t33 = trunc i8 %t32 to i3
  %t34 = sext i3 %t33 to i32
  store i32 %t34, ptr %m2, align 4
  %t35 = getelementptr inbounds i8, ptr %m2, i64 4
  %t36 = load ptr, ptr %v50, align 8
  %t37 = load i8, ptr %t36, align 1
  %t38 = lshr i8 %t37, 3
  %t39 = trunc i8 %t38 to i4
  %t40 = zext i4 %t39 to i32
  store i32 %t40, ptr %t35, align 4
  %t41 = getelementptr inbounds i8, ptr %m2, i64 8
  %t42 = load ptr, ptr %v52, align 8
  %t43 = load i8, ptr %t42, align 1
  %t44 = trunc i8 %t43 to i1
  %t45 = zext i1 %t44 to i8
  store i8 %t45, ptr %t41, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v53, ptr align 4 %m2, i64 12, i1 false)
  %t46 = call i32 @"lambda.0"(ptr %v53)
  %t47 = sub nsw i32 0, 2
  %t48 = icmp eq i32 %t46, %t47
  br i1 %t48, label %L1, label %L2
L1:
  %t49 = call i32 @"lambda.0"(ptr %v53)
  %t50 = icmp eq i32 %t49, 100
  br label %L2
L2:
  %t51 = phi i1 [ false, %L0 ], [ %t50, %L1 ]
  call void @"?check@@YAX_N@Z"(i1 zeroext %t51)
  %t52 = load ptr, ptr %v49, align 8
  %t53 = load i8, ptr %t52, align 1
  %t54 = trunc i8 %t53 to i3
  %t55 = sext i3 %t54 to i32
  %t56 = sub nsw i32 0, 2
  %t57 = icmp eq i32 %t55, %t56
  br i1 %t57, label %L3, label %L4
L3:
  %t58 = load ptr, ptr %v50, align 8
  %t59 = load i8, ptr %t58, align 1
  %t60 = lshr i8 %t59, 3
  %t61 = trunc i8 %t60 to i4
  %t62 = zext i4 %t61 to i32
  %t63 = icmp eq i32 %t62, 9
  br label %L4
L4:
  %t64 = phi i1 [ false, %L2 ], [ %t63, %L3 ]
  br i1 %t64, label %L5, label %L6
L5:
  %t65 = load ptr, ptr %v52, align 8
  %t66 = load i8, ptr %t65, align 1
  %t67 = trunc i8 %t66 to i1
  br label %L6
L6:
  %t68 = phi i1 [ false, %L4 ], [ %t67, %L5 ]
  call void @"?check@@YAX_N@Z"(i1 zeroext %t68)
  %t69 = load ptr, ptr %v50, align 8
  %t70 = load i8, ptr %t69, align 1
  %t71 = lshr i8 %t70, 3
  %t72 = trunc i8 %t71 to i4
  %t73 = zext i4 %t72 to i32
  store i32 %t73, ptr %m3, align 4
  %t74 = getelementptr inbounds i8, ptr %m3, i64 4
  %t75 = load ptr, ptr %v49, align 8
  %t76 = load i8, ptr %t75, align 1
  %t77 = trunc i8 %t76 to i3
  %t78 = sext i3 %t77 to i32
  store i32 %t78, ptr %t74, align 4
  %t79 = getelementptr inbounds i8, ptr %m3, i64 8
  %t80 = load ptr, ptr %v51, align 8
  store ptr %t80, ptr %t79, align 8
  call void @"lambda.7"(ptr %m3)
  %t81 = load ptr, ptr %v51, align 8
  %t82 = load i32, ptr %t81, align 4
  %t83 = icmp eq i32 %t82, 6
  call void @"?check@@YAX_N@Z"(i1 zeroext %t83)
  %t84 = load atomic i32, ptr @"static.56.0.guard" unordered, align 4
  %t85 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t86 = load i32, ptr %t85, align 4
  %t87 = icmp sgt i32 %t84, %t86
  br i1 %t87, label %L7, label %L9, !prof !{!"branch_weights", i32 1, i32 2000}
L7:
  call void @_Init_thread_header(ptr @"static.56.0.guard")
  %t88 = load atomic i32, ptr @"static.56.0.guard" unordered, align 4
  %t89 = icmp eq i32 %t88, -1
  br i1 %t89, label %L8, label %L9
L8:
  %v56 = getelementptr inbounds i8, ptr @"static.56.0", i64 0
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v56, ptr align 4 %v41, i64 12, i1 false)
  call void @_Init_thread_footer(ptr @"static.56.0.guard")
  br label %L9
L9:
  store ptr @"static.56.0", ptr %v57, align 8
  store ptr @"static.56.0", ptr %v58, align 8
  %t90 = getelementptr inbounds i8, ptr @"static.56.0", i64 4
  store ptr %t90, ptr %v59, align 8
  %t91 = getelementptr inbounds i8, ptr @"static.56.0", i64 8
  store ptr %t91, ptr %v60, align 8
  %t92 = load ptr, ptr %v57, align 8
  store ptr %t92, ptr %m4, align 8
  %t93 = getelementptr inbounds i8, ptr %m4, i64 8
  %t94 = load ptr, ptr %v58, align 8
  store ptr %t94, ptr %t93, align 8
  %t95 = getelementptr inbounds i8, ptr %m4, i64 16
  %t96 = load ptr, ptr %v60, align 8
  store ptr %t96, ptr %t95, align 8
  call void @"lambda.8"(ptr %m4)
  %t97 = load ptr, ptr %v57, align 8
  %t98 = load i8, ptr %t97, align 1
  %t99 = trunc i8 %t98 to i3
  %t100 = sext i3 %t99 to i32
  %t101 = icmp eq i32 %t100, 1
  br i1 %t101, label %L10, label %L11
L10:
  %t102 = load ptr, ptr %v58, align 8
  %t103 = load i8, ptr %t102, align 1
  %t104 = lshr i8 %t103, 3
  %t105 = trunc i8 %t104 to i4
  %t106 = zext i4 %t105 to i32
  %t107 = icmp eq i32 %t106, 12
  br label %L11
L11:
  %t108 = phi i1 [ false, %L9 ], [ %t107, %L10 ]
  br i1 %t108, label %L12, label %L13
L12:
  %t109 = load ptr, ptr %v59, align 8
  %t110 = load i32, ptr %t109, align 4
  %t111 = icmp eq i32 %t110, 5
  br label %L13
L13:
  %t112 = phi i1 [ false, %L11 ], [ %t111, %L12 ]
  br i1 %t112, label %L14, label %L15
L14:
  %t113 = load ptr, ptr %v60, align 8
  %t114 = load i8, ptr %t113, align 1
  %t115 = trunc i8 %t114 to i1
  %t116 = xor i1 %t115, true
  br label %L15
L15:
  %t117 = phi i1 [ false, %L13 ], [ %t116, %L14 ]
  call void @"?check@@YAX_N@Z"(i1 zeroext %t117)
  %t118 = load ptr, ptr %v57, align 8
  %t119 = load i8, ptr %t118, align 1
  %t120 = trunc i8 %t119 to i3
  %t121 = sext i3 %t120 to i32
  store i32 %t121, ptr %m5, align 4
  %t122 = getelementptr inbounds i8, ptr %m5, i64 4
  %t123 = load ptr, ptr %v58, align 8
  %t124 = load i8, ptr %t123, align 1
  %t125 = lshr i8 %t124, 3
  %t126 = trunc i8 %t125 to i4
  %t127 = zext i4 %t126 to i32
  store i32 %t127, ptr %t122, align 4
  call void @"lambda.10"(ptr %m5, i32 0)
  call void @"??$in_template@H@@YAXH@Z"(i32 1)
  call void @llvm.memset.p0.i64(ptr align 8 %v62, i8 0, i64 16, i1 false)
  %t128 = sub nsw i32 0, 7
  %t129 = trunc i32 %t128 to i8
  %t130 = load i8, ptr %v62, align 1
  %t131 = and i8 %t130, -32
  %t132 = and i8 %t129, 31
  %t133 = shl i8 %t132, 0
  %t134 = or i8 %t131, %t133
  store i8 %t134, ptr %v62, align 1
  %t135 = getelementptr inbounds i8, ptr %v62, i64 2
  %t136 = trunc i32 200 to i16
  %t137 = load i16, ptr %t135, align 1
  %t138 = and i16 %t137, -512
  %t139 = and i16 %t136, 511
  %t140 = shl i16 %t139, 0
  %t141 = or i16 %t138, %t140
  store i16 %t141, ptr %t135, align 1
  %t142 = getelementptr inbounds i8, ptr %v62, i64 4
  %t143 = load i8, ptr %t142, align 1
  %t144 = and i8 %t143, -8
  %t145 = and i8 2, 7
  %t146 = shl i8 %t145, 0
  %t147 = or i8 %t144, %t146
  store i8 %t147, ptr %t142, align 1
  %t148 = getelementptr inbounds i8, ptr %v62, i64 8
  %t149 = sext i32 38 to i64
  %t150 = shl i64 1, %t149
  %t151 = sub nsw i64 0, %t150
  %t152 = load i64, ptr %t148, align 1
  %t153 = and i64 %t152, -1099511627776
  %t154 = and i64 %t151, 1099511627775
  %t155 = shl i64 %t154, 0
  %t156 = or i64 %t153, %t155
  store i64 %t156, ptr %t148, align 1
  store ptr %v62, ptr %v63, align 8
  %t157 = getelementptr inbounds i8, ptr %v62, i64 2
  store ptr %t157, ptr %v64, align 8
  %t158 = getelementptr inbounds i8, ptr %v62, i64 4
  store ptr %t158, ptr %v65, align 8
  %t159 = getelementptr inbounds i8, ptr %v62, i64 8
  store ptr %t159, ptr %v66, align 8
  %t160 = load ptr, ptr %v63, align 8
  %t161 = load i8, ptr %t160, align 1
  %t162 = trunc i8 %t161 to i5
  %t163 = sext i5 %t162 to i32
  %t164 = trunc i32 %t163 to i8
  store i8 %t164, ptr %m6, align 1
  %t165 = getelementptr inbounds i8, ptr %m6, i64 2
  %t166 = load ptr, ptr %v64, align 8
  %t167 = load i16, ptr %t166, align 1
  %t168 = trunc i16 %t167 to i9
  %t169 = sext i9 %t168 to i32
  %t170 = trunc i32 %t169 to i16
  store i16 %t170, ptr %t165, align 2
  %t171 = getelementptr inbounds i8, ptr %m6, i64 4
  %t172 = load ptr, ptr %v65, align 8
  %t173 = load i8, ptr %t172, align 1
  %t174 = trunc i8 %t173 to i3
  %t175 = sext i3 %t174 to i8
  store i8 %t175, ptr %t171, align 1
  %t176 = getelementptr inbounds i8, ptr %m6, i64 8
  %t177 = load ptr, ptr %v66, align 8
  %t178 = load i40, ptr %t177, align 1
  %t179 = sext i40 %t178 to i64
  store i64 %t179, ptr %t176, align 8
  call void @"lambda.11"(ptr %m6)
  %t180 = load ptr, ptr %v63, align 8
  %t181 = load i8, ptr %t180, align 1
  %t182 = trunc i8 %t181 to i5
  %t183 = sext i5 %t182 to i32
  %t184 = trunc i32 %t183 to i8
  store i8 %t184, ptr %m7, align 1
  %t185 = getelementptr inbounds i8, ptr %m7, i64 2
  %t186 = load ptr, ptr %v64, align 8
  %t187 = load i16, ptr %t186, align 1
  %t188 = trunc i16 %t187 to i9
  %t189 = sext i9 %t188 to i32
  %t190 = trunc i32 %t189 to i16
  store i16 %t190, ptr %t185, align 2
  %t191 = getelementptr inbounds i8, ptr %m7, i64 4
  %t192 = load ptr, ptr %v65, align 8
  %t193 = load i8, ptr %t192, align 1
  %t194 = trunc i8 %t193 to i3
  %t195 = sext i3 %t194 to i8
  store i8 %t195, ptr %t191, align 1
  %t196 = getelementptr inbounds i8, ptr %m7, i64 8
  %t197 = load ptr, ptr %v66, align 8
  %t198 = load i40, ptr %t197, align 1
  %t199 = sext i40 %t198 to i64
  store i64 %t199, ptr %t196, align 8
  call void @"lambda.12"(ptr %m7)
  %t200 = load i32, ptr @"?bad@@3HA", align 4
  ret i32 %t200
}

define internal void @"lambda.14"(ptr %closure) {
L0:
  %v35 = alloca ptr, align 8
  %v36 = alloca ptr, align 8
  %v37 = alloca ptr, align 8
  %v38 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v35, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v36, align 8
  %c2 = getelementptr inbounds i8, ptr %closure, i64 16
  %r2 = load ptr, ptr %c2, align 8
  store ptr %r2, ptr %v37, align 8
  %c3 = getelementptr inbounds i8, ptr %closure, i64 24
  %r3 = load ptr, ptr %c3, align 8
  store ptr %r3, ptr %v38, align 8
  %t0 = load ptr, ptr %v35, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = trunc i8 %t1 to i3
  %t3 = sext i3 %t2 to i32
  %t4 = sub nsw i32 0, 2
  %t5 = icmp eq i32 %t3, %t4
  br i1 %t5, label %L1, label %L2
L1:
  %t6 = load ptr, ptr %v36, align 8
  %t7 = load i8, ptr %t6, align 1
  %t8 = lshr i8 %t7, 3
  %t9 = trunc i8 %t8 to i4
  %t10 = zext i4 %t9 to i32
  %t11 = icmp eq i32 %t10, 9
  br label %L2
L2:
  %t12 = phi i1 [ false, %L0 ], [ %t11, %L1 ]
  br i1 %t12, label %L3, label %L4
L3:
  %t13 = load ptr, ptr %v37, align 8
  %t14 = load i32, ptr %t13, align 4
  %t15 = icmp eq i32 %t14, 5
  br label %L4
L4:
  %t16 = phi i1 [ false, %L2 ], [ %t15, %L3 ]
  br i1 %t16, label %L5, label %L6
L5:
  %t17 = load ptr, ptr %v38, align 8
  %t18 = load i8, ptr %t17, align 1
  %t19 = trunc i8 %t18 to i1
  br label %L6
L6:
  %t20 = phi i1 [ false, %L4 ], [ %t19, %L5 ]
  call void @"?check@@YAX_N@Z"(i1 zeroext %t20)
  ret void
}

define internal void @"lambda.16"(ptr %closure, i32 %a0) {
L0:
  %v35 = alloca ptr, align 8
  %v36 = alloca ptr, align 8
  %v38 = alloca ptr, align 8
  %v39 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v35, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v36, align 8
  %c2 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c2, ptr %v38, align 8
  store i32 %a0, ptr %v39, align 4
  %t0 = load ptr, ptr %v35, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %v39, align 4
  %t3 = add nsw i32 %t1, %t2
  %t4 = sub nsw i32 0, 1
  %t5 = icmp eq i32 %t3, %t4
  br i1 %t5, label %L1, label %L2
L1:
  %t6 = load ptr, ptr %v36, align 8
  %t7 = load i32, ptr %t6, align 4
  %t8 = icmp eq i32 %t7, 9
  br label %L2
L2:
  %t9 = phi i1 [ false, %L0 ], [ %t8, %L1 ]
  br i1 %t9, label %L3, label %L4
L3:
  %t10 = load ptr, ptr %v38, align 8
  %t11 = load i8, ptr %t10, align 1
  %t12 = trunc i8 %t11 to i1
  %t13 = zext i1 %t12 to i32
  %t14 = zext i1 true to i32
  %t15 = icmp eq i32 %t13, %t14
  br label %L4
L4:
  %t16 = phi i1 [ false, %L2 ], [ %t15, %L3 ]
  call void @"?check@@YAX_N@Z"(i1 zeroext %t16)
  ret void
}

define linkonce_odr dso_local void @"??$in_template@H@@YAXH@Z"(i32 %a0) comdat {
L0:
  %m0 = alloca [32 x i8], align 8
  %m1 = alloca [12 x i8], align 4
  %v30 = alloca i32, align 4
  %v33 = alloca [12 x i8], align 4
  %v34 = alloca [12 x i8], align 4
  %v35 = alloca ptr, align 8
  %v36 = alloca ptr, align 8
  %v37 = alloca ptr, align 8
  %v38 = alloca ptr, align 8
  store i32 %a0, ptr %v30, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v33, i8 0, i64 12, i1 false)
  %t0 = sub nsw i32 0, 2
  %t1 = load i32, ptr %v33, align 1
  %t2 = and i32 %t1, -8
  %t3 = and i32 %t0, 7
  %t4 = shl i32 %t3, 0
  %t5 = or i32 %t2, %t4
  store i32 %t5, ptr %v33, align 1
  %t6 = load i32, ptr %v33, align 1
  %t7 = and i32 %t6, -121
  %t8 = and i32 9, 15
  %t9 = shl i32 %t8, 3
  %t10 = or i32 %t7, %t9
  store i32 %t10, ptr %v33, align 1
  %t11 = getelementptr inbounds i8, ptr %v33, i64 4
  store i32 5, ptr %t11, align 4
  %t12 = getelementptr inbounds i8, ptr %v33, i64 8
  %t13 = zext i1 true to i8
  %t14 = load i8, ptr %t12, align 1
  %t15 = and i8 %t14, -2
  %t16 = and i8 %t13, 1
  %t17 = shl i8 %t16, 0
  %t18 = or i8 %t15, %t17
  store i8 %t18, ptr %t12, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v34, ptr align 4 %v33, i64 12, i1 false)
  store ptr %v34, ptr %v35, align 8
  store ptr %v34, ptr %v36, align 8
  %t19 = getelementptr inbounds i8, ptr %v34, i64 4
  store ptr %t19, ptr %v37, align 8
  %t20 = getelementptr inbounds i8, ptr %v34, i64 8
  store ptr %t20, ptr %v38, align 8
  %t21 = load ptr, ptr %v35, align 8
  store ptr %t21, ptr %m0, align 8
  %t22 = getelementptr inbounds i8, ptr %m0, i64 8
  %t23 = load ptr, ptr %v36, align 8
  store ptr %t23, ptr %t22, align 8
  %t24 = getelementptr inbounds i8, ptr %m0, i64 16
  %t25 = load ptr, ptr %v37, align 8
  store ptr %t25, ptr %t24, align 8
  %t26 = getelementptr inbounds i8, ptr %m0, i64 24
  %t27 = load ptr, ptr %v38, align 8
  store ptr %t27, ptr %t26, align 8
  call void @"lambda.14"(ptr %m0)
  %t28 = load ptr, ptr %v35, align 8
  %t29 = load i8, ptr %t28, align 1
  %t30 = trunc i8 %t29 to i3
  %t31 = sext i3 %t30 to i32
  store i32 %t31, ptr %m1, align 4
  %t32 = getelementptr inbounds i8, ptr %m1, i64 4
  %t33 = load ptr, ptr %v36, align 8
  %t34 = load i8, ptr %t33, align 1
  %t35 = lshr i8 %t34, 3
  %t36 = trunc i8 %t35 to i4
  %t37 = zext i4 %t36 to i32
  store i32 %t37, ptr %t32, align 4
  %t38 = getelementptr inbounds i8, ptr %m1, i64 8
  %t39 = load ptr, ptr %v38, align 8
  %t40 = load i8, ptr %t39, align 1
  %t41 = trunc i8 %t40 to i1
  %t42 = zext i1 %t41 to i8
  store i8 %t42, ptr %t38, align 1
  %t43 = load i32, ptr %v30, align 4
  call void @"lambda.16"(ptr %m1, i32 %t43)
  ret void
}

$"??$in_template@H@@YAXH@Z" = comdat any

@_Init_thread_epoch = external thread_local global i32, align 4

declare dso_local void @_Init_thread_header(ptr)

declare dso_local void @_Init_thread_footer(ptr)

declare nonnull ptr @llvm.threadlocal.address.p0(ptr nonnull)

@"static.56.0" = internal global [12 x i8] zeroinitializer, align 4

@"static.56.0.guard" = internal global i32 0, align 4

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

