target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v40 = alloca [32 x i8], align 16
  %v41 = alloca [2 x [32 x i8]], align 16
  call void @llvm.memset.p0.i64(ptr align 16 %v40, i8 0, i64 32, i1 false)
  %t0 = trunc i32 1 to i8
  store i8 %t0, ptr %v40, align 1
  %t1 = getelementptr inbounds i8, ptr %v40, i64 16
  store i32 0, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v40, i64 20
  %t3 = trunc i32 2 to i8
  store i8 %t3, ptr %t2, align 1
  call void @llvm.memset.p0.i64(ptr align 16 %v41, i8 0, i64 64, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 16 %v41, ptr align 16 %v40, i64 32, i1 false)
  %t4 = getelementptr inbounds i8, ptr %v41, i64 32
  call void @llvm.memcpy.p0.p0.i64(ptr align 16 %t4, ptr align 16 %v40, i64 32, i1 false)
  %t5 = sext i32 1000000 to i64
  %t6 = mul i64 32, %t5
  %t7 = getelementptr inbounds i8, ptr null, i64 16
  %t8 = ptrtoint ptr %t7 to i64
  %t9 = sext i32 10000 to i64
  %t10 = mul i64 %t8, %t9
  %t11 = add i64 %t6, %t10
  %t12 = sext i32 100 to i64
  %t13 = mul i64 64, %t12
  %t14 = add i64 %t11, %t13
  %t15 = add i64 %t14, 16
  %t16 = add i64 %t15, 8
  %t17 = add i64 %t16, 16
  %t18 = add i64 %t17, 32
  %t19 = trunc i64 %t18 to i32
  %t20 = sext i32 1 to i64
  %t21 = mul i64 %t20, 32
  %t22 = getelementptr inbounds i8, ptr %v41, i64 %t21
  %t23 = getelementptr inbounds i8, ptr %t22, i64 20
  %t24 = ptrtoint ptr %t23 to i64
  %t25 = ptrtoint ptr %v41 to i64
  %t26 = sub i64 %t24, %t25
  %t27 = trunc i64 %t26 to i32
  %t28 = mul nsw i32 %t27, 3
  %t29 = add nsw i32 %t19, %t28
  %t30 = trunc i64 4 to i32
  %t31 = add nsw i32 %t29, %t30
  ret i32 %t31
}

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

