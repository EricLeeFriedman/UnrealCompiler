target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local ptr @"?where@@YAPEAP6QHH@ZPEAP6QHH@Z@Z"(ptr %a0) {
L0:
  %v21 = alloca ptr, align 8
  store ptr %a0, ptr %v21, align 8
  %t0 = load ptr, ptr %v21, align 8
  ret ptr %t0
}

define dso_local i64 @"?boxed@@YA?AU?$Box@P6QHH@Z@@MM@Z"(float %a0, float %a1) {
L0:
  %m0 = alloca [8 x i8], align 8
  %v24 = alloca float, align 4
  %v25 = alloca float, align 4
  store float %a0, ptr %v24, align 4
  store float %a1, ptr %v25, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 8, i1 false)
  %t0 = load float, ptr %v24, align 4
  %t1 = load float, ptr %v25, align 4
  %t2 = fcmp olt float %t0, %t1
  br i1 %t2, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t3 = phi ptr [ @"?triple@@YQHH@Z", %L1 ], [ null, %L2 ]
  store ptr %t3, ptr %m0, align 8
  %t4 = load i64, ptr %m0, align 8
  ret i64 %t4
}

define dso_local ptr @"?also@@YAPEAP6QHH@ZPEAP6QHH@Z@Z"(ptr %a0) {
L0:
  %v28 = alloca ptr, align 8
  store ptr %a0, ptr %v28, align 8
  %t0 = load ptr, ptr %v28, align 8
  ret ptr %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [4 x i8], align 4
  %v41 = alloca ptr, align 8
  %v42 = alloca i32, align 4
  %v43 = alloca i32, align 4
  store ptr @"?triple@@YQHH@Z", ptr %v41, align 8
  store i32 5, ptr %v42, align 4
  %t0 = call ptr @"?where@@YAPEAP6QHH@ZPEAP6QHH@Z@Z"(ptr %v41)
  %t1 = load ptr, ptr %t0, align 8
  %t2 = call x86_vectorcallcc i32 %t1(i32 2)
  store i32 %t2, ptr %v43, align 4
  %t3 = load i32, ptr %v43, align 4
  %t4 = mul nsw i32 %t3, 100
  %t5 = call i64 @"?boxed@@YA?AU?$Box@P6QHH@Z@@MM@Z"(float 0x3FF0000000000000, float 0x4000000000000000)
  store i64 %t5, ptr %m0, align 8
  %t6 = load ptr, ptr %m0, align 8
  %t7 = call x86_vectorcallcc i32 %t6(i32 3)
  %t8 = add nsw i32 %t4, %t7
  store i32 %t8, ptr %v43, align 4
  %t9 = load i32, ptr %v43, align 4
  %t10 = mul nsw i32 %t9, 100
  %t11 = call ptr @"?also@@YAPEAP6QHH@ZPEAP6QHH@Z@Z"(ptr %v41)
  %t12 = load ptr, ptr %t11, align 8
  %t13 = call x86_vectorcallcc i32 %t12(i32 4)
  %t14 = add nsw i32 %t10, %t13
  store i32 %t14, ptr %v43, align 4
  %t15 = load i32, ptr %v43, align 4
  %t16 = mul nsw i32 %t15, 100
  %t17 = call ptr @"??0Named@@QEAA@PEAHH@Z"(ptr %m1, ptr %v42, i32 1)
  %t18 = load i32, ptr %m1, align 4
  %t19 = add nsw i32 %t16, %t18
  store i32 %t19, ptr %v43, align 4
  %t20 = load i32, ptr %v43, align 4
  ret i32 %t20
}

define dso_local x86_vectorcallcc zeroext i1 @"??O@YQ_NUNamed@@0@Z"(i32 %a0, i32 %a1) {
L0:
  %v44 = alloca [4 x i8], align 4
  %v45 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v44, align 4
  store i32 %a1, ptr %v45, align 4
  %t0 = icmp eq ptr %v44, %v45
  ret i1 %t0
}

define dso_local x86_vectorcallcc zeroext i1 @"??M@YQ_NUNamed@@0@Z"(i32 %a0, i32 %a1) {
L0:
  %v47 = alloca [4 x i8], align 4
  %v48 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v47, align 4
  store i32 %a1, ptr %v48, align 4
  %t0 = icmp ne ptr %v47, %v48
  ret i1 %t0
}

define dso_local ptr @"?pointer_to@@YAP6QMM@ZM@Z"(float %a0) {
L0:
  %v50 = alloca float, align 4
  store float %a0, ptr %v50, align 4
  ret ptr null
}

define dso_local ptr @"?member_of@@YAP8Named@@EAQMM@ZM@Z"(float %a0) {
L0:
  %v53 = alloca float, align 4
  store float %a0, ptr %v53, align 4
  ret ptr null
}

define dso_local x86_vectorcallcc ptr @"?trailing@@YQP6AMM@ZM@Z"(float %a0) {
L0:
  %v56 = alloca float, align 4
  store float %a0, ptr %v56, align 4
  ret ptr null
}

define internal x86_vectorcallcc i32 @"?triple@@YQHH@Z"(i32 %a0) {
L0:
  %v13 = alloca i32, align 4
  store i32 %a0, ptr %v13, align 4
  %t0 = load i32, ptr %v13, align 4
  %t1 = mul nsw i32 %t0, 3
  ret i32 %t1
}

define linkonce_odr dso_local ptr @"??0Named@@QEAA@PEAHH@Z"(ptr %this, ptr %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v37 = alloca ptr, align 8
  %v38 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v37, align 8
  store i32 %a1, ptr %v38, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v37, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = load i32, ptr %v38, align 4
  %t5 = add nsw i32 %t3, %t4
  store i32 %t5, ptr %t1, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0Named@@QEAA@PEAHH@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

