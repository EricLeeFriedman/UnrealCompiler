target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"??Hgeneral@@YAHUV@@H@Z"(i32 %a0, i32 %a1) {
L0:
  %v15 = alloca [4 x i8], align 4
  %v16 = alloca i32, align 4
  store i32 %a0, ptr %v15, align 4
  store i32 %a1, ptr %v16, align 4
  %t0 = load i32, ptr %v15, align 4
  %t1 = load i32, ptr %v16, align 4
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define dso_local i32 @"??Hspecial@@YAHUV@@J@Z"(i32 %a0, i32 %a1) {
L0:
  %v19 = alloca [4 x i8], align 4
  %v20 = alloca i32, align 4
  store i32 %a0, ptr %v19, align 4
  store i32 %a1, ptr %v20, align 4
  %t0 = load i32, ptr %v19, align 4
  %t1 = mul nsw i32 %t0, 100
  %t2 = load i32, ptr %v20, align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [4 x i8], align 4
  %m5 = alloca [4 x i8], align 4
  %m6 = alloca [4 x i8], align 4
  %m7 = alloca [4 x i8], align 4
  %v24 = alloca [4 x i8], align 4
  %v25 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v24, i8 0, i64 4, i1 false)
  store i32 3, ptr %v24, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %v24, i64 4, i1 false)
  %t0 = load i32, ptr %m0, align 4
  %t1 = call i32 @"??Hgeneral@@YAHUV@@H@Z"(i32 %t0, i32 1)
  store i32 %t1, ptr %v25, align 4
  %t2 = load i32, ptr %v25, align 4
  %t3 = mul nsw i32 %t2, 10
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m1, ptr align 4 %v24, i64 4, i1 false)
  %t4 = load i32, ptr %m1, align 4
  %t5 = call i32 @"??Hspecial@@YAHUV@@J@Z"(i32 %t4, i32 1)
  %t6 = add nsw i32 %t3, %t5
  store i32 %t6, ptr %v25, align 4
  %t7 = load i32, ptr %v25, align 4
  %t8 = icmp ne i32 %t7, 0
  br i1 %t8, label %L1, label %L2
L1:
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m2, ptr align 4 %v24, i64 4, i1 false)
  %t9 = load i32, ptr %m2, align 4
  %t10 = call i32 @"??Hspecial@@YAHUV@@J@Z"(i32 %t9, i32 2)
  %t11 = load i32, ptr %v25, align 4
  %t12 = add nsw i32 %t11, %t10
  store i32 %t12, ptr %v25, align 4
  br label %L2
L2:
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m3, ptr align 4 %v24, i64 4, i1 false)
  %t13 = load i32, ptr %m3, align 4
  %t14 = call i32 @"??Hgeneral@@YAHUV@@H@Z"(i32 %t13, i32 2)
  %t15 = load i32, ptr %v25, align 4
  %t16 = add nsw i32 %t15, %t14
  store i32 %t16, ptr %v25, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m4, ptr align 4 %v24, i64 4, i1 false)
  %t17 = load i32, ptr %m4, align 4
  %t18 = call i32 @"??Hspecial@@YAHUV@@J@Z"(i32 %t17, i32 3)
  %t19 = load i32, ptr %v25, align 4
  %t20 = add nsw i32 %t19, %t18
  store i32 %t20, ptr %v25, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m5, ptr align 4 %v24, i64 4, i1 false)
  %t21 = load i32, ptr %m5, align 4
  %t22 = call i32 @"??Hgeneral@@YAHUV@@H@Z"(i32 %t21, i32 1)
  %t23 = load i32, ptr %v25, align 4
  %t24 = add nsw i32 %t23, %t22
  store i32 %t24, ptr %v25, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m6, ptr align 4 %v24, i64 4, i1 false)
  %t25 = load i32, ptr %m6, align 4
  %t26 = call i32 @"??Hspecial@@YAHUV@@J@Z"(i32 %t25, i32 4)
  %t27 = load i32, ptr %v25, align 4
  %t28 = add nsw i32 %t27, %t26
  store i32 %t28, ptr %v25, align 4
  %t29 = load i32, ptr %v25, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m7, ptr align 4 %v24, i64 4, i1 false)
  %t30 = load i32, ptr %m7, align 4
  %t31 = call i32 @"??Hgeneral@@YAHUV@@H@Z"(i32 %t30, i32 5)
  %t32 = add nsw i32 %t29, %t31
  ret i32 %t32
}

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

