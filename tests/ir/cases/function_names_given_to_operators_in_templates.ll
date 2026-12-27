target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?fo@@YAHH@Z"(i32 %a0) {
L0:
  %v67 = alloca i32, align 4
  store i32 %a0, ptr %v67, align 4
  %t0 = load i32, ptr %v67, align 4
  %t1 = mul nsw i32 %t0, 2
  ret i32 %t1
}

define dso_local i32 @"?fo@@YAH_J@Z"(i64 %a0) {
L0:
  %v69 = alloca i64, align 8
  store i64 %a0, ptr %v69, align 8
  %t0 = sub nsw i32 0, 1
  ret i32 %t0
}

define dso_local i32 @"?check@@YAHHH@Z"(i32 %a0, i32 %a1) {
L0:
  %v71 = alloca i32, align 4
  %v72 = alloca i32, align 4
  store i32 %a0, ptr %v71, align 4
  store i32 %a1, ptr %v72, align 4
  %t0 = load i32, ptr %v71, align 4
  %t1 = load i32, ptr %v72, align 4
  %t2 = icmp eq i32 %t0, %t1
  br i1 %t2, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t3 = phi i32 [ 0, %L1 ], [ 1, %L2 ]
  ret i32 %t3
}

define dso_local i32 @"?friends@@YAHXZ"() {
L0:
  %v85 = alloca [4 x i8], align 4
  %v86 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v85, i8 0, i64 4, i1 false)
  store i32 1, ptr %v85, align 4
  store i32 0, ptr %v86, align 4
  %t0 = call ptr @"??6@YAAEAUN@@AEAU0@P6AHH@Z@Z"(ptr %v85, ptr @"?fo@@YAHH@Z")
  %t1 = load i32, ptr %v85, align 4
  %t2 = call i32 @"?check@@YAHHH@Z"(i32 %t1, i32 8)
  %t3 = load i32, ptr %v86, align 4
  %t4 = add nsw i32 %t3, %t2
  store i32 %t4, ptr %v86, align 4
  %t5 = call ptr @"??6@YAAEAUN@@AEAU0@P6AHH@Z@Z"(ptr %v85, ptr @"??$tf@H@@YAHH@Z")
  %t6 = load i32, ptr %v85, align 4
  %t7 = call i32 @"?check@@YAHHH@Z"(i32 %t6, i32 9)
  %t8 = load i32, ptr %v86, align 4
  %t9 = add nsw i32 %t8, %t7
  store i32 %t9, ptr %v86, align 4
  %t10 = call ptr @"??6@YAAEAUN@@AEAU0@P6AHH@Z@Z"(ptr %v85, ptr @"??$tf@H@@YAHH@Z")
  %t11 = call ptr @"??6@YAAEAUN@@AEAU0@P6AHH@Z@Z"(ptr %t10, ptr @"?fo@@YAHH@Z")
  %t12 = load i32, ptr %v85, align 4
  %t13 = call i32 @"?check@@YAHHH@Z"(i32 %t12, i32 8)
  %t14 = load i32, ptr %v86, align 4
  %t15 = add nsw i32 %t14, %t13
  store i32 %t15, ptr %v86, align 4
  %t16 = load i32, ptr %v86, align 4
  %t17 = call i32 @"??G@YAHAEBUN@@P6AHH@Z@Z"(ptr %v85, ptr @"?fo@@YAHH@Z")
  %t18 = call i32 @"?check@@YAHHH@Z"(i32 %t17, i32 6)
  %t19 = add nsw i32 %t16, %t18
  %t20 = call i32 @"??G@YAHAEBUN@@P6AHH@Z@Z"(ptr %v85, ptr @"??$tf@H@@YAHH@Z")
  %t21 = call i32 @"?check@@YAHHH@Z"(i32 %t20, i32 2)
  %t22 = add nsw i32 %t19, %t21
  ret i32 %t22
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v88 = alloca i32, align 4
  %v89 = alloca [4 x i8], align 4
  store i32 0, ptr %v88, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v89, i8 0, i64 4, i1 false)
  %t0 = call ptr @"??4A@@QEAAAEAU0@P6AHH@Z@Z"(ptr %v89, ptr @"??$tf@H@@YAHH@Z")
  %t1 = load i32, ptr %v89, align 4
  %t2 = call i32 @"?check@@YAHHH@Z"(i32 %t1, i32 8)
  %t3 = load i32, ptr %v88, align 4
  %t4 = add nsw i32 %t3, %t2
  store i32 %t4, ptr %v88, align 4
  %t5 = call ptr @"??4A@@QEAAAEAU0@P6AHH@Z@Z"(ptr %v89, ptr @"?fo@@YAHH@Z")
  %t6 = load i32, ptr %v89, align 4
  %t7 = call i32 @"?check@@YAHHH@Z"(i32 %t6, i32 6)
  %t8 = load i32, ptr %v88, align 4
  %t9 = add nsw i32 %t8, %t7
  store i32 %t9, ptr %v88, align 4
  %t10 = load i32, ptr %v88, align 4
  %t11 = call i32 @"??$inside@UA@@@@YAHXZ"()
  %t12 = mul nsw i32 %t11, 10
  %t13 = add nsw i32 %t10, %t12
  %t14 = call i32 @"??$member@H@@YAHXZ"()
  %t15 = mul nsw i32 %t14, 100
  %t16 = add nsw i32 %t13, %t15
  %t17 = call i32 @"?friends@@YAHXZ"()
  %t18 = mul nsw i32 %t17, 1000
  %t19 = add nsw i32 %t16, %t18
  ret i32 %t19
}

