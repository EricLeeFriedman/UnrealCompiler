target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?p1@@3P6QXPEAH@ZEA" = dso_local global ptr null, align 8

@"?p2@@3P6AXPEAH@ZEA" = dso_local global ptr null, align 8

define dso_local ptr @"??0S@@QEAA@H@Z"(ptr %this, i32 %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v42 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v42, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v42, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

define dso_local void @"??1S@@QEAA@XZ"(ptr %this) {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %this.addr, align 8
  ret void
}

define dso_local i32 @"??BS@@QEAAHXZ"(ptr %this) {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local x86_vectorcallcc i32 @"?m@S@@QEAQHH@Z"(ptr %this, i32 %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v46 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v46, align 4
  %t0 = load i32, ptr %v46, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

define dso_local x86_vectorcallcc i32 @"?k@S@@QEAQHH@Z"(ptr %this, i32 %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v48 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v48, align 4
  %t0 = load i32, ptr %v48, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = mul nsw i32 %t0, %t2
  ret i32 %t3
}

define dso_local x86_vectorcallcc float @"?a@@YQMM@Z"(float %a0) {
L0:
  %v50 = alloca float, align 4
  store float %a0, ptr %v50, align 4
  %t0 = load float, ptr %v50, align 4
  %t1 = sitofp i32 1 to float
  %t2 = fadd float %t0, %t1
  ret float %t2
}

define dso_local x86_vectorcallcc float @"?b@@YQMM@Z"(float %a0) {
L0:
  %v52 = alloca float, align 4
  store float %a0, ptr %v52, align 4
  %t0 = load float, ptr %v52, align 4
  %t1 = sitofp i32 2 to float
  %t2 = fadd float %t0, %t1
  ret float %t2
}

define dso_local float @"?c@@YAMM@Z"(float %a0) {
L0:
  %v54 = alloca float, align 4
  store float %a0, ptr %v54, align 4
  %t0 = load float, ptr %v54, align 4
  %t1 = sitofp i32 3 to float
  %t2 = fadd float %t0, %t1
  ret float %t2
}

define dso_local float @"?d@@YAMM@Z"(float %a0) {
L0:
  %v56 = alloca float, align 4
  store float %a0, ptr %v56, align 4
  %t0 = load float, ptr %v56, align 4
  %t1 = sitofp i32 4 to float
  %t2 = fadd float %t0, %t1
  ret float %t2
}

define dso_local x86_vectorcallcc ptr @"?ret@@YQPEAMPEAM@Z"(ptr %a0) {
L0:
  %v58 = alloca ptr, align 8
  store ptr %a0, ptr %v58, align 8
  %t0 = load ptr, ptr %v58, align 8
  ret ptr %t0
}

define dso_local x86_vectorcallcc float @"?after@@YQMM@Z"(float %a0) {
L0:
  %v60 = alloca float, align 4
  store float %a0, ptr %v60, align 4
  %t0 = load float, ptr %v60, align 4
  %t1 = sitofp i32 5 to float
  %t2 = fadd float %t0, %t1
  ret float %t2
}

define dso_local i32 @"?one@@YAHH@Z"(i32 %a0) {
L0:
  %v62 = alloca i32, align 4
  store i32 %a0, ptr %v62, align 4
  %t0 = load i32, ptr %v62, align 4
  %t1 = add nsw i32 %t0, 6
  ret i32 %t1
}

define dso_local x86_vectorcallcc i32 @"?two@@YQHH@Z"(i32 %a0) {
L0:
  %v64 = alloca i32, align 4
  store i32 %a0, ptr %v64, align 4
  %t0 = load i32, ptr %v64, align 4
  %t1 = add nsw i32 %t0, 7
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v71 = alloca float, align 4
  %v72 = alloca ptr, align 8
  %v73 = alloca ptr, align 8
  %v74 = alloca i32, align 4
  %v75 = alloca [4 x i8], align 4
  %v76 = alloca i32, align 4
  %t0 = sitofp i32 1 to float
  %t1 = call x86_vectorcallcc float @"?a@@YQMM@Z"(float %t0)
  %t2 = sitofp i32 2 to float
  %t3 = call x86_vectorcallcc float @"?b@@YQMM@Z"(float %t2)
  %t4 = sitofp i32 10 to float
  %t5 = fmul float %t3, %t4
  %t6 = fadd float %t1, %t5
  %t7 = sitofp i32 3 to float
  %t8 = call float @"?c@@YAMM@Z"(float %t7)
  %t9 = sitofp i32 100 to float
  %t10 = fmul float %t8, %t9
  %t11 = fadd float %t6, %t10
  %t12 = sitofp i32 4 to float
  %t13 = call float @"?d@@YAMM@Z"(float %t12)
  %t14 = sitofp i32 1000 to float
  %t15 = fmul float %t13, %t14
  %t16 = fadd float %t11, %t15
  store float %t16, ptr %v71, align 4
  %t17 = call x86_vectorcallcc ptr @"?ret@@YQPEAMPEAM@Z"(ptr %v71)
  %t18 = load float, ptr %t17, align 4
  %t19 = load float, ptr %v71, align 4
  %t20 = call x86_vectorcallcc float @"?after@@YQMM@Z"(float %t19)
  %t21 = fadd float %t18, %t20
  %t22 = load float, ptr %v71, align 4
  %t23 = fadd float %t22, %t21
  store float %t23, ptr %v71, align 4
  store ptr @"?two@@YQHH@Z", ptr %v72, align 8
  store ptr @"?two@@YQHH@Z", ptr %v73, align 8
  %t24 = load ptr, ptr %v72, align 8
  %t25 = call x86_vectorcallcc i32 %t24(i32 1)
  %t26 = load ptr, ptr %v73, align 8
  %t27 = call x86_vectorcallcc i32 %t26(i32 2)
  %t28 = mul nsw i32 %t27, 100
  %t29 = add nsw i32 %t25, %t28
  store i32 %t29, ptr %v74, align 4
  store ptr @"?add@@YQXPEAH@Z", ptr @"?p1@@3P6QXPEAH@ZEA", align 8
  store ptr @"?twice@@YAXPEAH@Z", ptr @"?p2@@3P6AXPEAH@ZEA", align 8
  %t30 = load ptr, ptr @"?p1@@3P6QXPEAH@ZEA", align 8
  call x86_vectorcallcc void %t30(ptr %v74)
  %t31 = load ptr, ptr @"?p2@@3P6AXPEAH@ZEA", align 8
  call void %t31(ptr %v74)
  %t32 = call ptr @"??0S@@QEAA@H@Z"(ptr %v75, i32 3)
  %t33 = call i32 @"??BS@@QEAAHXZ"(ptr %v75)
  store i32 %t33, ptr %v76, align 4
  %t34 = load i32, ptr %v74, align 4
  %t35 = mul nsw i32 %t34, 1000
  %t36 = load float, ptr %v71, align 4
  %t37 = fptosi float %t36 to i32
  %t38 = add nsw i32 %t35, %t37
  %t39 = load i32, ptr %v76, align 4
  %t40 = mul nsw i32 %t39, 100000
  %t41 = add nsw i32 %t38, %t40
  %t42 = call x86_vectorcallcc i32 @"?m@S@@QEAQHH@Z"(ptr %v75, i32 2)
  %t43 = mul nsw i32 %t42, 1000000
  %t44 = add nsw i32 %t41, %t43
  %t45 = call x86_vectorcallcc i32 @"?k@S@@QEAQHH@Z"(ptr %v75, i32 2)
  %t46 = mul nsw i32 %t45, 10000000
  %t47 = add nsw i32 %t44, %t46
  call void @"??1S@@QEAA@XZ"(ptr %v75)
  ret i32 %t47
}

define internal x86_vectorcallcc void @"?add@@YQXPEAH@Z"(ptr %a0) {
L0:
  %v66 = alloca ptr, align 8
  store ptr %a0, ptr %v66, align 8
  %t0 = load ptr, ptr %v66, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr %t0, align 4
  ret void
}

define internal void @"?twice@@YAXPEAH@Z"(ptr %a0) {
L0:
  %v68 = alloca ptr, align 8
  store ptr %a0, ptr %v68, align 8
  %t0 = load ptr, ptr %v68, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 2
  store i32 %t2, ptr %t0, align 4
  ret void
}

