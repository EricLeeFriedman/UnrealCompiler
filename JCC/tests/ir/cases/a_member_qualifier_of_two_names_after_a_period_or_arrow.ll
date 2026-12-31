target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?of@@YAHAEAU?$iter@H@@@Z"(ptr %a0) {
L0:
  %v26 = alloca ptr, align 8
  store ptr %a0, ptr %v26, align 8
  %t0 = load ptr, ptr %v26, align 8
  %t1 = call ptr @"?get@?$mixin@H@@QEAAAEAHXZ"(ptr %t0)
  %t2 = load i32, ptr %t1, align 4
  %t3 = load ptr, ptr %v26, align 8
  %t4 = call ptr @"?get@?$mixin@H@@QEAAAEAHXZ"(ptr %t3)
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t2, %t5
  ret i32 %t6
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [12 x i8], align 4
  %v43 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 12, i1 false)
  store i32 1, ptr %m0, align 4
  %t0 = getelementptr inbounds i8, ptr %m0, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  store i32 3, ptr %t1, align 4
  %t2 = call i32 @"?sum@C@@QEBAHXZ"(ptr %m0)
  %t3 = icmp ne i32 %t2, 121
  br i1 %t3, label %L1, label %L2
L1:
  ret i32 1
L2:
  store i32 0, ptr %v43, align 4
  %t4 = call ptr @"?pos@?$iter@H@@QEAAAEAHXZ"(ptr %v43)
  store i32 4, ptr %t4, align 4
  %t5 = call i32 @"?held@?$iter@H@@QEAAHXZ"(ptr %v43)
  %t6 = call i32 @"?again@?$iter@H@@QEAAHXZ"(ptr %v43)
  %t7 = mul nsw i32 %t6, 10
  %t8 = add nsw i32 %t5, %t7
  %t9 = call i32 @"?of@@YAHAEAU?$iter@H@@@Z"(ptr %v43)
  %t10 = mul nsw i32 %t9, 100
  %t11 = add nsw i32 %t8, %t10
  ret i32 %t11
}

define linkonce_odr dso_local ptr @"?get@?$mixin@H@@QEAAAEAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"?get@?$mixin@H@@QEAAAEAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?sum@C@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call i32 @"?get@A@@QEBAHXZ"(ptr %t0)
  %t2 = mul nsw i32 %t1, 100
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = call i32 @"?get@B@@QEBAHXZ"(ptr %t3)
  %t5 = mul nsw i32 %t4, 10
  %t6 = add nsw i32 %t2, %t5
  %t7 = load ptr, ptr %this.addr, align 8
  %t8 = load i32, ptr %t7, align 4
  %t9 = add nsw i32 %t6, %t8
  ret i32 %t9
}

$"?sum@C@@QEBAHXZ" = comdat any

define linkonce_odr dso_local ptr @"?pos@?$iter@H@@QEAAAEAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"?get@?$mixin@H@@QEAAAEAHXZ"(ptr %t0)
  ret ptr %t1
}

$"?pos@?$iter@H@@QEAAAEAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?held@?$iter@H@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"?held@?$iter@H@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?again@?$iter@H@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"?get@?$mixin@H@@QEAAAEAHXZ"(ptr %t0)
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

$"?again@?$iter@H@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?get@A@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"?get@A@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?get@B@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

$"?get@B@@QEBAHXZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

