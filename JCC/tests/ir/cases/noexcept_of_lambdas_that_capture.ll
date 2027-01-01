target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?loud@@YAHXZ"() {
L0:
  ret i32 1
}

define dso_local void @"?make@@YA?AUCo@@XZ"(ptr sret([1 x i8]) align 1 %ret) {
L0:
  %t0 = call ptr @"??0Co@@QEAA@XZ"(ptr %ret)
  ret void
}

define dso_local void @"?make_quiet@@YA?AUCo@@XZ"(ptr sret([1 x i8]) align 1 %ret) {
L0:
  %t0 = call ptr @"??0Co@@QEAA@XZ"(ptr %ret)
  ret void
}

define internal void @"lambda.0"(ptr %closure) {
L0:
  %v36 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v36, align 8
  ret void
}

define internal void @"lambda.1"(ptr %closure) {
L0:
  %v37 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v37, align 8
  ret void
}

define dso_local i32 @"?copies@@YAHUCo@@U1@UCc@@UCq@@H@Z"(ptr %a0, ptr %a1, ptr %a2, ptr %a3, i32 %a4) {
L0:
  %v34 = alloca ptr, align 8
  %v35 = alloca ptr, align 8
  %v36 = alloca ptr, align 8
  %v37 = alloca ptr, align 8
  %v38 = alloca i32, align 4
  %v40 = alloca [2 x [4 x i8]], align 4
  %v41 = alloca [2 x [1 x i8]], align 1
  %v42 = alloca [4 x i8], align 4
  %v43 = alloca [1 x i8], align 1
  %v44 = alloca [25 x i32], align 4
  %v63 = alloca i32, align 4
  %v64 = alloca i32, align 4
  store ptr %a0, ptr %v34, align 8
  store ptr %a1, ptr %v35, align 8
  store ptr %a2, ptr %v36, align 8
  store ptr %a3, ptr %v37, align 8
  store i32 %a4, ptr %v38, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v40, i8 0, i64 8, i1 false)
  %t0 = load ptr, ptr %v36, align 8
  %t1 = call ptr @"??0Cc@@QEAA@AEBU0@@Z"(ptr %v40, ptr %t0)
  %t2 = getelementptr inbounds i8, ptr %v40, i64 4
  %t3 = load ptr, ptr %v36, align 8
  %t4 = call ptr @"??0Cc@@QEAA@AEBU0@@Z"(ptr %t2, ptr %t3)
  call void @llvm.memset.p0.i64(ptr align 1 %v41, i8 0, i64 2, i1 false)
  %t5 = load ptr, ptr %v37, align 8
  %t6 = call ptr @"??0Cq@@QEAA@AEBU0@@Z"(ptr %v41, ptr %t5)
  %t7 = getelementptr inbounds i8, ptr %v41, i64 1
  %t8 = load ptr, ptr %v37, align 8
  %t9 = call ptr @"??0Cq@@QEAA@AEBU0@@Z"(ptr %t7, ptr %t8)
  %t10 = load ptr, ptr %v36, align 8
  %t11 = call ptr @"??0Cc@@QEAA@AEBU0@@Z"(ptr %v42, ptr %t10)
  %t12 = load ptr, ptr %v37, align 8
  %t13 = call ptr @"??0Cq@@QEAA@AEBU0@@Z"(ptr %v43, ptr %t12)
  call void @llvm.memset.p0.i64(ptr align 4 %v44, i8 0, i64 100, i1 false)
  %t14 = zext i1 true to i32
  store i32 %t14, ptr %v44, align 4
  %t15 = getelementptr inbounds i8, ptr %v44, i64 4
  %t16 = zext i1 false to i32
  store i32 %t16, ptr %t15, align 4
  %t17 = getelementptr inbounds i8, ptr %v44, i64 8
  %t18 = zext i1 true to i32
  store i32 %t18, ptr %t17, align 4
  %t19 = getelementptr inbounds i8, ptr %v44, i64 12
  %t20 = zext i1 false to i32
  store i32 %t20, ptr %t19, align 4
  %t21 = getelementptr inbounds i8, ptr %v44, i64 16
  %t22 = zext i1 false to i32
  store i32 %t22, ptr %t21, align 4
  %t23 = getelementptr inbounds i8, ptr %v44, i64 20
  %t24 = zext i1 true to i32
  store i32 %t24, ptr %t23, align 4
  %t25 = getelementptr inbounds i8, ptr %v44, i64 24
  %t26 = zext i1 true to i32
  store i32 %t26, ptr %t25, align 4
  %t27 = getelementptr inbounds i8, ptr %v44, i64 28
  %t28 = zext i1 false to i32
  store i32 %t28, ptr %t27, align 4
  %t29 = getelementptr inbounds i8, ptr %v44, i64 32
  %t30 = zext i1 true to i32
  store i32 %t30, ptr %t29, align 4
  %t31 = getelementptr inbounds i8, ptr %v44, i64 36
  %t32 = zext i1 false to i32
  store i32 %t32, ptr %t31, align 4
  %t33 = getelementptr inbounds i8, ptr %v44, i64 40
  %t34 = zext i1 true to i32
  store i32 %t34, ptr %t33, align 4
  %t35 = getelementptr inbounds i8, ptr %v44, i64 44
  %t36 = zext i1 false to i32
  store i32 %t36, ptr %t35, align 4
  %t37 = getelementptr inbounds i8, ptr %v44, i64 48
  %t38 = zext i1 true to i32
  store i32 %t38, ptr %t37, align 4
  %t39 = getelementptr inbounds i8, ptr %v44, i64 52
  %t40 = zext i1 false to i32
  store i32 %t40, ptr %t39, align 4
  %t41 = getelementptr inbounds i8, ptr %v44, i64 56
  %t42 = zext i1 true to i32
  store i32 %t42, ptr %t41, align 4
  %t43 = getelementptr inbounds i8, ptr %v44, i64 60
  %t44 = zext i1 true to i32
  store i32 %t44, ptr %t43, align 4
  %t45 = getelementptr inbounds i8, ptr %v44, i64 64
  %t46 = zext i1 true to i32
  store i32 %t46, ptr %t45, align 4
  %t47 = getelementptr inbounds i8, ptr %v44, i64 68
  %t48 = zext i1 false to i32
  store i32 %t48, ptr %t47, align 4
  %t49 = getelementptr inbounds i8, ptr %v44, i64 72
  %t50 = zext i1 true to i32
  store i32 %t50, ptr %t49, align 4
  %t51 = getelementptr inbounds i8, ptr %v44, i64 76
  %t52 = zext i1 false to i32
  store i32 %t52, ptr %t51, align 4
  %t53 = getelementptr inbounds i8, ptr %v44, i64 80
  %t54 = zext i1 true to i32
  store i32 %t54, ptr %t53, align 4
  %t55 = getelementptr inbounds i8, ptr %v44, i64 84
  %t56 = zext i1 false to i32
  store i32 %t56, ptr %t55, align 4
  %t57 = getelementptr inbounds i8, ptr %v44, i64 88
  %t58 = zext i1 true to i32
  store i32 %t58, ptr %t57, align 4
  %t59 = getelementptr inbounds i8, ptr %v44, i64 92
  %t60 = zext i1 false to i32
  store i32 %t60, ptr %t59, align 4
  %t61 = getelementptr inbounds i8, ptr %v44, i64 96
  %t62 = zext i1 true to i32
  store i32 %t62, ptr %t61, align 4
  store i32 0, ptr %v63, align 4
  store i32 0, ptr %v64, align 4
  br label %L1
