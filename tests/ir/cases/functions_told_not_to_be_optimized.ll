target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?g@@YAHH@Z"(i32 %a0) {
L0:
  %v11 = alloca i32, align 4
  store i32 %a0, ptr %v11, align 4
  %t0 = load i32, ptr %v11, align 4
  %t1 = mul nsw i32 %t0, 2
  ret i32 %t1
}

define dso_local i32 @"?summed@@YAHH@Z"(i32 %a0) noinline optnone {
L0:
  %v13 = alloca i32, align 4
  %v15 = alloca i32, align 4
  %v16 = alloca i32, align 4
  store i32 %a0, ptr %v13, align 4
  store i32 0, ptr %v15, align 4
  store i32 0, ptr %v16, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v16, align 4
  %t1 = load i32, ptr %v13, align 4
  %t2 = icmp slt i32 %t0, %t1
  br i1 %t2, label %L2, label %L4
L2:
  %t3 = load i32, ptr %v16, align 4
  %t4 = call i32 @"?g@@YAHH@Z"(i32 %t3)
  %t5 = load i32, ptr %v15, align 4
  %t6 = add nsw i32 %t5, %t4
  store i32 %t6, ptr %v15, align 4
  br label %L3
L3:
  %t7 = load i32, ptr %v16, align 4
  %t8 = add nsw i32 %t7, 1
  store i32 %t8, ptr %v16, align 4
  br label %L1
L4:
  %t9 = load i32, ptr %v15, align 4
  ret i32 %t9
}

define internal i32 @"lambda.0"(ptr %closure, i32 %a0) noinline optnone {
L0:
  %v34 = alloca i32, align 4
  store i32 %a0, ptr %v34, align 4
  %t0 = load i32, ptr %v34, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

define dso_local i32 @"?in_lambda@@YAHH@Z"(i32 %a0) noinline optnone {
L0:
  %m0 = alloca [1 x i8], align 1
  %v32 = alloca i32, align 4
  store i32 %a0, ptr %v32, align 4
  %t0 = load i32, ptr %v32, align 4
  %t1 = call i32 @"lambda.0"(ptr %m0, i32 %t0)
  ret i32 %t1
}

define internal i32 @"lambda.1"(ptr %closure, i32 %a0) {
L0:
  %v38 = alloca i32, align 4
  store i32 %a0, ptr %v38, align 4
  %t0 = load i32, ptr %v38, align 4
  ret i32 %t0
}

define dso_local i32 @"?declared@@YAHH@Z"(i32 %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [4 x i8], align 4
  %v35 = alloca i32, align 4
  %v37 = alloca [1 x i8], align 1
  store i32 %a0, ptr %v35, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v37, ptr align 1 %m0, i64 1, i1 false)
  %t0 = load i32, ptr %v35, align 4
  %t1 = call i32 @"lambda.1"(ptr %v37, i32 %t0)
  %t2 = call i32 @"??$next@H@@YAHH@Z"(i32 3)
  %t3 = add nsw i32 %t1, %t2
  %t4 = load i32, ptr %v35, align 4
  %t5 = call i32 @"?forced@@YAHH@Z"(i32 %t4)
  %t6 = add nsw i32 %t3, %t5
  %t7 = call ptr @"??0S@@QEAA@XZ"(ptr %m1)
  %t8 = call i32 @"?m@S@@QEAAHH@Z"(ptr %m1, i32 2)
  %t9 = add nsw i32 %t6, %t8
  ret i32 %t9
}

define dso_local i32 @"?microsofts@@YAHH@Z"(i32 %a0) noinline optnone {
L0:
  %v39 = alloca i32, align 4
  store i32 %a0, ptr %v39, align 4
  %t0 = load i32, ptr %v39, align 4
  ret i32 %t0
}

define dso_local i32 @"?optimized_again@@YAHH@Z"(i32 %a0) {
L0:
  %v41 = alloca i32, align 4
  store i32 %a0, ptr %v41, align 4
  %t0 = load i32, ptr %v41, align 4
  ret i32 %t0
}

define dso_local i32 @"?by_attribute@@YAHH@Z"(i32 %a0) noinline optnone {
L0:
  %v43 = alloca i32, align 4
  store i32 %a0, ptr %v43, align 4
  %t0 = load i32, ptr %v43, align 4
  ret i32 %t0
}

define dso_local i32 @"?by_the_other@@YAHH@Z"(i32 %a0) noinline optnone {
L0:
  %v45 = alloca i32, align 4
  store i32 %a0, ptr %v45, align 4
  %t0 = load i32, ptr %v45, align 4
  ret i32 %t0
}

define dso_local i32 @"?as_clang_takes_it@@YAHH@Z"(i32 %a0) {
L0:
  %v47 = alloca i32, align 4
  store i32 %a0, ptr %v47, align 4
  %t0 = load i32, ptr %v47, align 4
  ret i32 %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?summed@@YAHH@Z"(i32 4)
  %t1 = call i32 @"?in_lambda@@YAHH@Z"(i32 5)
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"?declared@@YAHH@Z"(i32 6)
  %t5 = mul nsw i32 %t4, 100
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"?microsofts@@YAHH@Z"(i32 1)
  %t8 = add nsw i32 %t6, %t7
  %t9 = call i32 @"?optimized_again@@YAHH@Z"(i32 2)
  %t10 = add nsw i32 %t8, %t9
  %t11 = call i32 @"?by_attribute@@YAHH@Z"(i32 3)
  %t12 = add nsw i32 %t10, %t11
  %t13 = call i32 @"?by_the_other@@YAHH@Z"(i32 4)
  %t14 = add nsw i32 %t12, %t13
  %t15 = call i32 @"?as_clang_takes_it@@YAHH@Z"(i32 5)
  %t16 = add nsw i32 %t14, %t15
  ret i32 %t16
}

define linkonce_odr dso_local i32 @"??$next@H@@YAHH@Z"(i32 %a0) noinline optnone comdat {
L0:
  %v18 = alloca i32, align 4
  store i32 %a0, ptr %v18, align 4
  %t0 = load i32, ptr %v18, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

$"??$next@H@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?forced@@YAHH@Z"(i32 %a0) alwaysinline comdat {
L0:
  %v21 = alloca i32, align 4
  store i32 %a0, ptr %v21, align 4
  %t0 = load i32, ptr %v21, align 4
  %t1 = add nsw i32 %t0, 2
  ret i32 %t1
}

$"?forced@@YAHH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0S@@QEAA@XZ"(ptr %this) noinline optnone comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 3, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0S@@QEAA@XZ" = comdat any

define linkonce_odr dso_local i32 @"?m@S@@QEAAHH@Z"(ptr %this, i32 %a0) noinline optnone comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v25 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v25, align 4
  %t0 = load i32, ptr %v25, align 4
  ret i32 %t0
}

$"?m@S@@QEAAHH@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

