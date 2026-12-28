target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?Log@@3PAHA" = internal global [64 x i32] zeroinitializer, align 16

@"?N@@3HA" = internal global i32 0, align 4

@"?G1@@3PEQMI@@HEQ1@" = internal global [4 x i8] c"\08\00\00\00", align 4

@"?G2@@3PERMI@@HER1@" = internal global i32 4294967295, align 4

@"?G5@@3PEQMI@@HEQ1@" = internal global i32 4294967295, align 4

@"?G6@@3PEQMI@@HEQ1@" = internal global i32 4294967295, align 4

@"?T@@3QBPEQMI@@HB" = internal constant [12 x i8] c"\00\00\00\00\04\00\00\00\0C\00\00\00", align 4

define dso_local i32 @"?pick@@YAPEQMI@@HH@Z"(i32 %a0) {
L0:
  %v36 = alloca i32, align 4
  %v38 = alloca i32, align 4
  store i32 %a0, ptr %v36, align 4
  %t0 = load i32, ptr %v36, align 4
  %t1 = icmp ne i32 %t0, 0
  br i1 %t1, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t2 = phi i32 [ 4, %L1 ], [ -1, %L2 ]
  store i32 %t2, ptr %v38, align 4
  %t3 = load i32, ptr %v38, align 4
  %t4 = icmp eq i32 %t3, -1
  %t5 = add i32 %t3, 4
  %t6 = select i1 %t4, i32 -1, i32 %t5
  ret i32 %t6
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v40 = alloca [16 x i8], align 4
  %v41 = alloca i32, align 4
  %v42 = alloca i32, align 4
  %v43 = alloca ptr, align 8
  %v44 = alloca i32, align 4
  %t0 = getelementptr inbounds i8, ptr %v40, i64 4
  store i32 3, ptr %v40, align 4
  %t1 = getelementptr inbounds i8, ptr %v40, i64 4
  store i32 7, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v40, i64 8
  store i32 9, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %v40, i64 12
  store i32 11, ptr %t3, align 4
  %t4 = icmp eq i32 0, -1
  %t5 = add i32 0, 4
  %t6 = select i1 %t4, i32 -1, i32 %t5
  store i32 %t6, ptr %v41, align 4
  %t7 = load i32, ptr %v41, align 4
  %t8 = icmp eq i32 %t7, -1
  %t9 = add i32 %t7, -4
  %t10 = select i1 %t8, i32 -1, i32 %t9
  store i32 %t10, ptr %v42, align 4
  %t11 = getelementptr inbounds i8, ptr %v40, i64 4
  store ptr %t11, ptr %v43, align 8
  %t12 = load i32, ptr %v41, align 4
  %t13 = sext i32 %t12 to i64
  %t14 = getelementptr inbounds i8, ptr %v40, i64 %t13
  %t15 = load i32, ptr %t14, align 4
  call void @"?put@@YAXH@Z"(i32 %t15)
  %t16 = load i32, ptr @"?G1@@3PEQMI@@HEQ1@", align 4
  %t17 = sext i32 %t16 to i64
  %t18 = getelementptr inbounds i8, ptr %v40, i64 %t17
  %t19 = load i32, ptr %t18, align 4
  call void @"?put@@YAXH@Z"(i32 %t19)
  %t20 = load ptr, ptr %v43, align 8
  %t21 = load i32, ptr %v42, align 4
  %t22 = sext i32 %t21 to i64
  %t23 = getelementptr inbounds i8, ptr %t20, i64 %t22
  %t24 = load i32, ptr %t23, align 4
  call void @"?put@@YAXH@Z"(i32 %t24)
  %t25 = load i32, ptr @"?G2@@3PERMI@@HER1@", align 4
  %t26 = icmp ne i32 %t25, -1
  br i1 %t26, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t27 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  call void @"?put@@YAXH@Z"(i32 %t27)
  %t28 = load i32, ptr @"?G5@@3PEQMI@@HEQ1@", align 4
  %t29 = icmp ne i32 %t28, -1
  br i1 %t29, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t30 = phi i32 [ 1, %L4 ], [ 0, %L5 ]
  call void @"?put@@YAXH@Z"(i32 %t30)
  %t31 = load i32, ptr @"?G6@@3PEQMI@@HEQ1@", align 4
  %t32 = icmp ne i32 %t31, -1
  br i1 %t32, label %L7, label %L8
L7:
  br label %L9
L8:
  br label %L9
L9:
  %t33 = phi i32 [ 1, %L7 ], [ 0, %L8 ]
  call void @"?put@@YAXH@Z"(i32 %t33)
  store i32 0, ptr %v44, align 4
  br label %L10
L10:
  %t34 = load i32, ptr %v44, align 4
  %t35 = icmp slt i32 %t34, 3
  br i1 %t35, label %L11, label %L13
L11:
  %t36 = load i32, ptr %v44, align 4
  %t37 = sext i32 %t36 to i64
  %t38 = mul i64 %t37, 4
  %t39 = getelementptr inbounds i8, ptr @"?T@@3QBPEQMI@@HB", i64 %t38
  %t40 = load i32, ptr %t39, align 4
  %t41 = sext i32 %t40 to i64
  %t42 = getelementptr inbounds i8, ptr %v40, i64 %t41
  %t43 = load i32, ptr %t42, align 4
  call void @"?put@@YAXH@Z"(i32 %t43)
  br label %L12
L12:
  %t44 = load i32, ptr %v44, align 4
  %t45 = add nsw i32 %t44, 1
  store i32 %t45, ptr %v44, align 4
  br label %L10
L13:
  %t46 = call i32 @"?pick@@YAPEQMI@@HH@Z"(i32 0)
  %t47 = icmp ne i32 %t46, -1
  br i1 %t47, label %L14, label %L15
L14:
  br label %L16
L15:
  br label %L16
L16:
  %t48 = phi i32 [ 1, %L14 ], [ 0, %L15 ]
  call void @"?put@@YAXH@Z"(i32 %t48)
  %t49 = call i32 @"?pick@@YAPEQMI@@HH@Z"(i32 1)
  %t50 = sext i32 %t49 to i64
  %t51 = getelementptr inbounds i8, ptr %v40, i64 %t50
  %t52 = load i32, ptr %t51, align 4
  call void @"?put@@YAXH@Z"(i32 %t52)
  %t53 = call i32 @"?digest@@YAHXZ"()
  ret i32 %t53
}

