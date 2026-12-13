target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"global.init.0"() {
L0:
  call void @llvm.memset.p0.i64(ptr align 8 @"?current@@3UStatus@?A0x7FC3D3CA@@A", i8 0, i64 32, i1 false)
  store i32 0, ptr @"?current@@3UStatus@?A0x7FC3D3CA@@A", align 4
  %t0 = getelementptr inbounds i8, ptr @"?current@@3UStatus@?A0x7FC3D3CA@@A", i64 4
  call void @llvm.memset.p0.i64(ptr align 1 %t0, i8 0, i64 16, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t0, ptr align 1 @.str.0, i64 3, i1 false)
  %t1 = getelementptr inbounds i8, ptr @"?current@@3UStatus@?A0x7FC3D3CA@@A", i64 24
  store ptr null, ptr %t1, align 8
  ret void
}

@"?current@@3UStatus@?A0x7FC3D3CA@@A" = internal global [32 x i8] zeroinitializer, align 8

define internal void @"global.init.1"() {
L0:
  call void @llvm.memset.p0.i64(ptr align 8 @"?other@@3UStatus@?A0x7FC3D3CA@@A", i8 0, i64 32, i1 false)
  store i32 1, ptr @"?other@@3UStatus@?A0x7FC3D3CA@@A", align 4
  %t0 = getelementptr inbounds i8, ptr @"?other@@3UStatus@?A0x7FC3D3CA@@A", i64 4
  call void @llvm.memset.p0.i64(ptr align 1 %t0, i8 0, i64 16, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t0, ptr align 1 @.str.1, i64 3, i1 false)
  %t1 = getelementptr inbounds i8, ptr @"?other@@3UStatus@?A0x7FC3D3CA@@A", i64 24
  store ptr null, ptr %t1, align 8
  ret void
}

@"?other@@3UStatus@?A0x7FC3D3CA@@A" = internal global [32 x i8] zeroinitializer, align 8

define dso_local i32 @"?sum@@YAHPEBDH@Z"(ptr %a0, i32 %a1) {
L0:
  %v29 = alloca ptr, align 8
  %v30 = alloca i32, align 4
  %v32 = alloca i32, align 4
  %v33 = alloca i32, align 4
  store ptr %a0, ptr %v29, align 8
  store i32 %a1, ptr %v30, align 4
  store i32 0, ptr %v32, align 4
  store i32 0, ptr %v33, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v33, align 4
  %t1 = load i32, ptr %v30, align 4
  %t2 = icmp slt i32 %t0, %t1
  br i1 %t2, label %L2, label %L4
L2:
  %t3 = load i32, ptr %v32, align 4
  %t4 = mul nsw i32 %t3, 3
  %t5 = load ptr, ptr %v29, align 8
  %t6 = load i32, ptr %v33, align 4
  %t7 = sext i32 %t6 to i64
  %t8 = getelementptr inbounds i8, ptr %t5, i64 %t7
  %t9 = load i8, ptr %t8, align 1
  %t10 = sext i8 %t9 to i32
  %t11 = add nsw i32 %t4, %t10
  store i32 %t11, ptr %v32, align 4
  br label %L3
L3:
  %t12 = load i32, ptr %v33, align 4
  %t13 = add nsw i32 %t12, 1
  store i32 %t13, ptr %v33, align 4
  br label %L1
L4:
  %t14 = load i32, ptr %v32, align 4
  ret i32 %t14
}

