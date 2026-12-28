target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"wait"(i64 %a0) {
L0:
  %v16 = alloca [8 x i8], align 8
  store i64 %a0, ptr %v16, align 8
  %t0 = load ptr, ptr %v16, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 3
  store i32 %t2, ptr %t0, align 4
  %t3 = load ptr, ptr %v16, align 8
  %t4 = load i32, ptr %t3, align 4
  ret i32 %t4
}

define dso_local i32 @"first"(i64 %a0) {
L0:
  %v22 = alloca [8 x i8], align 8
  store i64 %a0, ptr %v22, align 8
  %t0 = load ptr, ptr %v22, align 8
  %t1 = icmp ne ptr %t0, null
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load ptr, ptr %v22, align 8
  %t3 = load i32, ptr %t2, align 4
  br label %L3
L2:
  %t4 = sub nsw i32 0, 1
  br label %L3
L3:
  %t5 = phi i32 [ %t3, %L1 ], [ %t4, %L2 ]
  ret i32 %t5
}

define dso_local i32 @"low"(i32 %a0) {
L0:
  %v28 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v28, align 4
  %t0 = load i32, ptr %v28, align 4
  %t1 = and i32 %t0, 15
  ret i32 %t1
}

define dso_local i32 @"run"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %m3 = alloca [8 x i8], align 8
  %m4 = alloca [4 x i8], align 4
  %m5 = alloca [4 x i8], align 4
  %v31 = alloca i32, align 4
  %v32 = alloca i32, align 4
  %v33 = alloca [8 x i8], align 8
  store i32 4, ptr %v31, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 8, i1 false)
  store ptr %v31, ptr %m0, align 8
  %t0 = load i64, ptr %m0, align 8
  %t1 = call i32 @"wait"(i64 %t0)
  store i32 %t1, ptr %v32, align 4
  store ptr %v31, ptr %v33, align 8
  %t2 = load i32, ptr %v32, align 4
  %t3 = mul nsw i32 %t2, 100
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m1, ptr align 8 %v33, i64 8, i1 false)
  %t4 = load i64, ptr %m1, align 8
  %t5 = call i32 @"wait"(i64 %t4)
  %t6 = add nsw i32 %t3, %t5
  call void @llvm.memset.p0.i64(ptr align 8 %m2, i8 0, i64 8, i1 false)
  store ptr %v31, ptr %m2, align 8
  %t7 = load i64, ptr %m2, align 8
  %t8 = call i32 @"first"(i64 %t7)
  %t9 = mul nsw i32 %t8, 10000
  %t10 = add nsw i32 %t6, %t9
  call void @llvm.memset.p0.i64(ptr align 8 %m3, i8 0, i64 8, i1 false)
  store ptr null, ptr %m3, align 8
  %t11 = load i64, ptr %m3, align 8
  %t12 = call i32 @"first"(i64 %t11)
  %t13 = mul nsw i32 %t12, 1000000
  %t14 = add nsw i32 %t10, %t13
  call void @llvm.memset.p0.i64(ptr align 4 %m4, i8 0, i64 4, i1 false)
  store i32 35, ptr %m4, align 4
  %t15 = load i32, ptr %m4, align 4
  %t16 = call i32 @"low"(i32 %t15)
  %t17 = sub nsw i32 0, 1
  call void @llvm.memset.p0.i64(ptr align 4 %m5, i8 0, i64 4, i1 false)
  store i32 %t17, ptr %m5, align 4
  %t18 = load i32, ptr %m5, align 4
  %t19 = call i32 @"low"(i32 %t18)
  %t20 = add nsw i32 %t16, %t19
  %t21 = mul nsw i32 %t20, 10000000
  %t22 = add nsw i32 %t14, %t21
  ret i32 %t22
}

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

