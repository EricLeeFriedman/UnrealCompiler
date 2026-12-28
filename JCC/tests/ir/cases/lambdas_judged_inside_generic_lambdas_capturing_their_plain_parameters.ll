target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"lambda.3"(ptr %closure, ptr %a0, ptr %a1) {
L0:
  %v78 = alloca ptr, align 8
  %v81 = alloca ptr, align 8
  %v82 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v78, align 8
  store ptr %a0, ptr %v81, align 8
  store ptr %a1, ptr %v82, align 8
  %t0 = load ptr, ptr %v81, align 8
  %t1 = load ptr, ptr %v78, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = load ptr, ptr %v82, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t2, %t4
  call void @"?Send@Ctx@@QEAAXH@Z"(ptr %t0, i32 %t5)
  ret void
}

define internal i32 @"lambda.2"(ptr %closure, ptr %a0, i32 %a1, ptr %a2, ptr %a3) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v77 = alloca ptr, align 8
  %v78 = alloca i32, align 4
  %v94 = alloca ptr, align 8
  %v95 = alloca ptr, align 8
  %v80 = alloca [4 x i8], align 4
  %v85 = alloca [4 x i8], align 4
  %v86 = alloca i32, align 4
  store ptr %a0, ptr %v77, align 8
  store i32 %a1, ptr %v78, align 4
  store ptr %a2, ptr %v94, align 8
  store ptr %a3, ptr %v95, align 8
  %t0 = load i32, ptr %v78, align 4
  store i32 %t0, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v80, ptr align 4 %m0, i64 4, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v85, i8 0, i64 4, i1 false)
  %t1 = call ptr @"??$?4V<lambda_2_83d16bbd5eb52e9f>@?1??run@@YAHXZ@@?$Fn@$$A6AXAEAUCtx@@PEBH@Z@@QEAAAEAU0@AEAV<lambda_2_83d16bbd5eb52e9f>@?1??run@@YAHXZ@@Z"(ptr %v85, ptr %v80)
  store i32 1, ptr %v86, align 4
  %t2 = load ptr, ptr %v77, align 8
  call void @"lambda.3"(ptr %v80, ptr %t2, ptr %v86)
  %t3 = load i32, ptr %v85, align 4
  %t4 = mul nsw i32 %t3, 100
  %t5 = load ptr, ptr %v77, align 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = add nsw i32 %t6, %t4
  store i32 %t7, ptr %t5, align 4
  br i1 true, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t8 = phi i32 [ 10, %L1 ], [ 20, %L2 ]
  br i1 false, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t9 = phi i32 [ 100, %L4 ], [ 200, %L5 ]
  %t10 = add nsw i32 %t8, %t9
  %t11 = trunc i64 2 to i32
  %t12 = mul nsw i32 %t11, 1000
  %t13 = add nsw i32 %t10, %t12
  ret i32 %t13
}

define internal i32 @"lambda.5"(ptr %closure, i32 %a0) {
L0:
  %v89 = alloca ptr, align 8
  %v91 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v89, align 8
  store i32 %a0, ptr %v91, align 4
  %t0 = load ptr, ptr %v89, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %v91, align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define internal i32 @"lambda.4"(ptr %closure, ptr %a0, i32 %a1) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v88 = alloca ptr, align 8
  %v89 = alloca i32, align 4
  %v90 = alloca [4 x i8], align 4
  store ptr %a0, ptr %v88, align 8
  store i32 %a1, ptr %v89, align 4
  %t0 = load i32, ptr %v89, align 4
  store i32 %t0, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v90, ptr align 4 %m0, i64 4, i1 false)
  br i1 true, label %L1, label %L2
L1:
  %t1 = load ptr, ptr %v88, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = call i32 @"lambda.5"(ptr %v90, i32 %t2)
  br label %L3
L2:
  %t4 = sub nsw i32 0, 1
  br label %L3
L3:
  %t5 = phi i32 [ %t3, %L1 ], [ %t4, %L2 ]
  ret i32 %t5
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [8 x i8], align 8
  %m3 = alloca [1 x i8], align 1
  %v73 = alloca [4 x i8], align 4
  %v74 = alloca [1 x i8], align 1
  %v87 = alloca [1 x i8], align 1
  %v92 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v73, i8 0, i64 4, i1 false)
  store i32 0, ptr %v73, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v74, ptr align 1 %m0, i64 1, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v87, ptr align 1 %m1, i64 1, i1 false)
  store double 0x4000000000000000, ptr %m2, align 8
  store i8 120, ptr %m3, align 1
  %t0 = call i32 @"lambda.2"(ptr %v74, ptr %v73, i32 4, ptr %m3, ptr %m2)
  store i32 %t0, ptr %v92, align 4
  %t1 = load i32, ptr %v92, align 4
  %t2 = load i32, ptr %v73, align 4
  %t3 = mul nsw i32 %t2, 10000
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i32 @"lambda.4"(ptr %v87, ptr %v73, i32 3)
  %t6 = mul nsw i32 %t5, 100000
  %t7 = add nsw i32 %t4, %t6
  ret i32 %t7
}

define linkonce_odr dso_local void @"?Send@Ctx@@QEAAXH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v57 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v57, align 4
  %t0 = load i32, ptr %v57, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t2, %t0
  store i32 %t3, ptr %t1, align 4
  ret void
}

$"?Send@Ctx@@QEAAXH@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?4V<lambda_2_83d16bbd5eb52e9f>@?1??run@@YAHXZ@@?$Fn@$$A6AXAEAUCtx@@PEBH@Z@@QEAAAEAU0@AEAV<lambda_2_83d16bbd5eb52e9f>@?1??run@@YAHXZ@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v69 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v69, align 8
  %t0 = trunc i64 4 to i32
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 %t0, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??$?4V<lambda_2_83d16bbd5eb52e9f>@?1??run@@YAHXZ@@?$Fn@$$A6AXAEAUCtx@@PEBH@Z@@QEAAAEAU0@AEAV<lambda_2_83d16bbd5eb52e9f>@?1??run@@YAHXZ@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