define linkonce_odr dso_local ptr @"??6@YAAEAUN@@AEAU0@P6AHH@Z@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v54 = alloca ptr, align 8
  %v56 = alloca ptr, align 8
  store ptr %a0, ptr %v54, align 8
  store ptr %a1, ptr %v56, align 8
  %t0 = load ptr, ptr %v56, align 8
  %t1 = call i32 %t0(i32 4)
  %t2 = load ptr, ptr %v54, align 8
  store i32 %t1, ptr %t2, align 4
  %t3 = load ptr, ptr %v54, align 8
  ret ptr %t3
}

$"??6@YAAEAUN@@AEAU0@P6AHH@Z@Z" = comdat any

define linkonce_odr dso_local i32 @"??$tf@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v64 = alloca i32, align 4
  store i32 %a0, ptr %v64, align 4
  %t0 = load i32, ptr %v64, align 4
  %t1 = add nsw i32 %t0, 5
  ret i32 %t1
}

$"??$tf@H@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??G@YAHAEBUN@@P6AHH@Z@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v58 = alloca ptr, align 8
  %v60 = alloca ptr, align 8
  store ptr %a0, ptr %v58, align 8
  store ptr %a1, ptr %v60, align 8
  %t0 = load ptr, ptr %v58, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v60, align 8
  %t3 = call i32 %t2(i32 1)
  %t4 = sub nsw i32 %t1, %t3
  ret i32 %t4
}

$"??G@YAHAEBUN@@P6AHH@Z@Z" = comdat any

define linkonce_odr dso_local ptr @"??4A@@QEAAAEAU0@P6AHH@Z@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v31 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v31, align 8
  %t0 = load ptr, ptr %v31, align 8
  %t1 = call i32 %t0(i32 3)
  %t2 = load ptr, ptr %this.addr, align 8
  store i32 %t1, ptr %t2, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??4A@@QEAAAEAU0@P6AHH@Z@Z" = comdat any

