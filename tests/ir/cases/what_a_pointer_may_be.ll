target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?first@@YAHPEAHPEAPEBDPEBD@Z"(ptr %a0, ptr %a1, ptr %a2) {
L0:
  %v18 = alloca ptr, align 8
  %v19 = alloca ptr, align 8
  %v20 = alloca ptr, align 8
  store ptr %a0, ptr %v18, align 8
  store ptr %a1, ptr %v19, align 8
  store ptr %a2, ptr %v20, align 8
  %t0 = load ptr, ptr %v18, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v19, align 8
  %t3 = sext i32 0 to i64
  %t4 = mul i64 %t3, 8
  %t5 = getelementptr inbounds i8, ptr %t2, i64 %t4
  %t6 = load ptr, ptr %t5, align 8
  %t7 = sext i32 0 to i64
  %t8 = getelementptr inbounds i8, ptr %t6, i64 %t7
  %t9 = load i8, ptr %t8, align 1
  %t10 = sext i8 %t9 to i32
  %t11 = add nsw i32 %t1, %t10
  %t12 = load ptr, ptr %v20, align 8
  %t13 = sext i32 0 to i64
  %t14 = getelementptr inbounds i8, ptr %t12, i64 %t13
  %t15 = load i8, ptr %t14, align 1
  %t16 = sext i8 %t15 to i32
  %t17 = add nsw i32 %t11, %t16
  ret i32 %t17
}

define dso_local i32 @"?through@@YAHP6AHPEAH@ZQEAH@Z"(ptr %a0, ptr %a1) {
L0:
  %v23 = alloca ptr, align 8
  %v24 = alloca ptr, align 8
  store ptr %a0, ptr %v23, align 8
  store ptr %a1, ptr %v24, align 8
  %t0 = load ptr, ptr %v23, align 8
  %t1 = load ptr, ptr %v24, align 8
  %t2 = call i32 %t0(ptr %t1)
  ret i32 %t2
}

define dso_local i32 @"?value@@YAHPEAH@Z"(ptr %a0) {
L0:
  %v26 = alloca ptr, align 8
  store ptr %a0, ptr %v26, align 8
  %t0 = load ptr, ptr %v26, align 8
  %t1 = icmp ne ptr %t0, null
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load ptr, ptr %v26, align 8
  %t3 = load i32, ptr %t2, align 4
  br label %L3
L2:
  br label %L3
L3:
  %t4 = phi i32 [ %t3, %L1 ], [ 7, %L2 ]
  ret i32 %t4
}

define dso_local i32 @"?smart@@YAHUSmart@@@Z"(i64 %a0) {
L0:
  %v33 = alloca [8 x i8], align 8
  store i64 %a0, ptr %v33, align 8
  %t0 = load ptr, ptr %v33, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define internal ptr @"lambda.0"(ptr %closure, ptr %a0) {
L0:
  %v54 = alloca ptr, align 8
  store ptr %a0, ptr %v54, align 8
  %t0 = load ptr, ptr %v54, align 8
  ret ptr %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [8 x i8], align 8
  %v48 = alloca i32, align 4
  %v49 = alloca ptr, align 8
  %v50 = alloca [2 x ptr], align 8
  %v51 = alloca i32, align 4
  %v52 = alloca [4 x i8], align 4
  %v53 = alloca [1 x i8], align 1
  store i32 5, ptr %v48, align 4
  store ptr %v48, ptr %v49, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v50, i8 0, i64 16, i1 false)
  store ptr @.str.0, ptr %v50, align 8
  %t0 = getelementptr inbounds i8, ptr %v50, i64 8
  store ptr null, ptr %t0, align 8
  store i32 0, ptr %v51, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v52, i8 0, i64 4, i1 false)
  store i32 9, ptr %v52, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v53, ptr align 1 %m0, i64 1, i1 false)
  %t1 = load ptr, ptr %v49, align 8
  %t2 = call i32 @"?first@@YAHPEAHPEAPEBDPEBD@Z"(ptr %t1, ptr %v50, ptr @.str.1)
  %t3 = call i32 @"?through@@YAHP6AHPEAH@ZQEAH@Z"(ptr @"?value@@YAHPEAH@Z", ptr null)
  %t4 = mul nsw i32 %t3, 3
  %t5 = add nsw i32 %t2, %t4
  %t6 = load i32, ptr %v51, align 4
  %t7 = sext i32 %t6 to i64
  %t8 = getelementptr inbounds i8, ptr %v52, i64 %t7
  %t9 = load i32, ptr %t8, align 4
  %t10 = add nsw i32 %t5, %t9
  %t11 = load ptr, ptr %v49, align 8
  %t12 = call i32 @"?f@X@@QEBAHPEAH@Z"(ptr %v52, ptr %t11)
  %t13 = add nsw i32 %t10, %t12
  %t14 = load ptr, ptr %v49, align 8
  %t15 = call ptr @"??0Smart@@QEAA@PEAH@Z"(ptr %m1, ptr %t14)
  %t16 = load i64, ptr %m1, align 8
  %t17 = call i32 @"?smart@@YAHUSmart@@@Z"(i64 %t16)
  %t18 = add nsw i32 %t13, %t17
  %t19 = load ptr, ptr %v49, align 8
  %t20 = call ptr @"??$same@H@@YAPEAHPEAH@Z"(ptr %t19)
  %t21 = load i32, ptr %t20, align 4
  %t22 = add nsw i32 %t18, %t21
  %t23 = add nsw i32 %t22, 1
  %t24 = load ptr, ptr %v49, align 8
  %t25 = call ptr @"lambda.0"(ptr %v53, ptr %t24)
  %t26 = load i32, ptr %t25, align 4
  %t27 = add nsw i32 %t23, %t26
  %t28 = load ptr, ptr %v49, align 8
  %t29 = load i32, ptr %t28, align 4
  %t30 = add nsw i32 %t27, %t29
  ret i32 %t30
}

define linkonce_odr dso_local i32 @"?f@X@@QEBAHPEAH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v14 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v14, align 8
  %t0 = load ptr, ptr %v14, align 8
  %t1 = icmp ne ptr %t0, null
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load ptr, ptr %v14, align 8
  br label %L3
L2:
  %t3 = load ptr, ptr %this.addr, align 8
  br label %L3
L3:
  %t4 = phi ptr [ %t2, %L1 ], [ %t3, %L2 ]
  %t5 = load i32, ptr %t4, align 4
  ret i32 %t5
}

$"?f@X@@QEBAHPEAH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Smart@@QEAA@PEAH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v31 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v31, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v31, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Smart@@QEAA@PEAH@Z" = comdat any

define linkonce_odr dso_local ptr @"??$same@H@@YAPEAHPEAH@Z"(ptr %a0) comdat {
L0:
  %v36 = alloca ptr, align 8
  store ptr %a0, ptr %v36, align 8
  %t0 = load ptr, ptr %v36, align 8
  ret ptr %t0
}

$"??$same@H@@YAPEAHPEAH@Z" = comdat any

@.str.0 = private unnamed_addr constant [2 x i8] c"a\00", align 1

@.str.1 = private unnamed_addr constant [2 x i8] c"b\00", align 1

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

