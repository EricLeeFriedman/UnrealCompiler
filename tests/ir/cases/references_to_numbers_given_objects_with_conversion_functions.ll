target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %m3 = alloca [8 x i8], align 8
  %m4 = alloca [8 x i8], align 8
  %m5 = alloca [8 x i8], align 8
  %v26 = alloca [4 x i8], align 4
  %v27 = alloca [8 x i8], align 8
  %v28 = alloca ptr, align 8
  %v29 = alloca ptr, align 8
  %v30 = alloca [16 x i8], align 8
  %v31 = alloca [2 x [4 x i8]], align 4
  %v32 = alloca i32, align 4
  %v33 = alloca ptr, align 8
  store i32 13, ptr %v26, align 4
  store double 0x4002000000000000, ptr %v27, align 8
  %t0 = call double @"??BCvD@@QEBANXZ"(ptr %v26)
  store double %t0, ptr %m0, align 8
  store ptr %m0, ptr %v28, align 8
  %t1 = call ptr @"??BCvL@@QEAAAEANXZ"(ptr %v27)
  store ptr %t1, ptr %v29, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v30, i8 0, i64 16, i1 false)
  store i32 1, ptr %v30, align 4
  %t2 = getelementptr inbounds i8, ptr %v30, i64 8
  %t3 = call double @"??BCvD@@QEBANXZ"(ptr %v26)
  store double %t3, ptr %m1, align 8
  store ptr %m1, ptr %t2, align 8
  store i32 13, ptr %v31, align 4
  %t4 = getelementptr inbounds i8, ptr %v31, i64 4
  store i32 13, ptr %t4, align 4
  store i32 0, ptr %v32, align 4
  store ptr %v31, ptr %m2, align 8
  %t5 = getelementptr inbounds i8, ptr %v31, i64 8
  store ptr %t5, ptr %m3, align 8
  br label %L1
L1:
  %t6 = load ptr, ptr %m2, align 8
  %t7 = load ptr, ptr %m3, align 8
  %t8 = icmp ne ptr %t6, %t7
  br i1 %t8, label %L2, label %L4
L2:
  %t9 = load ptr, ptr %m2, align 8
  %t10 = call double @"??BCvD@@QEBANXZ"(ptr %t9)
  store double %t10, ptr %m4, align 8
  store ptr %m4, ptr %v33, align 8
  %t11 = load ptr, ptr %v33, align 8
  %t12 = load double, ptr %t11, align 8
  %t13 = sitofp i32 2 to double
  %t14 = fmul double %t12, %t13
  %t15 = fptosi double %t14 to i32
  %t16 = load i32, ptr %v32, align 4
  %t17 = add nsw i32 %t16, %t15
  store i32 %t17, ptr %v32, align 4
  br label %L3
L3:
  %t18 = load ptr, ptr %m2, align 8
  %t19 = getelementptr inbounds i8, ptr %t18, i64 4
  store ptr %t19, ptr %m2, align 8
  br label %L1
L4:
  store i32 77, ptr %v26, align 4
  %t20 = load ptr, ptr %v28, align 8
  %t21 = load double, ptr %t20, align 8
  %t22 = sitofp i32 4 to double
  %t23 = fmul double %t21, %t22
  %t24 = fptosi double %t23 to i32
  %t25 = load ptr, ptr %v29, align 8
  %t26 = icmp eq ptr %t25, %v27
  %t27 = zext i1 %t26 to i32
  %t28 = mul nsw i32 %t27, 100
  %t29 = add nsw i32 %t24, %t28
  %t30 = getelementptr inbounds i8, ptr %v30, i64 8
  %t31 = load ptr, ptr %t30, align 8
  %t32 = load double, ptr %t31, align 8
  %t33 = sitofp i32 4 to double
  %t34 = fmul double %t32, %t33
  %t35 = fptosi double %t34 to i32
  %t36 = mul nsw i32 %t35, 1000
  %t37 = add nsw i32 %t29, %t36
  %t38 = call double @"??BCvD@@QEBANXZ"(ptr %v26)
  store double %t38, ptr %m5, align 8
  %t39 = call i32 @"?g@@YAHAEBN@Z"(ptr %m5)
  %t40 = mul nsw i32 %t39, 100000
  %t41 = add nsw i32 %t37, %t40
  %t42 = load i32, ptr %v32, align 4
  %t43 = mul nsw i32 %t42, 100000000
  %t44 = add nsw i32 %t41, %t43
  ret i32 %t44
}

define linkonce_odr dso_local double @"??BCvD@@QEBANXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = sitofp i32 %t1 to double
  %t3 = fadd double %t2, 0x3FE0000000000000
  ret double %t3
}

$"??BCvD@@QEBANXZ" = comdat any

define linkonce_odr dso_local ptr @"??BCvL@@QEAAAEANXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"??BCvL@@QEAAAEANXZ" = comdat any

define internal i32 @"?g@@YAHAEBN@Z"(ptr %a0) {
L0:
  %v23 = alloca ptr, align 8
  store ptr %a0, ptr %v23, align 8
  %t0 = load ptr, ptr %v23, align 8
  %t1 = load double, ptr %t0, align 8
  %t2 = sitofp i32 4 to double
  %t3 = fmul double %t1, %t2
  %t4 = fptosi double %t3 to i32
  ret i32 %t4
}

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

