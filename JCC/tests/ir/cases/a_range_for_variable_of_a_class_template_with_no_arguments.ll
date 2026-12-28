target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v33 = alloca [4 x i8], align 4
  %v34 = alloca [4 x i8], align 4
  %v35 = alloca [4 x i8], align 4
  %v36 = alloca [2 x ptr], align 8
  %v37 = alloca i32, align 4
  %v38 = alloca [8 x i8], align 8
  %t0 = call ptr @"??0?$Bits@UAlloc@@@@QEAA@XZ"(ptr %v33)
  %t1 = call ptr @"??0?$Bits@UAlloc@@@@QEAA@_NH@Z"(ptr %v34, i1 zeroext false, i32 5)
  call void @llvm.memset.p0.i64(ptr align 4 %v35, i8 0, i64 4, i1 false)
  store i32 3, ptr %v35, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v36, i8 0, i64 16, i1 false)
  store ptr %v35, ptr %v36, align 8
  %t2 = getelementptr inbounds i8, ptr %v36, i64 8
  store ptr %v35, ptr %t2, align 8
  store i32 0, ptr %v37, align 4
  store ptr %v36, ptr %m0, align 8
  %t3 = getelementptr inbounds i8, ptr %v36, i64 16
  store ptr %t3, ptr %m1, align 8
  br label %L1
L1:
  %t4 = load ptr, ptr %m0, align 8
  %t5 = load ptr, ptr %m1, align 8
  %t6 = icmp ne ptr %t4, %t5
  br i1 %t6, label %L2, label %L4
L2:
  %t7 = load ptr, ptr %m0, align 8
  %t8 = load ptr, ptr %t7, align 8
  %t9 = call ptr @"??0?$Ptr@UU@@@@QEAA@PEAUU@@@Z"(ptr %v38, ptr %t8)
  %t10 = load ptr, ptr %v38, align 8
  %t11 = load i32, ptr %t10, align 4
  %t12 = load i32, ptr %v37, align 4
  %t13 = add nsw i32 %t12, %t11
  store i32 %t13, ptr %v37, align 4
  br label %L3
L3:
  %t14 = load ptr, ptr %m0, align 8
  %t15 = getelementptr inbounds i8, ptr %t14, i64 8
  store ptr %t15, ptr %m0, align 8
  br label %L1
L4:
  %t16 = load i32, ptr %v33, align 4
  %t17 = load i32, ptr %v34, align 4
  %t18 = add nsw i32 %t16, %t17
  %t19 = load i32, ptr %v37, align 4
  %t20 = add nsw i32 %t18, %t19
  ret i32 %t20
}

define linkonce_odr dso_local ptr @"??0?$Bits@UAlloc@@@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0?$Bits@UAlloc@@@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$Bits@UAlloc@@@@QEAA@_NH@Z"(ptr %this, i1 zeroext %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v19 = alloca i8, align 1
  %v20 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v19, align 1
  store i32 %a1, ptr %v20, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load i32, ptr %v20, align 4
  %t4 = load i8, ptr %v19, align 1
  %t5 = trunc i8 %t4 to i1
  %t6 = zext i1 %t5 to i32
  %t7 = add nsw i32 %t3, %t6
  store i32 %t7, ptr %t2, align 4
  %t8 = load ptr, ptr %this.addr, align 8
  ret ptr %t8
}

$"??0?$Bits@UAlloc@@@@QEAA@_NH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Ptr@UU@@@@QEAA@PEAUU@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v27 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v27, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v27, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$Ptr@UU@@@@QEAA@PEAUU@@@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