define dso_local i32 @"?local@@YAHH@Z"(i32 %a0) {
L0:
  %v34 = alloca i32, align 4
  %v36 = alloca [32 x i8], align 8
  %v37 = alloca [14 x i8], align 2
  %v38 = alloca [8 x i8], align 4
  store i32 %a0, ptr %v34, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v36, i8 0, i64 32, i1 false)
  %t0 = load i32, ptr %v34, align 4
  store i32 %t0, ptr %v36, align 4
  %t1 = getelementptr inbounds i8, ptr %v36, i64 4
  call void @llvm.memset.p0.i64(ptr align 1 %t1, i8 0, i64 16, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t1, ptr align 1 @.str.2, i64 6, i1 false)
  call void @llvm.memset.p0.i64(ptr align 2 %v37, i8 0, i64 14, i1 false)
  call void @llvm.memset.p0.i64(ptr align 2 %v37, i8 0, i64 12, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 2 %v37, ptr align 2 @.str.3, i64 8, i1 false)
  %t2 = getelementptr inbounds i8, ptr %v37, i64 12
  %t3 = trunc i32 7 to i16
  store i16 %t3, ptr %t2, align 2
  call void @llvm.memset.p0.i64(ptr align 4 %v38, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 1 %v38, i8 0, i64 3, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v38, ptr align 1 @.str.4, i64 3, i1 false)
  %t4 = getelementptr inbounds i8, ptr %v38, i64 4
  store i32 9, ptr %t4, align 4
  %t5 = getelementptr inbounds i8, ptr %v36, i64 4
  %t6 = call i32 @"?sum@@YAHPEBDH@Z"(ptr %t5, i32 16)
  %t7 = sext i32 2 to i64
  %t8 = mul i64 %t7, 2
  %t9 = getelementptr inbounds i8, ptr %v37, i64 %t8
  %t10 = load i16, ptr %t9, align 2
  %t11 = zext i16 %t10 to i32
  %t12 = add nsw i32 %t6, %t11
  %t13 = sext i32 4 to i64
  %t14 = mul i64 %t13, 2
  %t15 = getelementptr inbounds i8, ptr %v37, i64 %t14
  %t16 = load i16, ptr %t15, align 2
  %t17 = zext i16 %t16 to i32
  %t18 = add nsw i32 %t12, %t17
  %t19 = getelementptr inbounds i8, ptr %v37, i64 12
  %t20 = load i16, ptr %t19, align 2
  %t21 = sext i16 %t20 to i32
  %t22 = add nsw i32 %t18, %t21
  %t23 = call i32 @"?sum@@YAHPEBDH@Z"(ptr %v38, i32 3)
  %t24 = add nsw i32 %t22, %t23
  %t25 = getelementptr inbounds i8, ptr %v38, i64 4
  %t26 = load i32, ptr %t25, align 4
  %t27 = add nsw i32 %t24, %t26
  ret i32 %t27
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  store i32 3, ptr @"?current@@3UStatus@?A0x7FC3D3CA@@A", align 4
  %t0 = load i32, ptr @"?current@@3UStatus@?A0x7FC3D3CA@@A", align 4
  %t1 = getelementptr inbounds i8, ptr @"?current@@3UStatus@?A0x7FC3D3CA@@A", i64 4
  %t2 = call i32 @"?sum@@YAHPEBDH@Z"(ptr %t1, i32 16)
  %t3 = add nsw i32 %t0, %t2
  %t4 = getelementptr inbounds i8, ptr @"?other@@3UStatus@?A0x7FC3D3CA@@A", i64 4
  %t5 = call i32 @"?sum@@YAHPEBDH@Z"(ptr %t4, i32 4)
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"?local@@YAHH@Z"(i32 2)
  %t8 = add nsw i32 %t6, %t7
  ret i32 %t8
}

@llvm.global_ctors = appending global [2 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.0", ptr null }, { i32, ptr, ptr } { i32 65535, ptr @"global.init.1", ptr null }]

@.str.0 = private unnamed_addr constant [3 x i8] c"Ok\00", align 1

@.str.1 = private unnamed_addr constant [3 x i8] c"Hi\00", align 1

@.str.2 = private unnamed_addr constant [6 x i8] c"local\00", align 1

@.str.3 = private unnamed_addr constant [4 x i16] [i16 97, i16 98, i16 99, i16 0], align 2

@.str.4 = private unnamed_addr constant [3 x i8] c"ab\00", align 1

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

