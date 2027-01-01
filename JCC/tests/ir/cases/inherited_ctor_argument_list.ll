target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?c_a@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [16 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %m1, i8 0, i64 16, i1 false)
  store i32 1, ptr %m1, align 4
  %t0 = getelementptr inbounds i8, ptr %m1, i64 8
  %t1 = sitofp i32 2 to double
  store double %t1, ptr %t0, align 8
  %t2 = call ptr @"??0B@@QEAA@UP@@@Z"(ptr %m0, ptr %m1)
  %t3 = load i32, ptr %m0, align 4
  ret i32 %t3
}

define dso_local i32 @"?c_b@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [16 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %m1, i8 0, i64 16, i1 false)
  store i32 1, ptr %m1, align 4
  %t0 = getelementptr inbounds i8, ptr %m1, i64 8
  %t1 = sitofp i32 2 to double
  store double %t1, ptr %t0, align 8
  %t2 = call ptr @"??0B@@QEAA@UP@@@Z"(ptr %m0, ptr %m1)
  %t3 = getelementptr inbounds i8, ptr %m0, i64 4
  store i32 3, ptr %t3, align 4
  %t4 = load i32, ptr %m0, align 4
  ret i32 %t4
}

define dso_local i32 @"?c_c@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [16 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %m1, i8 0, i64 16, i1 false)
  store i32 1, ptr %m1, align 4
  %t0 = getelementptr inbounds i8, ptr %m1, i64 8
  %t1 = sitofp i32 2 to double
  store double %t1, ptr %t0, align 8
  %t2 = call ptr @"??0D2@@QEAA@UP@@@Z"(ptr %m0, ptr %m1)
  %t3 = load i32, ptr %m0, align 4
  ret i32 %t3
}

define dso_local i32 @"?c_d@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [16 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %m1, i8 0, i64 16, i1 false)
  store i32 1, ptr %m1, align 4
  %t0 = getelementptr inbounds i8, ptr %m1, i64 8
  %t1 = sitofp i32 2 to double
  store double %t1, ptr %t0, align 8
  %t2 = call ptr @"??0B@@QEAA@UP@@@Z"(ptr %m0, ptr %m1)
  %t3 = load i32, ptr %m0, align 4
  ret i32 %t3
}

define dso_local i32 @"?c_e@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [16 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %m1, i8 0, i64 16, i1 false)
  store i32 1, ptr %m1, align 4
  %t0 = call ptr @"??0B@@QEAA@UP@@@Z"(ptr %m0, ptr %m1)
  %t1 = load i32, ptr %m0, align 4
  ret i32 %t1
}

define dso_local i32 @"?c_f@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [16 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %m1, i8 0, i64 16, i1 false)
  store i32 1, ptr %m1, align 4
  %t0 = getelementptr inbounds i8, ptr %m1, i64 8
  %t1 = sitofp i32 2 to double
  store double %t1, ptr %t0, align 8
  %t2 = call ptr @"??0B@@QEAA@UP@@@Z"(ptr %m0, ptr %m1)
  %t3 = load i32, ptr %m0, align 4
  ret i32 %t3
}

define dso_local i32 @"?c_g@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %v46 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 16, i1 false)
  store i32 1, ptr %m0, align 4
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  %t1 = sitofp i32 2 to double
  store double %t1, ptr %t0, align 8
  %t2 = call ptr @"??0B@@QEAA@UP@@@Z"(ptr %v46, ptr %m0)
  %t3 = load i32, ptr %v46, align 4
  ret i32 %t3
}

define dso_local i32 @"?c_h@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %v48 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 16, i1 false)
  store i32 1, ptr %m0, align 4
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  %t1 = sitofp i32 2 to double
  store double %t1, ptr %t0, align 8
  %t2 = call ptr @"??0B@@QEAA@UP@@@Z"(ptr %v48, ptr %m0)
  %t3 = load i32, ptr %v48, align 4
  ret i32 %t3
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v50 = alloca i32, align 4
  store i32 0, ptr %v50, align 4
  %t0 = load i32, ptr %v50, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?c_a@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v50, align 4
  %t4 = load i32, ptr %v50, align 4
  %t5 = mul i32 %t4, 31
  %t6 = call i32 @"?c_b@@YAHXZ"()
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v50, align 4
  %t8 = load i32, ptr %v50, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"?c_c@@YAHXZ"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v50, align 4
  %t12 = load i32, ptr %v50, align 4
  %t13 = mul i32 %t12, 31
  %t14 = call i32 @"?c_d@@YAHXZ"()
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v50, align 4
  %t16 = load i32, ptr %v50, align 4
  %t17 = mul i32 %t16, 31
  %t18 = call i32 @"?c_e@@YAHXZ"()
  %t19 = add i32 %t17, %t18
  store i32 %t19, ptr %v50, align 4
  %t20 = load i32, ptr %v50, align 4
  %t21 = mul i32 %t20, 31
  %t22 = call i32 @"?c_f@@YAHXZ"()
  %t23 = add i32 %t21, %t22
  store i32 %t23, ptr %v50, align 4
  %t24 = load i32, ptr %v50, align 4
  %t25 = mul i32 %t24, 31
  %t26 = call i32 @"?c_g@@YAHXZ"()
  %t27 = add i32 %t25, %t26
  store i32 %t27, ptr %v50, align 4
  %t28 = load i32, ptr %v50, align 4
  %t29 = mul i32 %t28, 31
  %t30 = call i32 @"?c_h@@YAHXZ"()
  %t31 = add i32 %t29, %t30
  store i32 %t31, ptr %v50, align 4
  %t32 = load i32, ptr %v50, align 4
  %t33 = and i32 %t32, 2147483647
  ret i32 %t33
}

define linkonce_odr dso_local ptr @"??0B@@QEAA@UP@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v24 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v24, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v24, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  store i32 %t3, ptr %t4, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0B@@QEAA@UP@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0D2@@QEAA@UP@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v37 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v37, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v37, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  store i32 %t3, ptr %t4, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0D2@@QEAA@UP@@@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

