target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v37 = alloca [8 x i8], align 4
  %v38 = alloca ptr, align 8
  %v39 = alloca ptr, align 8
  %t0 = call ptr @"??0Beacon@@QEAA@XZ"(ptr %v37)
  call void @llvm.memset.p0.i64(ptr align 1 %m0, i8 0, i64 1, i1 false)
  %t1 = load i8, ptr %m0, align 1
  %t2 = call i32 @"?GetMember@Priv@@YAPEQBeacon@@HUDriverTag@1@@Z"(i8 %t1)
  %t3 = sext i32 %t2 to i64
  %t4 = getelementptr inbounds i8, ptr %v37, i64 %t3
  store ptr %t4, ptr %v38, align 8
  call void @llvm.memset.p0.i64(ptr align 1 %m1, i8 0, i64 1, i1 false)
  %t5 = load i8, ptr %m1, align 1
  %t6 = call i32 @"?GetMember@Priv@@YAPEQBeacon@@MUNameTag@1@@Z"(i8 %t5)
  %t7 = sext i32 %t6 to i64
  %t8 = getelementptr inbounds i8, ptr %v37, i64 %t7
  store ptr %t8, ptr %v39, align 8
  %t9 = load ptr, ptr %v38, align 8
  %t10 = load i32, ptr %t9, align 4
  %t11 = load ptr, ptr %v39, align 8
  %t12 = load float, ptr %t11, align 4
  %t13 = fptosi float %t12 to i32
  %t14 = add nsw i32 %t10, %t13
  ret i32 %t14
}

define linkonce_odr dso_local ptr @"??0Beacon@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 7, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  store float 0x4000000000000000, ptr %t2, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Beacon@@QEAA@XZ" = comdat any

define linkonce_odr dso_local i32 @"?GetMember@Priv@@YAPEQBeacon@@HUDriverTag@1@@Z"(i8 %a0) comdat {
L0:
  %v22 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v22, align 1
  ret i32 0
}

$"?GetMember@Priv@@YAPEQBeacon@@HUDriverTag@1@@Z" = comdat any

define linkonce_odr dso_local i32 @"?GetMember@Priv@@YAPEQBeacon@@MUNameTag@1@@Z"(i8 %a0) comdat {
L0:
  %v22 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v22, align 1
  ret i32 4
}

$"?GetMember@Priv@@YAPEQBeacon@@MUNameTag@1@@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

