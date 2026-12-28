target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v78 = alloca [56 x i8], align 8
  %v79 = alloca [24 x i8], align 8
  %v80 = alloca [24 x i8], align 8
  %v81 = alloca [56 x i8], align 8
  %v82 = alloca [1 x i8], align 1
  %v83 = alloca [1 x i8], align 1
  %t0 = getelementptr inbounds i8, ptr %v78, i64 24
  %t1 = getelementptr inbounds i8, ptr %v78, i64 48
  call void @llvm.memset.p0.i64(ptr align 8 %v79, i8 0, i64 24, i1 false)
  %t2 = sitofp i32 1 to double
  store double %t2, ptr %v79, align 8
  %t3 = getelementptr inbounds i8, ptr %v79, i64 8
  %t4 = sitofp i32 2 to double
  store double %t4, ptr %t3, align 8
  %t5 = getelementptr inbounds i8, ptr %v79, i64 16
  %t6 = sitofp i32 3 to double
  store double %t6, ptr %t5, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v80, i8 0, i64 24, i1 false)
  %t7 = sitofp i32 4 to double
  store double %t7, ptr %v80, align 8
  %t8 = getelementptr inbounds i8, ptr %v80, i64 8
  %t9 = sitofp i32 5 to double
  store double %t9, ptr %t8, align 8
  %t10 = getelementptr inbounds i8, ptr %v80, i64 16
  %t11 = sitofp i32 6 to double
  store double %t11, ptr %t10, align 8
  call void @"?Set@?$Spec@$04@@QEAAXAEBUV@@0@Z"(ptr %v78, ptr %v79, ptr %v80)
  %t12 = getelementptr inbounds i8, ptr %v81, i64 24
  %t13 = getelementptr inbounds i8, ptr %v81, i64 32
  call void @"?Set@?$Spec@$02@@QEAAXAEBUV@@0@Z"(ptr %v81, ptr %v80, ptr %v79)
  %t14 = call double @"?get@?$Spec@$04@@QEAANXZ"(ptr %v78)
  %t15 = fptosi double %t14 to i32
  %t16 = mul nsw i32 %t15, 1000
  %t17 = call double @"?get@?$Spec@$02@@QEAANXZ"(ptr %v81)
  %t18 = fptosi double %t17 to i32
  %t19 = mul nsw i32 %t18, 100
  %t20 = add nsw i32 %t16, %t19
  %t21 = call i32 @"?Set@?$Pick@$04@@QEAAHH@Z"(ptr %v82, i32 0)
  %t22 = mul nsw i32 %t21, 10
  %t23 = add nsw i32 %t20, %t22
  %t24 = call i32 @"?Set@?$Pick@$02@@QEAAHH@Z"(ptr %v83, i32 0)
  %t25 = add nsw i32 %t23, %t24
  ret i32 %t25
}

define linkonce_odr dso_local void @"?Set@?$Spec@$04@@QEAAXAEBUV@@0@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %m0 = alloca [56 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v61 = alloca ptr, align 8
  %v62 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v61, align 8
  store ptr %a1, ptr %v62, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 56, i1 false)
  %t1 = load ptr, ptr %v61, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %t1, i64 24, i1 false)
  %t2 = getelementptr inbounds i8, ptr %m0, i64 24
  %t3 = load ptr, ptr %v62, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %t2, ptr align 8 %t3, i64 24, i1 false)
  %t4 = getelementptr inbounds i8, ptr %m0, i64 48
  call void @"?SetInternal@?$Spec@$04@@AEAAXAEBUFData@1@@Z"(ptr %t0, ptr %m0)
  ret void
}

$"?Set@?$Spec@$04@@QEAAXAEBUV@@0@Z" = comdat any

define linkonce_odr dso_local void @"?Set@?$Spec@$02@@QEAAXAEBUV@@0@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %m0 = alloca [56 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v64 = alloca ptr, align 8
  %v65 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v64, align 8
  store ptr %a1, ptr %v65, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 56, i1 false)
  %t1 = load ptr, ptr %v64, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %t1, i64 24, i1 false)
  %t2 = getelementptr inbounds i8, ptr %m0, i64 24
  %t3 = getelementptr inbounds i8, ptr %m0, i64 32
  %t4 = load ptr, ptr %v65, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %t3, ptr align 8 %t4, i64 24, i1 false)
  call void @"?SetInternal@?$Spec@$02@@AEAAXAEBUFData@1@@Z"(ptr %t0, ptr %m0)
  ret void
}

$"?Set@?$Spec@$02@@QEAAXAEBUV@@0@Z" = comdat any

define linkonce_odr dso_local double @"?get@?$Spec@$04@@QEAANXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 24
  %t2 = getelementptr inbounds i8, ptr %t1, i64 16
  %t3 = load double, ptr %t2, align 8
  ret double %t3
}

$"?get@?$Spec@$04@@QEAANXZ" = comdat any

define linkonce_odr dso_local double @"?get@?$Spec@$02@@QEAANXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 32
  %t2 = load double, ptr %t1, align 8
  ret double %t2
}

$"?get@?$Spec@$02@@QEAANXZ" = comdat any

define linkonce_odr dso_local i32 @"?Set@?$Pick@$04@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v73 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v73, align 4
  ret i32 1
}

$"?Set@?$Pick@$04@@QEAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?Set@?$Pick@$02@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v75 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v75, align 4
  ret i32 2
}

$"?Set@?$Pick@$02@@QEAAHH@Z" = comdat any

define linkonce_odr dso_local void @"?SetInternal@?$Spec@$04@@AEAAXAEBUFData@1@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v59 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v59, align 8
  %t0 = load ptr, ptr %v59, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %t1, ptr align 8 %t0, i64 56, i1 false)
  ret void
}

$"?SetInternal@?$Spec@$04@@AEAAXAEBUFData@1@@Z" = comdat any

define linkonce_odr dso_local void @"?SetInternal@?$Spec@$02@@AEAAXAEBUFData@1@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v59 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v59, align 8
  %t0 = load ptr, ptr %v59, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %t1, ptr align 8 %t0, i64 56, i1 false)
  ret void
}

$"?SetInternal@?$Spec@$02@@AEAAXAEBUFData@1@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

