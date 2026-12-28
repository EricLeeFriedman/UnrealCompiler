target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?c_fa@@YAHH@Z"(i32 %a0) {
L0:
  %v16 = alloca i32, align 4
  store i32 %a0, ptr %v16, align 4
  ret i32 1
}

define dso_local i32 @"?c_fb@@YAHJH@Z"(i32 %a0, i32 %a1) {
L0:
  %v18 = alloca i32, align 4
  %v19 = alloca i32, align 4
  store i32 %a0, ptr %v18, align 4
  store i32 %a1, ptr %v19, align 4
  ret i32 2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %v71 = alloca [1 x i8], align 1
  %v72 = alloca [1 x i8], align 1
  %v73 = alloca [1 x i8], align 1
  %v74 = alloca [1 x i8], align 1
  %v75 = alloca [1 x i8], align 1
  %v76 = alloca i32, align 4
  %v77 = alloca i32, align 4
  store i32 0, ptr %v76, align 4
  %t0 = call ptr @"??Bc_f@@QEBAP6AHH@ZXZ"(ptr %v71)
  %t1 = call i32 %t0(i32 1)
  %t2 = call ptr @"??Bc_f@@QEBAP6AHJH@ZXZ"(ptr %v71)
  %t3 = call i32 %t2(i32 2, i32 3)
  %t4 = mul nsw i32 %t3, 10
  %t5 = add nsw i32 %t1, %t4
  %t6 = call i32 @"??Rc_f@@QEAAHPEAX0@Z"(ptr %v71, ptr %v76, ptr %v76)
  %t7 = mul nsw i32 %t6, 100
  %t8 = add nsw i32 %t5, %t7
  %t9 = call ptr @"??Bc_f@@QEBAP6AHJH@ZXZ"(ptr %v72)
  %t10 = call i32 %t9(i32 1, i32 1)
  %t11 = mul nsw i32 %t10, 1000
  %t12 = add nsw i32 %t8, %t11
  %t13 = call ptr @"??Bc_b@@QEBAP6AHH@ZXZ"(ptr %v73)
  %t14 = call i32 %t13(i32 1)
  %t15 = mul nsw i32 %t14, 3
  %t16 = add nsw i32 %t12, %t15
  %t17 = call i32 @"??Rc_d@@QEAAHHH@Z"(ptr %v73, i32 1, i32 2)
  %t18 = mul nsw i32 %t17, 5
  %t19 = add nsw i32 %t16, %t18
  %t20 = call i32 @"??R?$c_h@P6AHH@Z@@QEBAHN@Z"(ptr %v74, double 0x3FF0000000000000)
  %t21 = mul nsw i32 %t20, 7
  %t22 = add nsw i32 %t19, %t21
  %t23 = call i32 @"??Rc_s@@SAHHH@Z"(i32 1, i32 2)
  %t24 = mul nsw i32 %t23, 11
  %t25 = add nsw i32 %t22, %t24
  store i32 %t25, ptr %v77, align 4
  %t26 = load i32, ptr %v77, align 4
  %t27 = mul nsw i32 %t26, 100
  %t28 = call i32 @"?h@?$S@J@c_n@@QEAAHXZ"(ptr %m0)
  %t29 = mul nsw i32 %t28, 10
  %t30 = add nsw i32 %t27, %t29
  %t31 = call i32 @"?h@?$S@D@c_n@@QEAAHXZ"(ptr %m1)
  %t32 = add nsw i32 %t30, %t31
  %t33 = call i32 @"?h@?$S@H@c_n@@QEAAHXZ"(ptr %m2)
  %t34 = add nsw i32 %t32, %t33
  ret i32 %t34
}

define linkonce_odr dso_local ptr @"??Bc_f@@QEBAP6AHH@ZXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @"?c_fa@@YAHH@Z"
}

$"??Bc_f@@QEBAP6AHH@ZXZ" = comdat any

define linkonce_odr dso_local ptr @"??Bc_f@@QEBAP6AHJH@ZXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @"?c_fb@@YAHJH@Z"
}

$"??Bc_f@@QEBAP6AHJH@ZXZ" = comdat any

define linkonce_odr dso_local i32 @"??Rc_f@@QEAAHPEAX0@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v25 = alloca ptr, align 8
  %v26 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v25, align 8
  store ptr %a1, ptr %v26, align 8
  ret i32 4
}

$"??Rc_f@@QEAAHPEAX0@Z" = comdat any

define linkonce_odr dso_local ptr @"??Bc_b@@QEBAP6AHH@ZXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @"?c_fa@@YAHH@Z"
}

$"??Bc_b@@QEBAP6AHH@ZXZ" = comdat any

define linkonce_odr dso_local i32 @"??Rc_d@@QEAAHHH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v37 = alloca i32, align 4
  %v38 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v37, align 4
  store i32 %a1, ptr %v38, align 4
  ret i32 7
}

$"??Rc_d@@QEAAHHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??R?$c_h@P6AHH@Z@@QEBAHN@Z"(ptr %this, double %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v45 = alloca double, align 8
  store ptr %this, ptr %this.addr, align 8
  store double %a0, ptr %v45, align 8
  ret i32 5
}

$"??R?$c_h@P6AHH@Z@@QEBAHN@Z" = comdat any

define linkonce_odr dso_local i32 @"??Rc_s@@SAHHH@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v66 = alloca i32, align 4
  %v67 = alloca i32, align 4
  store i32 %a0, ptr %v66, align 4
  store i32 %a1, ptr %v67, align 4
  ret i32 1
}

$"??Rc_s@@SAHHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?h@?$S@J@c_n@@QEAAHXZ"(ptr %this) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call i32 @"?f@N@?$S@J@c_n@@QEAAHXZ"(ptr %m0)
  ret i32 %t0
}

$"?h@?$S@J@c_n@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?h@?$S@D@c_n@@QEAAHXZ"(ptr %this) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call i32 @"?f@N@?$S@D@c_n@@QEAAHXZ"(ptr %m0)
  ret i32 %t0
}

$"?h@?$S@D@c_n@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?h@?$S@H@c_n@@QEAAHXZ"(ptr %this) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call i32 @"?f@N@?$S@H@c_n@@QEAAHXZ"(ptr %m0)
  ret i32 %t0
}

$"?h@?$S@H@c_n@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@N@?$S@J@c_n@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 5
}

$"?f@N@?$S@J@c_n@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@N@?$S@D@c_n@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 6
}

$"?f@N@?$S@D@c_n@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@N@?$S@H@c_n@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 1
}

$"?f@N@?$S@H@c_n@@QEAAHXZ" = comdat any

