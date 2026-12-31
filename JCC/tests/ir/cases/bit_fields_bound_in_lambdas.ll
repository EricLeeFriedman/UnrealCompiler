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
  %t1 = trunc i32 %t0 to i8
  %t2 = load i8, ptr %v41, align 1
  %t3 = and i8 %t2, -8
  %t4 = and i8 %t1, 7
  %t5 = shl i8 %t4, 0
  %t6 = or i8 %t3, %t5
  store i8 %t6, ptr %v41, align 1
  %t7 = trunc i32 9 to i8
  %t8 = load i8, ptr %v41, align 1
  %t9 = and i8 %t8, -121
  %t10 = and i8 %t7, 15
  %t11 = shl i8 %t10, 3
  %t12 = or i8 %t9, %t11
  store i8 %t12, ptr %v41, align 1
  %t13 = getelementptr inbounds i8, ptr %v41, i64 4
  store i32 5, ptr %t13, align 4
  %t14 = getelementptr inbounds i8, ptr %v41, i64 8
  %t15 = zext i1 true to i8
  %t16 = load i8, ptr %t14, align 1
  %t17 = and i8 %t16, -2
  %t18 = and i8 %t15, 1
  %t19 = shl i8 %t18, 0
  %t20 = or i8 %t17, %t19
  store i8 %t20, ptr %t14, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v42, ptr align 4 %v41, i64 12, i1 false)
  store ptr %v42, ptr %v43, align 8
  store ptr %v42, ptr %v44, align 8
  %t21 = getelementptr inbounds i8, ptr %v42, i64 4
  store ptr %t21, ptr %v45, align 8
  %t22 = getelementptr inbounds i8, ptr %v42, i64 8
  store ptr %t22, ptr %v46, align 8
  %t23 = load ptr, ptr %v43, align 8
  store ptr %t23, ptr %m0, align 8
  %t24 = getelementptr inbounds i8, ptr %m0, i64 8
  %t25 = load ptr, ptr %v44, align 8
  store ptr %t25, ptr %t24, align 8
  %t26 = getelementptr inbounds i8, ptr %m0, i64 16
  %t27 = load ptr, ptr %v46, align 8
  store ptr %t27, ptr %t26, align 8
  call void @"lambda.1"(ptr %m0)
  %t28 = load ptr, ptr %v43, align 8
  store ptr %t28, ptr %m1, align 8
  %t29 = getelementptr inbounds i8, ptr %m1, i64 8
  %t30 = load ptr, ptr %v44, align 8
  store ptr %t30, ptr %t29, align 8
  call void @"lambda.5"(ptr %m1, i32 1)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v48, ptr align 4 %v41, i64 12, i1 false)
  store ptr %v48, ptr %v49, align 8
  store ptr %v48, ptr %v50, align 8
  %t31 = getelementptr inbounds i8, ptr %v48, i64 4
  store ptr %t31, ptr %v51, align 8
  %t32 = getelementptr inbounds i8, ptr %v48, i64 8
  store ptr %t32, ptr %v52, align 8
  %t33 = load ptr, ptr %v49, align 8
  %t34 = load i8, ptr %t33, align 1
  %t35 = trunc i8 %t34 to i3
  %t36 = sext i3 %t35 to i32
  store i32 %t36, ptr %m2, align 4
  %t37 = getelementptr inbounds i8, ptr %m2, i64 4
  %t38 = load ptr, ptr %v50, align 8
  %t39 = load i8, ptr %t38, align 1
  %t40 = lshr i8 %t39, 3
  %t41 = trunc i8 %t40 to i4
  %t42 = zext i4 %t41 to i32
  store i32 %t42, ptr %t37, align 4
  %t43 = getelementptr inbounds i8, ptr %m2, i64 8
  %t44 = load ptr, ptr %v52, align 8
  %t45 = load i8, ptr %t44, align 1
  %t46 = trunc i8 %t45 to i1
  %t47 = zext i1 %t46 to i8
  store i8 %t47, ptr %t43, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v53, ptr align 4 %m2, i64 12, i1 false)
  %t48 = call i32 @"lambda.0"(ptr %v53)
  %t49 = sub nsw i32 0, 2
  %t50 = icmp eq i32 %t48, %t49
  br i1 %t50, label %L1, label %L2
