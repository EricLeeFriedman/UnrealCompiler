target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?line_here@@YAHXZ"() {
L0:
  %t0 = sub nsw i32 4, 4
  ret i32 %t0
}

define dso_local i32 @"?in_macro@@YAHXZ"() {
L0:
  %v20 = alloca [16 x i8], align 8
  %t0 = call ptr @"??0Rec@@QEAA@PEBDH@Z"(ptr %v20, ptr @.str.0, i32 5)
  %t1 = getelementptr inbounds i8, ptr %v20, i64 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = sub nsw i32 %t2, 5
  ret i32 %t3
}

define dso_local i32 @"?file_len@@YAHXZ"() {
L0:
  %v22 = alloca ptr, align 8
  %v23 = alloca ptr, align 8
  %v24 = alloca i32, align 4
  store ptr @.str.1, ptr %v22, align 8
  store ptr @.str.2, ptr %v23, align 8
  store i32 0, ptr %v24, align 4
  br label %L1
L1:
  %t0 = load ptr, ptr %v22, align 8
  %t1 = load i32, ptr %v24, align 4
  %t2 = sext i32 %t1 to i64
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load i8, ptr %t3, align 1
  %t5 = sext i8 %t4 to i32
  %t6 = icmp ne i32 %t5, 0
  br i1 %t6, label %L4, label %L5
L4:
  %t7 = load ptr, ptr %v22, align 8
  %t8 = load i32, ptr %v24, align 4
  %t9 = sext i32 %t8 to i64
  %t10 = getelementptr inbounds i8, ptr %t7, i64 %t9
  %t11 = load i8, ptr %t10, align 1
  %t12 = load ptr, ptr %v23, align 8
  %t13 = load i32, ptr %v24, align 4
  %t14 = sext i32 %t13 to i64
  %t15 = getelementptr inbounds i8, ptr %t12, i64 %t14
  %t16 = load i8, ptr %t15, align 1
  %t17 = sext i8 %t11 to i32
  %t18 = sext i8 %t16 to i32
  %t19 = icmp eq i32 %t17, %t18
  br label %L5
L5:
  %t20 = phi i1 [ false, %L1 ], [ %t19, %L4 ]
  br i1 %t20, label %L2, label %L3
L2:
  %t21 = load i32, ptr %v24, align 4
  %t22 = add nsw i32 %t21, 1
  store i32 %t22, ptr %v24, align 4
  br label %L1
L3:
  %t23 = load ptr, ptr %v22, align 8
  %t24 = load i32, ptr %v24, align 4
  %t25 = sext i32 %t24 to i64
  %t26 = getelementptr inbounds i8, ptr %t23, i64 %t25
  %t27 = load i8, ptr %t26, align 1
  %t28 = load ptr, ptr %v23, align 8
  %t29 = load i32, ptr %v24, align 4
  %t30 = sext i32 %t29 to i64
  %t31 = getelementptr inbounds i8, ptr %t28, i64 %t30
  %t32 = load i8, ptr %t31, align 1
  %t33 = sext i8 %t27 to i32
  %t34 = sext i8 %t32 to i32
  %t35 = icmp eq i32 %t33, %t34
  br i1 %t35, label %L6, label %L7
L6:
  %t36 = load i32, ptr %v24, align 4
  %t37 = icmp sgt i32 %t36, 0
  %t38 = zext i1 %t37 to i32
  br label %L8
L7:
  %t39 = sub nsw i32 0, 1
  br label %L8
L8:
  %t40 = phi i32 [ %t38, %L6 ], [ %t39, %L7 ]
  ret i32 %t40
}

define internal zeroext i1 @"lambda.0"(ptr %closure) {
L0:
  %t0 = load atomic i32, ptr @"static.27.0.guard" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3
L1:
  call void @_Init_thread_header(ptr @"static.27.0.guard")
  %t4 = load atomic i32, ptr @"static.27.0.guard" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v27 = getelementptr inbounds i8, ptr @"static.27.0", i64 0
  %t6 = call ptr @"??0Rec@@QEAA@PEBDH@Z"(ptr %v27, ptr @.str.3, i32 7)
  call void @_Init_thread_footer(ptr @"static.27.0.guard")
  br label %L3
L3:
  %t7 = getelementptr inbounds i8, ptr @"static.27.0", i64 8
  %t8 = load i32, ptr %t7, align 4
  %t9 = icmp eq i32 %t8, 7
  br i1 %t9, label %L4, label %L5
L4:
  %t10 = load ptr, ptr @"static.27.0", align 8
  %t11 = sext i32 0 to i64
  %t12 = getelementptr inbounds i8, ptr %t10, i64 %t11
  %t13 = load i8, ptr %t12, align 1
  %t14 = sext i8 %t13 to i32
  %t15 = icmp ne i32 %t14, 0
  br label %L5
L5:
  %t16 = phi i1 [ false, %L3 ], [ %t15, %L4 ]
  ret i1 %t16
}

define dso_local zeroext i1 @"?lam@@YA_NH@Z"(i32 %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v25 = alloca i32, align 4
  store i32 %a0, ptr %v25, align 4
  %t0 = load i32, ptr %v25, align 4
  %t1 = icmp ne i32 %t0, 0
  br i1 %t1, label %L2, label %L1
L1:
  %t2 = call zeroext i1 @"lambda.0"(ptr %m0)
  br label %L2
L2:
  %t3 = phi i1 [ true, %L0 ], [ %t2, %L1 ]
  ret i1 %t3
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?line_here@@YAHXZ"()
  %t1 = call i32 @"?in_macro@@YAHXZ"()
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"?file_len@@YAHXZ"()
  %t5 = mul nsw i32 %t4, 100
  %t6 = add nsw i32 %t3, %t5
  %t7 = call zeroext i1 @"?lam@@YA_NH@Z"(i32 0)
  %t8 = zext i1 %t7 to i32
  %t9 = mul nsw i32 %t8, 1000
  %t10 = add nsw i32 %t6, %t9
  %t11 = call zeroext i1 @"?lam@@YA_NH@Z"(i32 1)
  %t12 = zext i1 %t11 to i32
  %t13 = mul nsw i32 %t12, 10000
  %t14 = add nsw i32 %t10, %t13
  ret i32 %t14
}

define linkonce_odr dso_local ptr @"??0Rec@@QEAA@PEBDH@Z"(ptr %this, ptr %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v15 = alloca ptr, align 8
  %v16 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v15, align 8
  store i32 %a1, ptr %v16, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v15, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = load i32, ptr %v16, align 4
  store i32 %t4, ptr %t3, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Rec@@QEAA@PEBDH@Z" = comdat any

@_Init_thread_epoch = external thread_local global i32, align 4

declare dso_local void @_Init_thread_header(ptr)

declare dso_local void @_Init_thread_footer(ptr)

declare nonnull ptr @llvm.threadlocal.address.p0(ptr nonnull)

@.str.0 = private unnamed_addr constant [9 x i8] c"main.cpp\00", align 1

@.str.1 = private unnamed_addr constant [9 x i8] c"main.cpp\00", align 1

@.str.2 = private unnamed_addr constant [9 x i8] c"main.cpp\00", align 1

@.str.3 = private unnamed_addr constant [9 x i8] c"main.cpp\00", align 1

@"static.27.0" = internal global [16 x i8] zeroinitializer, align 8

@"static.27.0.guard" = internal global i32 0, align 4

