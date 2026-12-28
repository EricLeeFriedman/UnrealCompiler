target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"lambda.4"(ptr %closure, ptr %a0) {
L0:
  %v35 = alloca ptr, align 8
  %v38 = alloca ptr, align 8
  %v39 = alloca [4 x i8], align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v35, align 8
  store ptr %a0, ptr %v38, align 8
  %t0 = load ptr, ptr %v38, align 8
  %t1 = call ptr @"??0EvA@@QEAA@HAEBULine@@@Z"(ptr %v39, i32 10, ptr %t0)
  %t2 = load i32, ptr %v39, align 4
  %t3 = call i32 @"?kind@EvA@@SAHXZ"()
  %t4 = mul nsw i32 %t2, %t3
  %t5 = trunc i64 4 to i32
  %t6 = add nsw i32 %t4, %t5
  %t7 = load ptr, ptr %v35, align 8
  %t8 = load ptr, ptr %t7, align 8
  %t9 = load i32, ptr %t8, align 4
  %t10 = add nsw i32 %t9, %t6
  store i32 %t10, ptr %t8, align 4
  %t11 = load ptr, ptr %v35, align 8
  %t12 = load ptr, ptr %t11, align 8
  %t13 = getelementptr inbounds i8, ptr %t12, i64 4
  %t14 = load i32, ptr %t13, align 4
  %t15 = add nsw i32 %t14, 1
  store i32 %t15, ptr %t13, align 4
  ret void
}

define internal void @"lambda.1"(ptr %closure, ptr %a0, i32 %a1) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v36 = alloca ptr, align 8
  %v41 = alloca ptr, align 8
  %v42 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v36, align 8
  store ptr %a0, ptr %v41, align 8
  store i32 %a1, ptr %v42, align 4
  %t0 = load ptr, ptr %v36, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  %t1 = load ptr, ptr %v41, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = load i32, ptr %v42, align 4
  %t4 = add nsw i32 %t2, %t3
  store i32 %t4, ptr %m0, align 4
  call void @"lambda.4"(ptr %t0, ptr %m0)
  ret void
}

define internal void @"lambda.5"(ptr %closure, ptr %a0) {
L0:
  %v35 = alloca ptr, align 8
  %v38 = alloca ptr, align 8
  %v39 = alloca [8 x i8], align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v35, align 8
  store ptr %a0, ptr %v38, align 8
  %t0 = load ptr, ptr %v38, align 8
  %t1 = call ptr @"??0EvB@@QEAA@HAEBULine@@@Z"(ptr %v39, i32 10, ptr %t0)
  %t2 = load i32, ptr %v39, align 4
  %t3 = call i32 @"?kind@EvB@@SAHXZ"()
  %t4 = mul nsw i32 %t2, %t3
  %t5 = trunc i64 8 to i32
  %t6 = add nsw i32 %t4, %t5
  %t7 = load ptr, ptr %v35, align 8
  %t8 = load ptr, ptr %t7, align 8
  %t9 = load i32, ptr %t8, align 4
  %t10 = add nsw i32 %t9, %t6
  store i32 %t10, ptr %t8, align 4
  %t11 = load ptr, ptr %v35, align 8
  %t12 = load ptr, ptr %t11, align 8
  %t13 = getelementptr inbounds i8, ptr %t12, i64 4
  %t14 = load i32, ptr %t13, align 4
  %t15 = add nsw i32 %t14, 1
  store i32 %t15, ptr %t13, align 4
  ret void
}

define internal i32 @"lambda.3"(ptr %closure, i32 %a0) {
L0:
  %v48 = alloca i32, align 4
  store i32 %a0, ptr %v48, align 4
  %t0 = load i32, ptr %v48, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

define internal i32 @"lambda.6"(ptr %closure) {
L0:
  %t0 = sext i32 10 to i64
  %t1 = mul i64 8, %t0
  %t2 = add i64 %t1, 4
  %t3 = trunc i64 %t2 to i32
  ret i32 %t3
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %v34 = alloca [8 x i8], align 4
  %v35 = alloca ptr, align 8
  %v36 = alloca [8 x i8], align 8
  %v40 = alloca [8 x i8], align 8
  %v43 = alloca [4 x i8], align 4
  %v44 = alloca [1 x i8], align 1
  %v47 = alloca [1 x i8], align 1
  call void @llvm.memset.p0.i64(ptr align 4 %v34, i8 0, i64 8, i1 false)
  store i32 0, ptr %v34, align 4
  %t0 = getelementptr inbounds i8, ptr %v34, i64 4
  store i32 0, ptr %t0, align 4
  store ptr %v34, ptr %v35, align 8
  %t1 = load ptr, ptr %v35, align 8
  store ptr %t1, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v36, ptr align 8 %m0, i64 8, i1 false)
  store ptr %v36, ptr %m1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v40, ptr align 8 %m1, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v43, i8 0, i64 4, i1 false)
  store i32 3, ptr %v43, align 4
  call void @"lambda.1"(ptr %v40, ptr %v43, i32 0)
  call void @"lambda.1"(ptr %v40, ptr %v43, i32 2)
  call void @"lambda.5"(ptr %v36, ptr %v43)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v44, ptr align 1 %m2, i64 1, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v47, ptr align 1 %m3, i64 1, i1 false)
  %t2 = load i32, ptr %v34, align 4
  %t3 = getelementptr inbounds i8, ptr %v34, i64 4
  %t4 = load i32, ptr %t3, align 4
  %t5 = mul nsw i32 %t4, 1000
  %t6 = add nsw i32 %t2, %t5
  %t7 = call i32 @"lambda.6"(ptr %v44)
  %t8 = mul nsw i32 %t7, 10000
  %t9 = add nsw i32 %t6, %t8
  %t10 = call i32 @"lambda.3"(ptr %v47, i32 4)
  %t11 = mul nsw i32 %t10, 1000000
  %t12 = add nsw i32 %t9, %t11
  ret i32 %t12
}

define linkonce_odr dso_local ptr @"??0EvA@@QEAA@HAEBULine@@@Z"(ptr %this, i32 %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca i32, align 4
  %v18 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v17, align 4
  store ptr %a1, ptr %v18, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v17, align 4
  %t3 = load ptr, ptr %v18, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t2, %t4
  store i32 %t5, ptr %t1, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0EvA@@QEAA@HAEBULine@@@Z" = comdat any

define linkonce_odr dso_local i32 @"?kind@EvA@@SAHXZ"() comdat {
L0:
  ret i32 1
}

$"?kind@EvA@@SAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0EvB@@QEAA@HAEBULine@@@Z"(ptr %this, i32 %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v25 = alloca i32, align 4
  %v26 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v25, align 4
  store ptr %a1, ptr %v26, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v25, align 4
  %t3 = load ptr, ptr %v26, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = mul nsw i32 %t2, %t4
  store i32 %t5, ptr %t1, align 4
  %t6 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 2, ptr %t6, align 4
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0EvB@@QEAA@HAEBULine@@@Z" = comdat any

define linkonce_odr dso_local i32 @"?kind@EvB@@SAHXZ"() comdat {
L0:
  ret i32 2
}

$"?kind@EvB@@SAHXZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