define linkonce_odr dso_local i32 @"??$inside@UA@@@@YAHXZ"() comdat {
L0:
  %v77 = alloca [4 x i8], align 4
  %v78 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v77, i8 0, i64 4, i1 false)
  store i32 0, ptr %v78, align 4
  %t0 = call ptr @"??4A@@QEAAAEAU0@P6AHH@Z@Z"(ptr %v77, ptr @"??$tf@H@@YAHH@Z")
  %t1 = load i32, ptr %v77, align 4
  %t2 = call i32 @"?check@@YAHHH@Z"(i32 %t1, i32 8)
  %t3 = load i32, ptr %v78, align 4
  %t4 = add nsw i32 %t3, %t2
  store i32 %t4, ptr %v78, align 4
  %t5 = call ptr @"??4A@@QEAAAEAU0@P6AHH@Z@Z"(ptr %v77, ptr @"?fo@@YAHH@Z")
  %t6 = load i32, ptr %v77, align 4
  %t7 = call i32 @"?check@@YAHHH@Z"(i32 %t6, i32 6)
  %t8 = load i32, ptr %v78, align 4
  %t9 = add nsw i32 %t8, %t7
  store i32 %t9, ptr %v78, align 4
  %t10 = call ptr @"??4A@@QEAAAEAU0@P6AHH@Z@Z"(ptr %v77, ptr @"??$tf@H@@YAHH@Z")
  %t11 = load i32, ptr %v77, align 4
  %t12 = call i32 @"?check@@YAHHH@Z"(i32 %t11, i32 8)
  %t13 = load i32, ptr %v78, align 4
  %t14 = add nsw i32 %t13, %t12
  store i32 %t14, ptr %v78, align 4
  %t15 = call ptr @"??4A@@QEAAAEAU0@P6AHH@Z@Z"(ptr %v77, ptr @"?fo@@YAHH@Z")
  %t16 = load i32, ptr %v77, align 4
  %t17 = call i32 @"?check@@YAHHH@Z"(i32 %t16, i32 6)
  %t18 = load i32, ptr %v78, align 4
  %t19 = add nsw i32 %t18, %t17
  store i32 %t19, ptr %v78, align 4
  %t20 = call ptr @"??YA@@QEAAAEAU0@P6AHH@Z@Z"(ptr %v77, ptr @"?fo@@YAHH@Z")
  %t21 = load i32, ptr %v77, align 4
  %t22 = call i32 @"?check@@YAHHH@Z"(i32 %t21, i32 12)
  %t23 = load i32, ptr %v78, align 4
  %t24 = add nsw i32 %t23, %t22
  store i32 %t24, ptr %v78, align 4
  %t25 = call ptr @"??YA@@QEAAAEAU0@P6AHH@Z@Z"(ptr %v77, ptr @"??$tf@H@@YAHH@Z")
  %t26 = load i32, ptr %v77, align 4
  %t27 = call i32 @"?check@@YAHHH@Z"(i32 %t26, i32 20)
  %t28 = load i32, ptr %v78, align 4
  %t29 = add nsw i32 %t28, %t27
  store i32 %t29, ptr %v78, align 4
  %t30 = load i32, ptr %v78, align 4
  ret i32 %t30
}

$"??$inside@UA@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$member@H@@YAHXZ"() comdat {
L0:
  %v82 = alloca [8 x i8], align 8
  %v83 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v82, i8 0, i64 8, i1 false)
  %t0 = call ptr @"??4?$F@H@@QEAAAEAU0@P6AHH@Z@Z"(ptr %v82, ptr @"??$tf@H@@YAHH@Z")
  %t1 = load ptr, ptr %v82, align 8
  %t2 = call i32 %t1(i32 1)
  %t3 = call i32 @"?check@@YAHHH@Z"(i32 %t2, i32 6)
  store i32 %t3, ptr %v83, align 4
  %t4 = call ptr @"??4?$F@H@@QEAAAEAU0@P6AHH@Z@Z"(ptr %v82, ptr @"?fo@@YAHH@Z")
  %t5 = load i32, ptr %v83, align 4
  %t6 = sext i32 4 to i64
  %t7 = icmp eq i64 4, %t6
  br i1 %t7, label %L1, label %L2
L1:
  br label %L3
L2:
  %t8 = sub nsw i32 0, 1
  br label %L3
L3:
  %t9 = phi i32 [ 2, %L1 ], [ %t8, %L2 ]
  %t10 = load ptr, ptr %v82, align 8
  %t11 = call i32 %t10(i32 1)
  %t12 = call i32 @"?check@@YAHHH@Z"(i32 %t11, i32 %t9)
  %t13 = add nsw i32 %t5, %t12
  ret i32 %t13
}

$"??$member@H@@YAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??YA@@QEAAAEAU0@P6AHH@Z@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v34 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v34, align 8
  %t0 = load ptr, ptr %v34, align 8
  %t1 = call i32 %t0(i32 3)
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, %t1
  store i32 %t4, ptr %t2, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??YA@@QEAAAEAU0@P6AHH@Z@Z" = comdat any

define linkonce_odr dso_local ptr @"??4?$F@H@@QEAAAEAU0@P6AHH@Z@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v50 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v50, align 8
  %t0 = load ptr, ptr %v50, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store ptr %t0, ptr %t1, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??4?$F@H@@QEAAAEAU0@P6AHH@Z@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