L1:
  %t51 = call i32 @"lambda.0"(ptr %v53)
  %t52 = icmp eq i32 %t51, 100
  br label %L2
L2:
  %t53 = phi i1 [ false, %L0 ], [ %t52, %L1 ]
  call void @"?check@@YAX_N@Z"(i1 zeroext %t53)
  %t54 = load ptr, ptr %v49, align 8
  %t55 = load i8, ptr %t54, align 1
  %t56 = trunc i8 %t55 to i3
  %t57 = sext i3 %t56 to i32
  %t58 = sub nsw i32 0, 2
  %t59 = icmp eq i32 %t57, %t58
  br i1 %t59, label %L3, label %L4
L3:
  %t60 = load ptr, ptr %v50, align 8
  %t61 = load i8, ptr %t60, align 1
  %t62 = lshr i8 %t61, 3
  %t63 = trunc i8 %t62 to i4
  %t64 = zext i4 %t63 to i32
  %t65 = icmp eq i32 %t64, 9
  br label %L4
L4:
  %t66 = phi i1 [ false, %L2 ], [ %t65, %L3 ]
  br i1 %t66, label %L5, label %L6
L5:
  %t67 = load ptr, ptr %v52, align 8
  %t68 = load i8, ptr %t67, align 1
  %t69 = trunc i8 %t68 to i1
  br label %L6
L6:
  %t70 = phi i1 [ false, %L4 ], [ %t69, %L5 ]
  call void @"?check@@YAX_N@Z"(i1 zeroext %t70)
  %t71 = load ptr, ptr %v50, align 8
  %t72 = load i8, ptr %t71, align 1
  %t73 = lshr i8 %t72, 3
  %t74 = trunc i8 %t73 to i4
  %t75 = zext i4 %t74 to i32
  store i32 %t75, ptr %m3, align 4
  %t76 = getelementptr inbounds i8, ptr %m3, i64 4
  %t77 = load ptr, ptr %v49, align 8
  %t78 = load i8, ptr %t77, align 1
  %t79 = trunc i8 %t78 to i3
  %t80 = sext i3 %t79 to i32
  store i32 %t80, ptr %t76, align 4
  %t81 = getelementptr inbounds i8, ptr %m3, i64 8
  %t82 = load ptr, ptr %v51, align 8
  store ptr %t82, ptr %t81, align 8
  call void @"lambda.7"(ptr %m3)
  %t83 = load ptr, ptr %v51, align 8
  %t84 = load i32, ptr %t83, align 4
  %t85 = icmp eq i32 %t84, 6
  call void @"?check@@YAX_N@Z"(i1 zeroext %t85)
  %t86 = load atomic i32, ptr @"static.56.0.guard" unordered, align 4
  %t87 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t88 = load i32, ptr %t87, align 4
  %t89 = icmp sgt i32 %t86, %t88
  br i1 %t89, label %L7, label %L9, !prof !{!"branch_weights", i32 1, i32 2000}
L7:
  call void @_Init_thread_header(ptr @"static.56.0.guard")
  %t90 = load atomic i32, ptr @"static.56.0.guard" unordered, align 4
  %t91 = icmp eq i32 %t90, -1
  br i1 %t91, label %L8, label %L9
L8:
  %v56 = getelementptr inbounds i8, ptr @"static.56.0", i64 0
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v56, ptr align 4 %v41, i64 12, i1 false)
  call void @_Init_thread_footer(ptr @"static.56.0.guard")
  br label %L9