define internal void @"?put@@YAXH@Z"(i32 %a0) {
L0:
  %v13 = alloca i32, align 4
  store i32 %a0, ptr %v13, align 4
  %t0 = load i32, ptr @"?N@@3HA", align 4
  %t1 = icmp slt i32 %t0, 64
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load i32, ptr %v13, align 4
  %t3 = load i32, ptr @"?N@@3HA", align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr @"?N@@3HA", align 4
  %t5 = sext i32 %t3 to i64
  %t6 = mul i64 %t5, 4
  %t7 = getelementptr inbounds i8, ptr @"?Log@@3PAHA", i64 %t6
  store i32 %t2, ptr %t7, align 4
  br label %L2
L2:
  ret void
}

define internal i32 @"?digest@@YAHXZ"() {
L0:
  %v16 = alloca i32, align 4
  %v17 = alloca i32, align 4
  store i32 0, ptr %v16, align 4
  store i32 0, ptr %v17, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v17, align 4
  %t1 = load i32, ptr @"?N@@3HA", align 4
  %t2 = icmp slt i32 %t0, %t1
  br i1 %t2, label %L2, label %L4
L2:
  %t3 = load i32, ptr %v16, align 4
  %t4 = mul nsw i32 %t3, 31
  %t5 = load i32, ptr %v17, align 4
  %t6 = sext i32 %t5 to i64
  %t7 = mul i64 %t6, 4
  %t8 = getelementptr inbounds i8, ptr @"?Log@@3PAHA", i64 %t7
  %t9 = load i32, ptr %t8, align 4
  %t10 = add nsw i32 %t4, %t9
  store i32 %t10, ptr %v16, align 4
  br label %L3
L3:
  %t11 = load i32, ptr %v17, align 4
  %t12 = add nsw i32 %t11, 1
  store i32 %t12, ptr %v17, align 4
  br label %L1
L4:
  %t13 = load i32, ptr %v16, align 4
  %t14 = load i32, ptr @"?N@@3HA", align 4
  %t15 = xor i32 %t13, %t14
  ret i32 %t15
}

