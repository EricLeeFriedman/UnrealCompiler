target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v46 = alloca [16 x i8], align 4
  %v47 = alloca [12 x i8], align 4
  %v48 = alloca [16 x i8], align 4
  %v49 = alloca [8 x i8], align 4
  %t0 = call ptr @"??0?$Buf@UView@@@@QEAA@H@Z"(ptr %v46, i32 3)
  %t1 = call ptr @"??0View@@QEAA@H@Z"(ptr %v47, i32 9)
  %t2 = call ptr @"??0?$Buf@UView@@@@QEAA@H@Z"(ptr %v48, i32 0)
  %t3 = getelementptr inbounds i8, ptr %v48, i64 4
  %t4 = getelementptr inbounds i8, ptr %v47, i64 4
  %t5 = call ptr @"??4Counted@@QEAAAEAU0@AEBU0@@Z"(ptr %t3, ptr %t4)
  call void @"?set@Holder@@QEAAXXZ"(ptr %v49)
  %t6 = load i32, ptr %v46, align 4
  %t7 = getelementptr inbounds i8, ptr %v46, i64 4
  %t8 = load i32, ptr %t7, align 4
  %t9 = mul nsw i32 %t8, 10
  %t10 = add nsw i32 %t6, %t9
  %t11 = getelementptr inbounds i8, ptr %v46, i64 4
  %t12 = getelementptr inbounds i8, ptr %t11, i64 4
  %t13 = load i32, ptr %t12, align 4
  %t14 = mul nsw i32 %t13, 100
  %t15 = add nsw i32 %t10, %t14
  %t16 = getelementptr inbounds i8, ptr %v48, i64 4
  %t17 = load i32, ptr %t16, align 4
  %t18 = mul nsw i32 %t17, 1000
  %t19 = add nsw i32 %t15, %t18
  %t20 = getelementptr inbounds i8, ptr %v48, i64 4
  %t21 = getelementptr inbounds i8, ptr %t20, i64 4
  %t22 = load i32, ptr %t21, align 4
  %t23 = mul nsw i32 %t22, 10000
  %t24 = add nsw i32 %t19, %t23
  %t25 = getelementptr inbounds i8, ptr %v47, i64 4
  %t26 = load i32, ptr %t25, align 4
  %t27 = mul nsw i32 %t26, 100000
  %t28 = add nsw i32 %t24, %t27
  %t29 = load i32, ptr %v49, align 4
  %t30 = add nsw i32 %t28, %t29
  %t31 = getelementptr inbounds i8, ptr %v49, i64 4
  %t32 = load i32, ptr %t31, align 4
  %t33 = add nsw i32 %t30, %t32
  ret i32 %t33
}

define linkonce_odr dso_local ptr @"??0?$Buf@UView@@@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %m0 = alloca [12 x i8], align 4
  %this.addr = alloca ptr, align 8
  %v36 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v36, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??0View@@QEAA@XZ"(ptr %t0)
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 12
  %t4 = load i32, ptr %v36, align 4
  store i32 %t4, ptr %t3, align 4
  %t5 = load i32, ptr %v36, align 4
  %t6 = icmp sgt i32 %t5, 0
  br i1 %t6, label %L1, label %L2
L1:
  %t7 = load ptr, ptr %this.addr, align 8
  %t8 = load i32, ptr %v36, align 4
  %t9 = add nsw i32 %t8, 1
  %t10 = call ptr @"??0View@@QEAA@H@Z"(ptr %m0, i32 %t9)
  %t11 = load i32, ptr %m0, align 4
  store i32 %t11, ptr %t7, align 4
  %t12 = getelementptr inbounds i8, ptr %t7, i64 4
  %t13 = getelementptr inbounds i8, ptr %m0, i64 4
  %t14 = call ptr @"??4Counted@@QEAAAEAU0@$$QEAU0@@Z"(ptr %t12, ptr %t13)
  br label %L2
L2:
  %t15 = load ptr, ptr %this.addr, align 8
  ret ptr %t15
}

$"??0?$Buf@UView@@@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0View@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v29 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v29, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v29, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  %t4 = load i32, ptr %v29, align 4
  %t5 = mul nsw i32 %t4, 2
  %t6 = call ptr @"??0Counted@@QEAA@H@Z"(ptr %t3, i32 %t5)
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0View@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??4Counted@@QEAAAEAU0@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v20 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v20, align 8
  %t0 = load ptr, ptr %v20, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  store i32 %t1, ptr %t2, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 4
  store i32 0, ptr %t4, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??4Counted@@QEAAAEAU0@AEBU0@@Z" = comdat any

define linkonce_odr dso_local void @"?set@Holder@@QEAAXXZ"(ptr %this) comdat {
L0:
  %m0 = alloca [8 x i8], align 4
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  store i32 4, ptr %m0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 4
  store i32 5, ptr %t1, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t0, ptr align 4 %m0, i64 8, i1 false)
  ret void
}

$"?set@Holder@@QEAAXXZ" = comdat any

define linkonce_odr dso_local ptr @"??0View@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 0, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  %t3 = call ptr @"??0Counted@@QEAA@XZ"(ptr %t2)
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0View@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??4Counted@@QEAAAEAU0@$$QEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v22 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v22, align 8
  %t0 = load ptr, ptr %v22, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  store i32 %t1, ptr %t2, align 4
  %t3 = load ptr, ptr %v22, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 4
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t5, 1
  %t7 = load ptr, ptr %this.addr, align 8
  %t8 = getelementptr inbounds i8, ptr %t7, i64 4
  store i32 %t6, ptr %t8, align 4
  %t9 = sub nsw i32 0, 1
  %t10 = load ptr, ptr %v22, align 8
  store i32 %t9, ptr %t10, align 4
  %t11 = load ptr, ptr %this.addr, align 8
  ret ptr %t11
}

$"??4Counted@@QEAAAEAU0@$$QEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Counted@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v16 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v16, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v16, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 0, ptr %t3, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0Counted@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Counted@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 0, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 0, ptr %t2, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Counted@@QEAA@XZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