L1:
  %t63 = load i32, ptr %v64, align 4
  %t64 = icmp slt i32 %t63, 25
  br i1 %t64, label %L2, label %L4
L2:
  %t65 = load i32, ptr %v63, align 4
  %t66 = mul nsw i32 %t65, 2
  %t67 = load i32, ptr %v64, align 4
  %t68 = sext i32 %t67 to i64
  %t69 = mul i64 %t68, 4
  %t70 = getelementptr inbounds i8, ptr %v44, i64 %t69
  %t71 = load i32, ptr %t70, align 4
  %t72 = add nsw i32 %t66, %t71
  store i32 %t72, ptr %v63, align 4
  br label %L3
L3:
  %t73 = load i32, ptr %v64, align 4
  %t74 = add nsw i32 %t73, 1
  store i32 %t74, ptr %v64, align 4
  br label %L1
L4:
  %t75 = load i32, ptr %v63, align 4
  ret i32 %t75
}

define dso_local i32 @"?initialized@@YAHAEAUCo@@@Z"(ptr %a0) {
L0:
  %v65 = alloca ptr, align 8
  %v67 = alloca [10 x i32], align 4
  %v78 = alloca i32, align 4
  %v79 = alloca i32, align 4
  store ptr %a0, ptr %v65, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v67, i8 0, i64 40, i1 false)
  %t0 = zext i1 true to i32
  store i32 %t0, ptr %v67, align 4
  %t1 = getelementptr inbounds i8, ptr %v67, i64 4
  %t2 = zext i1 true to i32
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %v67, i64 8
  %t4 = zext i1 false to i32
  store i32 %t4, ptr %t3, align 4
  %t5 = getelementptr inbounds i8, ptr %v67, i64 12
  %t6 = zext i1 false to i32
  store i32 %t6, ptr %t5, align 4
  %t7 = getelementptr inbounds i8, ptr %v67, i64 16
  %t8 = zext i1 true to i32
  store i32 %t8, ptr %t7, align 4
  %t9 = getelementptr inbounds i8, ptr %v67, i64 20
  %t10 = zext i1 false to i32
  store i32 %t10, ptr %t9, align 4
  %t11 = getelementptr inbounds i8, ptr %v67, i64 24
  %t12 = zext i1 true to i32
  store i32 %t12, ptr %t11, align 4
  %t13 = getelementptr inbounds i8, ptr %v67, i64 28
  %t14 = zext i1 false to i32
  store i32 %t14, ptr %t13, align 4
  %t15 = getelementptr inbounds i8, ptr %v67, i64 32
  %t16 = zext i1 true to i32
  store i32 %t16, ptr %t15, align 4
  %t17 = getelementptr inbounds i8, ptr %v67, i64 36
  %t18 = zext i1 false to i32
  store i32 %t18, ptr %t17, align 4
  store i32 0, ptr %v78, align 4
  store i32 0, ptr %v79, align 4
  br label %L1
