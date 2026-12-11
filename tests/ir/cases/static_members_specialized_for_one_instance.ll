target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define linkonce_odr dso_local void @"??__E?Identity@?$Quat@M@@2U1@B@@YAXXZ"() comdat {
L0:
  %t0 = call ptr @"??0?$Quat@M@@QEAA@MM@Z"(ptr @"?Identity@?$Quat@M@@2U1@B", float 0x0000000000000000, float 0x3FF0000000000000)
  ret void
}

$"??__E?Identity@?$Quat@M@@2U1@B@@YAXXZ" = comdat any

$"?Identity@?$Quat@M@@2U1@B" = comdat any

@"?Identity@?$Quat@M@@2U1@B" = weak_odr dso_local dllexport global [8 x i8] zeroinitializer, comdat, align 4

define linkonce_odr dso_local void @"??__E?Identity@?$Quat@N@@2U1@B@@YAXXZ"() comdat {
L0:
  %t0 = call ptr @"??0?$Quat@N@@QEAA@NN@Z"(ptr @"?Identity@?$Quat@N@@2U1@B", double 0x0000000000000000, double 0x4000000000000000)
  ret void
}

$"??__E?Identity@?$Quat@N@@2U1@B@@YAXXZ" = comdat any

$"?Identity@?$Quat@N@@2U1@B" = comdat any

@"?Identity@?$Quat@N@@2U1@B" = weak_odr dso_local dllexport global [16 x i8] zeroinitializer, comdat, align 8

$"?Order@?$Quat@N@@2HB" = comdat any

@"?Order@?$Quat@N@@2HB" = weak_odr dso_local constant i32 7, comdat, align 4

$"?Scale@?$Quat@N@@2NA" = comdat any

@"?Scale@?$Quat@N@@2NA" = weak_odr dso_local global double 0x3FF8000000000000, comdat, align 8

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?Identity@?$Quat@N@@2U1@B", i64 8
  %t1 = load double, ptr %t0, align 8
  %t2 = sitofp i32 10 to double
  %t3 = fmul double %t1, %t2
  %t4 = getelementptr inbounds i8, ptr @"?Identity@?$Quat@M@@2U1@B", i64 4
  %t5 = load float, ptr %t4, align 4
  %t6 = fpext float %t5 to double
  %t7 = fadd double %t3, %t6
  %t8 = load i32, ptr @"?Order@?$Quat@N@@2HB", align 4
  %t9 = mul nsw i32 %t8, 100
  %t10 = sitofp i32 %t9 to double
  %t11 = fadd double %t7, %t10
  %t12 = load double, ptr @"?Scale@?$Quat@N@@2NA", align 8
  %t13 = sitofp i32 2 to double
  %t14 = fmul double %t12, %t13
  %t15 = fadd double %t11, %t14
  %t16 = fptosi double %t15 to i32
  ret i32 %t16
}

define linkonce_odr dso_local ptr @"??0?$Quat@M@@QEAA@MM@Z"(ptr %this, float %a0, float %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v18 = alloca float, align 4
  %v19 = alloca float, align 4
  store ptr %this, ptr %this.addr, align 8
  store float %a0, ptr %v18, align 4
  store float %a1, ptr %v19, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load float, ptr %v18, align 4
  store float %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  %t4 = load float, ptr %v19, align 4
  store float %t4, ptr %t3, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0?$Quat@M@@QEAA@MM@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Quat@N@@QEAA@NN@Z"(ptr %this, double %a0, double %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v18 = alloca double, align 8
  %v19 = alloca double, align 8
  store ptr %this, ptr %this.addr, align 8
  store double %a0, ptr %v18, align 8
  store double %a1, ptr %v19, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load double, ptr %v18, align 8
  store double %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = load double, ptr %v19, align 8
  store double %t4, ptr %t3, align 8
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0?$Quat@N@@QEAA@NN@Z" = comdat any

@llvm.global_ctors = appending global [2 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"??__E?Identity@?$Quat@M@@2U1@B@@YAXXZ", ptr @"?Identity@?$Quat@M@@2U1@B" }, { i32, ptr, ptr } { i32 65535, ptr @"??__E?Identity@?$Quat@N@@2U1@B@@YAXXZ", ptr @"?Identity@?$Quat@N@@2U1@B" }]

