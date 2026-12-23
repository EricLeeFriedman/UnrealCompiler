target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 4
  %v70 = alloca [32 x i8], align 4
  %v71 = alloca [32 x i8], align 4
  %v72 = alloca [28 x i8], align 4
  %v73 = alloca [32 x i8], align 4
  %t0 = call ptr @"??0?$Opt@UOverride@@@@QEAA@XZ"(ptr %v70)
  %t1 = call ptr @"??0?$Opt@UOverride@@@@QEAA@XZ"(ptr %v71)
  %t2 = getelementptr inbounds i8, ptr %v72, i64 8
  %t3 = call ptr @"??0?$Opt@UGuid@@@@QEAA@XZ"(ptr %t2)
  store i32 7, ptr %v72, align 4
  %t4 = getelementptr inbounds i8, ptr %v72, i64 4
  store i32 1, ptr %t4, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 16, i1 false)
  store i32 9, ptr %m0, align 4
  %t5 = getelementptr inbounds i8, ptr %m0, i64 4
  store i32 8, ptr %t5, align 4
  %t6 = getelementptr inbounds i8, ptr %m0, i64 8
  store i32 7, ptr %t6, align 4
  %t7 = getelementptr inbounds i8, ptr %m0, i64 12
  store i32 6, ptr %t7, align 4
  %t8 = getelementptr inbounds i8, ptr %v72, i64 8
  %t9 = call ptr @"??4?$Opt@UGuid@@@@QEAAAEAU0@$$QEAUGuid@@@Z"(ptr %t8, ptr %m0)
  %t10 = call ptr @"??4?$Opt@UOverride@@@@QEAAAEAU0@AEBUOverride@@@Z"(ptr %v71, ptr %v72)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v70, ptr align 4 %v71, i64 28, i1 false)
  %t11 = getelementptr inbounds i8, ptr %v70, i64 28
  %t12 = getelementptr inbounds i8, ptr %v71, i64 28
  %t13 = load i8, ptr %t12, align 1
  %t14 = trunc i8 %t13 to i1
  %t15 = zext i1 %t14 to i8
  store i8 %t15, ptr %t11, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v73, ptr align 4 %v70, i64 28, i1 false)
  %t16 = getelementptr inbounds i8, ptr %v73, i64 28
  %t17 = getelementptr inbounds i8, ptr %v70, i64 28
  %t18 = load i8, ptr %t17, align 1
  %t19 = trunc i8 %t18 to i1
  %t20 = zext i1 %t19 to i8
  store i8 %t20, ptr %t16, align 1
  %t21 = load i32, ptr %v73, align 4
  %t22 = getelementptr inbounds i8, ptr %v73, i64 8
  %t23 = load i32, ptr %t22, align 4
  %t24 = add i32 %t21, %t23
  %t25 = getelementptr inbounds i8, ptr %v73, i64 28
  %t26 = load i8, ptr %t25, align 1
  %t27 = trunc i8 %t26 to i1
  %t28 = zext i1 %t27 to i32
  %t29 = mul nsw i32 %t28, 100
  %t30 = add i32 %t24, %t29
  %t31 = zext i1 true to i32
  %t32 = mul nsw i32 %t31, 1000
  %t33 = add i32 %t30, %t32
  %t34 = zext i1 true to i32
  %t35 = mul nsw i32 %t34, 2000
  %t36 = add i32 %t33, %t35
  ret i32 %t36
}

define linkonce_odr dso_local ptr @"??0?$Opt@UOverride@@@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = trunc i32 0 to i8
  store i8 %t3, ptr %t2, align 1
  %t4 = getelementptr inbounds i8, ptr %t1, i64 28
  %t5 = zext i1 false to i8
  store i8 %t5, ptr %t4, align 1
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0?$Opt@UOverride@@@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$Opt@UGuid@@@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = trunc i32 0 to i8
  store i8 %t3, ptr %t2, align 1
  %t4 = getelementptr inbounds i8, ptr %t1, i64 16
  %t5 = zext i1 false to i8
  store i8 %t5, ptr %t4, align 1
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0?$Opt@UGuid@@@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??4?$Opt@UGuid@@@@QEAAAEAU0@$$QEAUGuid@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v60 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v60, align 8
  %t0 = load ptr, ptr %v60, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t1, ptr align 4 %t0, i64 16, i1 false)
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??4?$Opt@UGuid@@@@QEAAAEAU0@$$QEAUGuid@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??4?$Opt@UOverride@@@@QEAAAEAU0@AEBUOverride@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v58 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v58, align 8
  %t0 = load ptr, ptr %v58, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t1, ptr align 4 %t0, i64 8, i1 false)
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  %t3 = getelementptr inbounds i8, ptr %t0, i64 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t2, ptr align 4 %t3, i64 16, i1 false)
  %t4 = getelementptr inbounds i8, ptr %t2, i64 16
  %t5 = getelementptr inbounds i8, ptr %t3, i64 16
  %t6 = load i8, ptr %t5, align 1
  %t7 = trunc i8 %t6 to i1
  %t8 = zext i1 %t7 to i8
  store i8 %t8, ptr %t4, align 1
  %t9 = load ptr, ptr %this.addr, align 8
  ret ptr %t9
}

$"??4?$Opt@UOverride@@@@QEAAAEAU0@AEBUOverride@@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

