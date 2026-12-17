target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?arr@@3PAHA" = dso_local global [5 x i32] zeroinitializer, align 4

define dso_local i32 @"?fab@@YAHXZ"() {
L0:
  %v12 = alloca ptr, align 8
  %v13 = alloca ptr, align 8
  %v14 = alloca ptr, align 8
  store ptr @.str.0, ptr %v12, align 8
  store ptr @.str.1, ptr %v13, align 8
  %t0 = icmp ne i32 1, 0
  br i1 %t0, label %L1, label %L2
L1:
  %t1 = load ptr, ptr %v12, align 8
  br label %L3
L2:
  %t2 = icmp ne i32 0, 0
  br i1 %t2, label %L4, label %L5
L4:
  %t3 = load ptr, ptr %v13, align 8
  br label %L6
L5:
  br label %L6
L6:
  %t4 = phi ptr [ %t3, %L4 ], [ null, %L5 ]
  br label %L3
L3:
  %t5 = phi ptr [ %t1, %L1 ], [ %t4, %L6 ]
  store ptr %t5, ptr %v14, align 8
  %t6 = load ptr, ptr %v14, align 8
  %t7 = sext i32 0 to i64
  %t8 = mul i64 %t7, 2
  %t9 = getelementptr inbounds i8, ptr %t6, i64 %t8
  %t10 = load i16, ptr %t9, align 2
  %t11 = zext i16 %t10 to i32
  %t12 = zext i16 108 to i32
  %t13 = icmp eq i32 %t11, %t12
  %t14 = zext i1 %t13 to i32
  %t15 = add nsw i32 2, %t14
  ret i32 %t15
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v21 = alloca i32, align 4
  %v22 = alloca i32, align 4
  %v23 = alloca [9 x i32], align 4
  %t0 = call i32 @"?fab@@YAHXZ"()
  store i32 %t0, ptr %v21, align 4
  store i32 9, ptr %v22, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v23, i8 0, i64 36, i1 false)
  %t1 = sext i32 4 to i64
  %t2 = udiv i64 20, %t1
  %t3 = sext i32 100 to i64
  %t4 = mul i64 %t2, %t3
  %t5 = load i32, ptr %v22, align 4
  %t6 = mul nsw i32 %t5, 10
  %t7 = sext i32 %t6 to i64
  %t8 = add i64 %t4, %t7
  %t9 = sext i32 1 to i64
  %t10 = mul i64 %t9, 2
  %t11 = getelementptr inbounds i8, ptr @.str.2, i64 %t10
  %t12 = load i16, ptr %t11, align 2
  %t13 = zext i16 %t12 to i32
  %t14 = icmp eq i32 %t13, 233
  %t15 = zext i1 %t14 to i64
  %t16 = add i64 %t8, %t15
  %t17 = sext i32 0 to i64
  %t18 = mul i64 36, %t17
  %t19 = add i64 %t16, %t18
  %t20 = load i32, ptr %v21, align 4
  %t21 = mul nsw i32 %t20, 1000
  %t22 = sext i32 %t21 to i64
  %t23 = add i64 %t19, %t22
  %t24 = trunc i64 %t23 to i32
  ret i32 %t24
}

@.str.0 = private unnamed_addr constant [8 x i16] [i16 108, i16 105, i16 98, i16 46, i16 100, i16 108, i16 108, i16 0], align 2

@.str.1 = private unnamed_addr constant [7 x i16] [i16 108, i16 105, i16 98, i16 46, i16 115, i16 111, i16 0], align 2

@.str.2 = private unnamed_addr constant [10 x i16] [i16 104, i16 233, i16 108, i16 108, i16 111, i16 32, i16 233, i16 55357, i16 56832, i16 0], align 2

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