L1:
  %t19 = load i32, ptr %v79, align 4
  %t20 = icmp slt i32 %t19, 10
  br i1 %t20, label %L2, label %L4
L2:
  %t21 = load i32, ptr %v78, align 4
  %t22 = mul nsw i32 %t21, 2
  %t23 = load i32, ptr %v79, align 4
  %t24 = sext i32 %t23 to i64
  %t25 = mul i64 %t24, 4
  %t26 = getelementptr inbounds i8, ptr %v67, i64 %t25
  %t27 = load i32, ptr %t26, align 4
  %t28 = add nsw i32 %t22, %t27
  store i32 %t28, ptr %v78, align 4
  br label %L3
L3:
  %t29 = load i32, ptr %v79, align 4
  %t30 = add nsw i32 %t29, 1
  store i32 %t30, ptr %v79, align 4
  br label %L1
L4:
  %t31 = load i32, ptr %v78, align 4
  ret i32 %t31
}

define linkonce_odr dso_local ptr @"??0Co@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0Co@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Cc@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v23 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v23, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v23, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0Cc@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Cq@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v29 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v29, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0Cq@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Cc@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 0, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0Cc@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0N@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0N@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Cq@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0Cq@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Co@@QEAA@AEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v18 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v18, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0Co@@QEAA@AEAU0@@Z" = comdat any

define linkonce_odr dso_local i32 @"?a@N@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 true to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 true to i32
  %t8 = mul nsw i32 8, %t7
  %t9 = add nsw i32 %t6, %t8
  ret i32 %t9
}

$"?a@N@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?b@N@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 false to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 true to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

$"?b@N@@QEBAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$Q@UCc@@@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call ptr @"??0Cc@@QEAA@XZ"(ptr %t1)
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$Q@UCc@@@@QEAA@XZ" = comdat any

define linkonce_odr dso_local i32 @"?d@?$Q@UCc@@@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = zext i1 false to i32
  ret i32 %t0
}

$"?d@?$Q@UCc@@@@QEAAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$Q@UCq@@@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call ptr @"??0Cq@@QEAA@XZ"(ptr %t1)
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$Q@UCq@@@@QEAA@XZ" = comdat any

define linkonce_odr dso_local i32 @"?d@?$Q@UCq@@@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = zext i1 true to i32
  ret i32 %t0
}

$"?d@?$Q@UCq@@@@QEAAHXZ" = comdat any

define internal i32 @"lambda.2"(ptr %closure) {
L0:
  %v85 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v85, align 8
  ret i32 1
}

define linkonce_odr dso_local void @"??$wrap@UCo@@@@YA?A_P$$QEAUCo@@@Z"(ptr sret([1 x i8]) align 1 %ret, ptr %a0) comdat {
L0:
  %v81 = alloca ptr, align 8
  store ptr %a0, ptr %v81, align 8
  %t0 = load ptr, ptr %v81, align 8
  %t1 = call ptr @"??0Co@@QEAA@$$QEAU0@@Z"(ptr %ret, ptr %t0)
  ret void
}

