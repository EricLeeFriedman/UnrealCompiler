target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

$"?id@H@@2JC" = comdat any

@"?id@H@@2JC" = weak_odr dso_local global i32 1, comdat, align 4

$"?both@H@@2JA" = comdat any

@"?both@H@@2JA" = weak_odr dso_local global i32 2, comdat, align 4

define internal void @"global.init.0"() {
L0:
  %t0 = call ptr @"??0Of@@QEAA@H@Z"(ptr @"?made@Of@@2U1@A", i32 5)
  ret void
}

$"?made@Of@@2U1@A" = comdat any

@"?made@Of@@2U1@A" = weak_odr dso_local global [4 x i8] zeroinitializer, comdat, align 4

@"?text@@3PEADEA" = dso_local global ptr null, align 8

define dso_local i32 @"?twice@@YAHH@Z"(i32 %a0) {
L0:
  %v38 = alloca i32, align 4
  store i32 %a0, ptr %v38, align 4
  %t0 = load i32, ptr %v38, align 4
  %t1 = mul nsw i32 %t0, 2
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v46 = alloca [1 x i8], align 1
  %v47 = alloca [24 x i8], align 8
  %v48 = alloca i32, align 4
  %v49 = alloca [4 x i8], align 4
  %v50 = alloca ptr, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v47, i8 0, i64 24, i1 false)
  %t0 = getelementptr inbounds i8, ptr %v47, i64 8
  store i32 -1, ptr %t0, align 4
  store ptr @"?twice@@YAHH@Z", ptr %v47, align 8
  %t1 = getelementptr inbounds i8, ptr %v47, i64 8
  store i32 0, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v47, i64 16
  store ptr null, ptr %t2, align 8
  store i32 7, ptr %v48, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v49, i8 0, i64 4, i1 false)
  store i32 3, ptr %v49, align 4
  store ptr %v49, ptr %v50, align 8
  %t3 = call i32 @"?next@H@@QEAAJXZ"(ptr %v46)
  %t4 = load i32, ptr @"?made@Of@@2U1@A", align 4
  %t5 = add nsw i32 %t3, %t4
  %t6 = load ptr, ptr %v47, align 8
  %t7 = load ptr, ptr @"?text@@3PEADEA", align 8
  %t8 = call i32 @"?read@@YAHPEAXPEAHP6AHH@ZPEAPEBUNode@@@Z"(ptr %t7, ptr %v48, ptr %t6, ptr %v50)
  %t9 = add nsw i32 %t5, %t8
  %t10 = getelementptr inbounds i8, ptr %v47, i64 8
  %t11 = load i32, ptr %t10, align 4
  %t12 = sext i32 %t11 to i64
  %t13 = getelementptr inbounds i8, ptr %v49, i64 %t12
  %t14 = load i32, ptr %t13, align 4
  %t15 = add nsw i32 %t9, %t14
  %t16 = getelementptr inbounds i8, ptr %v47, i64 16
  %t17 = load ptr, ptr %t16, align 8
  %t18 = icmp eq ptr %t17, null
  %t19 = zext i1 %t18 to i32
  %t20 = add nsw i32 %t15, %t19
  ret i32 %t20
}

define linkonce_odr dso_local ptr @"??0Of@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v23 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v23, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v23, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Of@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local i32 @"?next@H@@QEAAJXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load atomic volatile i32, ptr @"?id@H@@2JC" acquire, align 4
  %t1 = load i32, ptr @"?both@H@@2JA", align 4
  %t2 = add nsw i32 %t0, %t1
  %t3 = add nsw i32 %t2, 4
  ret i32 %t3
}

$"?next@H@@QEAAJXZ" = comdat any

define internal i32 @"?read@@YAHPEAXPEAHP6AHH@ZPEAPEBUNode@@@Z"(ptr %a0, ptr %a1, ptr %a2, ptr %a3) {
L0:
  %v40 = alloca ptr, align 8
  %v41 = alloca ptr, align 8
  %v42 = alloca ptr, align 8
  %v43 = alloca ptr, align 8
  store ptr %a0, ptr %v40, align 8
  store ptr %a1, ptr %v41, align 8
  store ptr %a2, ptr %v42, align 8
  store ptr %a3, ptr %v43, align 8
  %t0 = load ptr, ptr %v40, align 8
  %t1 = icmp eq ptr %t0, null
  %t2 = load ptr, ptr %v42, align 8
  %t3 = load ptr, ptr %v41, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = call i32 %t2(i32 %t4)
  %t6 = zext i1 %t1 to i32
  %t7 = add nsw i32 %t6, %t5
  %t8 = load ptr, ptr %v43, align 8
  %t9 = load ptr, ptr %t8, align 8
  %t10 = load i32, ptr %t9, align 4
  %t11 = add nsw i32 %t7, %t10
  ret i32 %t11
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.0", ptr @"?made@Of@@2U1@A" }]

@llvm.used = appending global [1 x ptr] [ptr @"?made@Of@@2U1@A"], section "llvm.metadata"

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