L9:
  store ptr @"static.56.0", ptr %v57, align 8
  store ptr @"static.56.0", ptr %v58, align 8
  %t92 = getelementptr inbounds i8, ptr @"static.56.0", i64 4
  store ptr %t92, ptr %v59, align 8
  %t93 = getelementptr inbounds i8, ptr @"static.56.0", i64 8
  store ptr %t93, ptr %v60, align 8
  %t94 = load ptr, ptr %v57, align 8
  store ptr %t94, ptr %m4, align 8
  %t95 = getelementptr inbounds i8, ptr %m4, i64 8
  %t96 = load ptr, ptr %v58, align 8
  store ptr %t96, ptr %t95, align 8
  %t97 = getelementptr inbounds i8, ptr %m4, i64 16
  %t98 = load ptr, ptr %v60, align 8
  store ptr %t98, ptr %t97, align 8
  call void @"lambda.8"(ptr %m4)
  %t99 = load ptr, ptr %v57, align 8
  %t100 = load i8, ptr %t99, align 1
  %t101 = trunc i8 %t100 to i3
  %t102 = sext i3 %t101 to i32
  %t103 = icmp eq i32 %t102, 1
  br i1 %t103, label %L10, label %L11
L10:
  %t104 = load ptr, ptr %v58, align 8
  %t105 = load i8, ptr %t104, align 1
  %t106 = lshr i8 %t105, 3
  %t107 = trunc i8 %t106 to i4
  %t108 = zext i4 %t107 to i32
  %t109 = icmp eq i32 %t108, 12
  br label %L11
L11:
  %t110 = phi i1 [ false, %L9 ], [ %t109, %L10 ]
  br i1 %t110, label %L12, label %L13
L12:
  %t111 = load ptr, ptr %v59, align 8
  %t112 = load i32, ptr %t111, align 4
  %t113 = icmp eq i32 %t112, 5
  br label %L13
L13:
  %t114 = phi i1 [ false, %L11 ], [ %t113, %L12 ]
  br i1 %t114, label %L14, label %L15
L14:
  %t115 = load ptr, ptr %v60, align 8
  %t116 = load i8, ptr %t115, align 1
  %t117 = trunc i8 %t116 to i1
  %t118 = xor i1 %t117, true
  br label %L15