$"??$wrap@UCo@@@@YA?A_P$$QEAUCo@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Co@@QEAA@$$QEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v16 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v16, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0Co@@QEAA@$$QEAU0@@Z" = comdat any

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [4 x i8], align 4
  %m5 = alloca [1 x i8], align 1
  %m6 = alloca [1 x i8], align 1
  %v109 = alloca [1 x i8], align 1
  %v110 = alloca [4 x i8], align 4
  %v111 = alloca [4 x i8], align 4
  %v112 = alloca i32, align 4
  %t0 = call ptr @"??0Co@@QEAA@XZ"(ptr %v109)
  %t1 = call ptr @"??0Cc@@QEAA@XZ"(ptr %v110)
  %t2 = call ptr @"??0N@@QEAA@XZ"(ptr %v111)
  %t3 = call ptr @"??0Cq@@QEAA@XZ"(ptr %m0)
  %t4 = call ptr @"??0Cc@@QEAA@AEBU0@@Z"(ptr %m1, ptr %v110)
  %t5 = call ptr @"??0Co@@QEAA@AEAU0@@Z"(ptr %m2, ptr %v109)
  %t6 = call ptr @"??0Co@@QEAA@AEAU0@@Z"(ptr %m3, ptr %v109)
  %t7 = call i32 @"?copies@@YAHUCo@@U1@UCc@@UCq@@H@Z"(ptr %m3, ptr %m2, ptr %m1, ptr %m0, i32 1)
  %t8 = icmp eq i32 %t7, 21845845
  br i1 %t8, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t9 = phi i32 [ 0, %L1 ], [ 1, %L2 ]
  store i32 %t9, ptr %v112, align 4
  %t10 = call i32 @"?initialized@@YAHAEAUCo@@@Z"(ptr %v109)
  %t11 = icmp ne i32 %t10, 810
  br i1 %t11, label %L4, label %L5
L4:
  %t12 = load i32, ptr %v112, align 4
  %t13 = or i32 %t12, 2
  store i32 %t13, ptr %v112, align 4
  br label %L5
L5:
  %t14 = xor i1 true, true
  br i1 %t14, label %L7, label %L6
L6:
  br label %L7
L7:
  %t15 = phi i1 [ true, %L5 ], [ false, %L6 ]
  br i1 %t15, label %L8, label %L9
L8:
  %t16 = load i32, ptr %v112, align 4
  %t17 = or i32 %t16, 4
  store i32 %t17, ptr %v112, align 4
  br label %L9
L9:
  %t18 = call i32 @"?a@N@@QEAAHXZ"(ptr %v111)
  %t19 = icmp ne i32 %t18, 15
  br i1 %t19, label %L11, label %L10
L10:
  %t20 = call i32 @"?b@N@@QEBAHXZ"(ptr %v111)
  %t21 = icmp ne i32 %t20, 6
  br label %L11
L11:
  %t22 = phi i1 [ true, %L9 ], [ %t21, %L10 ]
  br i1 %t22, label %L12, label %L13
L12:
  %t23 = load i32, ptr %v112, align 4
  %t24 = or i32 %t23, 8
  store i32 %t24, ptr %v112, align 4
  br label %L13
L13:
  %t25 = call ptr @"??0?$Q@UCc@@@@QEAA@XZ"(ptr %m4)
  %t26 = call i32 @"?d@?$Q@UCc@@@@QEAAHXZ"(ptr %m4)
  %t27 = icmp ne i32 %t26, 0
  br i1 %t27, label %L15, label %L14
L14:
  %t28 = call ptr @"??0?$Q@UCq@@@@QEAA@XZ"(ptr %m5)
  %t29 = call i32 @"?d@?$Q@UCq@@@@QEAAHXZ"(ptr %m5)
  %t30 = icmp ne i32 %t29, 1
  br label %L15
L15:
  %t31 = phi i1 [ true, %L13 ], [ %t30, %L14 ]
  br i1 %t31, label %L16, label %L17
L16:
  %t32 = load i32, ptr %v112, align 4
  %t33 = or i32 %t32, 16
  store i32 %t33, ptr %v112, align 4
  br label %L17
L17:
  %t34 = load i32, ptr %v112, align 4
  call void @"??$wrap@UCo@@@@YA?A_P$$QEAUCo@@@Z"(ptr sret([1 x i8]) align 1 %m6, ptr %v109)
  %t35 = call i32 @"lambda.2"(ptr %m6)
  %t36 = add nsw i32 %t34, %t35
  %t37 = sub nsw i32 %t36, 1
  ret i32 %t37
}

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

