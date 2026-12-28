target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local ptr @"?g@@YAPEAUB2@@AEAU1@@Z"(ptr %a0) {
L0:
  %v25 = alloca ptr, align 8
  store ptr %a0, ptr %v25, align 8
  %t0 = load ptr, ptr %v25, align 8
  ret ptr %t0
}

define dso_local ptr @"?h@@YAPEBUB2@@AEBU1@@Z"(ptr %a0) {
L0:
  %v27 = alloca ptr, align 8
  store ptr %a0, ptr %v27, align 8
  %t0 = load ptr, ptr %v27, align 8
  ret ptr %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v30 = alloca [24 x i8], align 4
  %v31 = alloca ptr, align 8
  store i32 11, ptr %v30, align 4
  %t0 = getelementptr inbounds i8, ptr %v30, i64 4
  store i32 22, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %t1, i8 0, i64 12, i1 false)
  store i32 1, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 2, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  store i32 3, ptr %t3, align 4
  %t4 = getelementptr inbounds i8, ptr %v30, i64 20
  store i32 5, ptr %t4, align 4
  %t5 = call ptr @"??BCvB@@QEAAAEAUDv@@XZ"(ptr %v30)
  %t6 = getelementptr inbounds i8, ptr %t5, i64 4
  store ptr %t6, ptr %v31, align 8
  %t7 = call ptr @"??BCvB@@QEAAAEAUDv@@XZ"(ptr %v30)
  %t8 = getelementptr inbounds i8, ptr %t7, i64 4
  %t9 = call ptr @"?g@@YAPEAUB2@@AEAU1@@Z"(ptr %t8)
  %t10 = icmp eq ptr %v30, null
  %t11 = getelementptr inbounds i8, ptr %v30, i64 4
  %t12 = select i1 %t10, ptr null, ptr %t11
  %t13 = icmp eq ptr %t9, %t12
  %t14 = load ptr, ptr %v31, align 8
  %t15 = icmp eq ptr %v30, null
  %t16 = getelementptr inbounds i8, ptr %v30, i64 4
  %t17 = select i1 %t15, ptr null, ptr %t16
  %t18 = icmp eq ptr %t14, %t17
  %t19 = zext i1 %t18 to i32
  %t20 = mul nsw i32 10, %t19
  %t21 = zext i1 %t13 to i32
  %t22 = add nsw i32 %t21, %t20
  %t23 = call ptr @"??BCvB@@QEAAAEAUDv@@XZ"(ptr %v30)
  %t24 = getelementptr inbounds i8, ptr %t23, i64 4
  %t25 = call ptr @"?h@@YAPEBUB2@@AEBU1@@Z"(ptr %t24)
  %t26 = icmp eq ptr %v30, null
  %t27 = getelementptr inbounds i8, ptr %v30, i64 4
  %t28 = select i1 %t26, ptr null, ptr %t27
  %t29 = icmp eq ptr %t25, %t28
  %t30 = zext i1 %t29 to i32
  %t31 = mul nsw i32 100, %t30
  %t32 = add nsw i32 %t22, %t31
  ret i32 %t32
}

define linkonce_odr dso_local ptr @"??BCvB@@QEAAAEAUDv@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"??BCvB@@QEAAAEAUDv@@XZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