L15:
  %t119 = phi i1 [ false, %L13 ], [ %t118, %L14 ]
  call void @"?check@@YAX_N@Z"(i1 zeroext %t119)
  %t120 = load ptr, ptr %v57, align 8
  %t121 = load i8, ptr %t120, align 1
  %t122 = trunc i8 %t121 to i3
  %t123 = sext i3 %t122 to i32
  store i32 %t123, ptr %m5, align 4
  %t124 = getelementptr inbounds i8, ptr %m5, i64 4
  %t125 = load ptr, ptr %v58, align 8
  %t126 = load i8, ptr %t125, align 1
  %t127 = lshr i8 %t126, 3
  %t128 = trunc i8 %t127 to i4
  %t129 = zext i4 %t128 to i32
  store i32 %t129, ptr %t124, align 4
  call void @"lambda.10"(ptr %m5, i32 0)
  call void @"??$in_template@H@@YAXH@Z"(i32 1)
  call void @llvm.memset.p0.i64(ptr align 8 %v62, i8 0, i64 16, i1 false)
  %t130 = sub nsw i32 0, 7
  %t131 = trunc i32 %t130 to i8
  %t132 = load i8, ptr %v62, align 1
  %t133 = and i8 %t132, -32
  %t134 = and i8 %t131, 31
  %t135 = shl i8 %t134, 0
  %t136 = or i8 %t133, %t135
  store i8 %t136, ptr %v62, align 1
  %t137 = getelementptr inbounds i8, ptr %v62, i64 2
  %t138 = trunc i32 200 to i16
  %t139 = load i16, ptr %t137, align 1
  %t140 = and i16 %t139, -512
  %t141 = and i16 %t138, 511
  %t142 = shl i16 %t141, 0
  %t143 = or i16 %t140, %t142
  store i16 %t143, ptr %t137, align 1
  %t144 = getelementptr inbounds i8, ptr %v62, i64 4
  %t145 = load i8, ptr %t144, align 1
  %t146 = and i8 %t145, -8
  %t147 = and i8 2, 7
  %t148 = shl i8 %t147, 0
  %t149 = or i8 %t146, %t148
  store i8 %t149, ptr %t144, align 1
  %t150 = getelementptr inbounds i8, ptr %v62, i64 8
  %t151 = sext i32 38 to i64
  %t152 = shl i64 1, %t151
  %t153 = sub nsw i64 0, %t152
  %t154 = trunc i64 %t153 to i40
  %t155 = load i40, ptr %t150, align 1
  %t156 = and i40 %t155, -1099511627776
  %t157 = and i40 %t154, 1099511627775
  %t158 = shl i40 %t157, 0
  %t159 = or i40 %t156, %t158
  store i40 %t159, ptr %t150, align 1
  store ptr %v62, ptr %v63, align 8
  %t160 = getelementptr inbounds i8, ptr %v62, i64 2
  store ptr %t160, ptr %v64, align 8
  %t161 = getelementptr inbounds i8, ptr %v62, i64 4
  store ptr %t161, ptr %v65, align 8
  %t162 = getelementptr inbounds i8, ptr %v62, i64 8
  store ptr %t162, ptr %v66, align 8
  %t163 = load ptr, ptr %v63, align 8
  %t164 = load i8, ptr %t163, align 1
  %t165 = trunc i8 %t164 to i5
  %t166 = sext i5 %t165 to i32
  %t167 = trunc i32 %t166 to i8
  store i8 %t167, ptr %m6, align 1
  %t168 = getelementptr inbounds i8, ptr %m6, i64 2
  %t169 = load ptr, ptr %v64, align 8
  %t170 = load i16, ptr %t169, align 1
  %t171 = trunc i16 %t170 to i9
  %t172 = sext i9 %t171 to i32
  %t173 = trunc i32 %t172 to i16
  store i16 %t173, ptr %t168, align 2
  %t174 = getelementptr inbounds i8, ptr %m6, i64 4
  %t175 = load ptr, ptr %v65, align 8
  %t176 = load i8, ptr %t175, align 1
  %t177 = trunc i8 %t176 to i3
  %t178 = sext i3 %t177 to i8
  store i8 %t178, ptr %t174, align 1
  %t179 = getelementptr inbounds i8, ptr %m6, i64 8
  %t180 = load ptr, ptr %v66, align 8
  %t181 = load i40, ptr %t180, align 1
  %t182 = sext i40 %t181 to i64
  store i64 %t182, ptr %t179, align 8
  call void @"lambda.11"(ptr %m6)
  %t183 = load ptr, ptr %v63, align 8
  %t184 = load i8, ptr %t183, align 1
  %t185 = trunc i8 %t184 to i5
  %t186 = sext i5 %t185 to i32
  %t187 = trunc i32 %t186 to i8
  store i8 %t187, ptr %m7, align 1
  %t188 = getelementptr inbounds i8, ptr %m7, i64 2
  %t189 = load ptr, ptr %v64, align 8
  %t190 = load i16, ptr %t189, align 1
  %t191 = trunc i16 %t190 to i9
  %t192 = sext i9 %t191 to i32
  %t193 = trunc i32 %t192 to i16
  store i16 %t193, ptr %t188, align 2
  %t194 = getelementptr inbounds i8, ptr %m7, i64 4
  %t195 = load ptr, ptr %v65, align 8
  %t196 = load i8, ptr %t195, align 1
  %t197 = trunc i8 %t196 to i3
  %t198 = sext i3 %t197 to i8
  store i8 %t198, ptr %t194, align 1
  %t199 = getelementptr inbounds i8, ptr %m7, i64 8
  %t200 = load ptr, ptr %v66, align 8
  %t201 = load i40, ptr %t200, align 1
  %t202 = sext i40 %t201 to i64
  store i64 %t202, ptr %t199, align 8
  call void @"lambda.12"(ptr %m7)
  %t203 = load i32, ptr @"?bad@@3HA", align 4
  ret i32 %t203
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
  %t1 = trunc i32 %t0 to i8
  %t2 = load i8, ptr %v33, align 1
  %t3 = and i8 %t2, -8
  %t4 = and i8 %t1, 7
  %t5 = shl i8 %t4, 0
  %t6 = or i8 %t3, %t5
  store i8 %t6, ptr %v33, align 1
  %t7 = trunc i32 9 to i8
  %t8 = load i8, ptr %v33, align 1
  %t9 = and i8 %t8, -121
  %t10 = and i8 %t7, 15
  %t11 = shl i8 %t10, 3
  %t12 = or i8 %t9, %t11
  store i8 %t12, ptr %v33, align 1
  %t13 = getelementptr inbounds i8, ptr %v33, i64 4
  store i32 5, ptr %t13, align 4
  %t14 = getelementptr inbounds i8, ptr %v33, i64 8
  %t15 = zext i1 true to i8
  %t16 = load i8, ptr %t14, align 1
  %t17 = and i8 %t16, -2
  %t18 = and i8 %t15, 1
  %t19 = shl i8 %t18, 0
  %t20 = or i8 %t17, %t19
  store i8 %t20, ptr %t14, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v34, ptr align 4 %v33, i64 12, i1 false)
  store ptr %v34, ptr %v35, align 8
  store ptr %v34, ptr %v36, align 8
  %t21 = getelementptr inbounds i8, ptr %v34, i64 4
  store ptr %t21, ptr %v37, align 8
  %t22 = getelementptr inbounds i8, ptr %v34, i64 8
  store ptr %t22, ptr %v38, align 8
  %t23 = load ptr, ptr %v35, align 8
  store ptr %t23, ptr %m0, align 8
  %t24 = getelementptr inbounds i8, ptr %m0, i64 8
  %t25 = load ptr, ptr %v36, align 8
  store ptr %t25, ptr %t24, align 8
  %t26 = getelementptr inbounds i8, ptr %m0, i64 16
  %t27 = load ptr, ptr %v37, align 8
  store ptr %t27, ptr %t26, align 8
  %t28 = getelementptr inbounds i8, ptr %m0, i64 24
  %t29 = load ptr, ptr %v38, align 8
  store ptr %t29, ptr %t28, align 8
  call void @"lambda.14"(ptr %m0)
  %t30 = load ptr, ptr %v35, align 8
  %t31 = load i8, ptr %t30, align 1
  %t32 = trunc i8 %t31 to i3
  %t33 = sext i3 %t32 to i32
  store i32 %t33, ptr %m1, align 4
  %t34 = getelementptr inbounds i8, ptr %m1, i64 4
  %t35 = load ptr, ptr %v36, align 8
  %t36 = load i8, ptr %t35, align 1
  %t37 = lshr i8 %t36, 3
  %t38 = trunc i8 %t37 to i4
  %t39 = zext i4 %t38 to i32
  store i32 %t39, ptr %t34, align 4
  %t40 = getelementptr inbounds i8, ptr %m1, i64 8
  %t41 = load ptr, ptr %v38, align 8
  %t42 = load i8, ptr %t41, align 1
  %t43 = trunc i8 %t42 to i1
  %t44 = zext i1 %t43 to i8
  store i8 %t44, ptr %t40, align 1
  %t45 = load i32, ptr %v30, align 4
  call void @"lambda.16"(ptr %m1, i32 %t45)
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

