target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"lambda.4"(ptr %closure, ptr %a0, ptr %a1, i32 %a2) {
L0:
  %v21 = alloca ptr, align 8
  %v22 = alloca ptr, align 8
  %v23 = alloca i32, align 4
  store ptr %a0, ptr %v21, align 8
  store ptr %a1, ptr %v22, align 8
  store i32 %a2, ptr %v23, align 4
  %t0 = load ptr, ptr %v21, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 10
  %t3 = load i32, ptr %v23, align 4
  %t4 = add nsw i32 %t2, %t3
  %t5 = load ptr, ptr %v22, align 8
  store i32 %t4, ptr %t5, align 4
  ret void
}

define internal void @"lambda.5"(ptr %closure, ptr %a0, ptr %a1, i32 %a2, i32 %a3) {
L0:
  %v25 = alloca ptr, align 8
  %v26 = alloca ptr, align 8
  %v27 = alloca i32, align 4
  %v28 = alloca i32, align 4
  store ptr %a0, ptr %v25, align 8
  store ptr %a1, ptr %v26, align 8
  store i32 %a2, ptr %v27, align 4
  store i32 %a3, ptr %v28, align 4
  %t0 = load ptr, ptr %v25, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %v27, align 4
  %t3 = mul nsw i32 %t1, %t2
  %t4 = load i32, ptr %v28, align 4
  %t5 = mul nsw i32 %t3, %t4
  %t6 = load ptr, ptr %v26, align 8
  %t7 = load i32, ptr %t6, align 4
  %t8 = add nsw i32 %t7, %t5
  store i32 %t8, ptr %t6, align 4
  ret void
}

define internal void @"lambda.3"(ptr %closure, ptr %a0, ptr %a1, i32 %a2) {
L0:
  %v20 = alloca ptr, align 8
  %v19 = alloca ptr, align 8
  %v24 = alloca ptr, align 8
  %v33 = alloca ptr, align 8
  %v34 = alloca ptr, align 8
  %v35 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v20, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v19, align 8
  %c2 = getelementptr inbounds i8, ptr %closure, i64 16
  %r2 = load ptr, ptr %c2, align 8
  store ptr %r2, ptr %v24, align 8
  store ptr %a0, ptr %v33, align 8
  store ptr %a1, ptr %v34, align 8
  store i32 %a2, ptr %v35, align 4
  %t0 = load ptr, ptr %v20, align 8
  %t1 = load ptr, ptr %v33, align 8
  %t2 = load ptr, ptr %v34, align 8
  %t3 = load i32, ptr %v35, align 4
  call void @"lambda.4"(ptr %t0, ptr %t1, ptr %t2, i32 %t3)
  %t4 = load ptr, ptr %v34, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = load ptr, ptr %v19, align 8
  %t7 = load i32, ptr %t6, align 4
  %t8 = add nsw i32 %t7, %t5
  store i32 %t8, ptr %t6, align 4
  %t9 = load ptr, ptr %v20, align 8
  %t10 = load ptr, ptr %v33, align 8
  %t11 = load ptr, ptr %v34, align 8
  call void @"lambda.4"(ptr %t9, ptr %t10, ptr %t11, i32 3)
  %t12 = load ptr, ptr %v24, align 8
  %t13 = load ptr, ptr %v33, align 8
  %t14 = load ptr, ptr %v34, align 8
  %t15 = sub nsw i32 0, 2
  call void @"lambda.5"(ptr %t12, ptr %t13, ptr %t14, i32 7, i32 %t15)
  %t16 = load ptr, ptr %v34, align 8
  %t17 = load i32, ptr %t16, align 4
  %t18 = load ptr, ptr %v19, align 8
  %t19 = load i32, ptr %t18, align 4
  %t20 = add nsw i32 %t19, %t17
  store i32 %t20, ptr %t18, align 4
  ret void
}

define internal i32 @"lambda.6"(ptr %closure, i32 %a0, i32 %a1) {
L0:
  %v30 = alloca i32, align 4
  %v31 = alloca i32, align 4
  store i32 %a0, ptr %v30, align 4
  store i32 %a1, ptr %v31, align 4
  %t0 = load i32, ptr %v30, align 4
  %t1 = load i32, ptr %v31, align 4
  %t2 = mul nsw i32 %t0, %t1
  ret i32 %t2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [24 x i8], align 8
  %v19 = alloca i32, align 4
  %v20 = alloca [1 x i8], align 1
  %v24 = alloca [1 x i8], align 1
  %v29 = alloca [1 x i8], align 1
  %v32 = alloca [24 x i8], align 8
  %v36 = alloca [4 x i8], align 4
  %v37 = alloca [4 x i8], align 4
  store i32 0, ptr %v19, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v20, ptr align 1 %m0, i64 1, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v24, ptr align 1 %m1, i64 1, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v29, ptr align 1 %m2, i64 1, i1 false)
  store ptr %v20, ptr %m3, align 8
  %t0 = getelementptr inbounds i8, ptr %m3, i64 8
  store ptr %v19, ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %m3, i64 16
  store ptr %v24, ptr %t1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v32, ptr align 8 %m3, i64 24, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v36, i8 0, i64 4, i1 false)
  store i32 4, ptr %v36, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v37, i8 0, i64 4, i1 false)
  store i32 0, ptr %v37, align 4
  call void @"lambda.4"(ptr %v20, ptr %v36, ptr %v37, i32 3)
  %t2 = load i32, ptr %v37, align 4
  %t3 = load i32, ptr %v19, align 4
  %t4 = add nsw i32 %t3, %t2
  store i32 %t4, ptr %v19, align 4
  call void @"lambda.3"(ptr %v32, ptr %v36, ptr %v37, i32 5)
  %t5 = sub nsw i32 0, 2
  call void @"lambda.5"(ptr %v24, ptr %v36, ptr %v37, i32 3, i32 %t5)
  %t6 = load i32, ptr %v19, align 4
  %t7 = mul nsw i32 %t6, 100
  %t8 = load i32, ptr %v37, align 4
  %t9 = add nsw i32 %t7, %t8
  %t10 = call i32 @"lambda.6"(ptr %v29, i32 2, i32 9)
  %t11 = add nsw i32 %t9, %t10
  %t12 = call i32 @"lambda.6"(ptr %v29, i32 1, i32 2)
  %t13 = add nsw i32 %t11, %t12
  ret i32 %t13
}

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

