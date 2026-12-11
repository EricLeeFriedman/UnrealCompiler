target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?g@@3HA" = dso_local global i32 0, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v23 = alloca [24 x i8], align 8
  %v24 = alloca [24 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v23, i8 0, i64 24, i1 false)
  store i32 3, ptr %v23, align 4
  %t0 = getelementptr inbounds i8, ptr %v23, i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %t0, i8 0, i64 12, i1 false)
  store i32 5, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  store i32 0, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %t0, i64 8
  store i32 zeroinitializer, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %v23, i64 16
  store ptr zeroinitializer, ptr %t3, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v24, i8 0, i64 24, i1 false)
  store i32 1, ptr %v24, align 4
  %t4 = getelementptr inbounds i8, ptr %v24, i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %t4, i8 0, i64 12, i1 false)
  %t5 = getelementptr inbounds i8, ptr %v24, i64 16
  store ptr @"?g@@3HA", ptr %t5, align 8
  %t6 = load i32, ptr %v23, align 4
  %t7 = getelementptr inbounds i8, ptr %v23, i64 4
  %t8 = load i32, ptr %t7, align 4
  %t9 = add nsw i32 %t6, %t8
  %t10 = getelementptr inbounds i8, ptr %v23, i64 4
  %t11 = getelementptr inbounds i8, ptr %t10, i64 8
  %t12 = load i32, ptr %t11, align 4
  %t13 = add nsw i32 %t9, %t12
  %t14 = getelementptr inbounds i8, ptr %v23, i64 16
  %t15 = load ptr, ptr %t14, align 8
  %t16 = icmp eq ptr %t15, null
  br i1 %t16, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t17 = phi i32 [ 10, %L1 ], [ 0, %L2 ]
  %t18 = add nsw i32 %t13, %t17
  %t19 = load i32, ptr %v24, align 4
  %t20 = add nsw i32 %t18, %t19
  %t21 = getelementptr inbounds i8, ptr %v24, i64 4
  %t22 = getelementptr inbounds i8, ptr %t21, i64 4
  %t23 = load i32, ptr %t22, align 4
  %t24 = add nsw i32 %t20, %t23
  ret i32 %t24
}

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

