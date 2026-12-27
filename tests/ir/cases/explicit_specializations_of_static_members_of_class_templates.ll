target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define linkonce_odr dso_local void @"??__E?Zero@?$V@M@@2U1@B@@YAXXZ"() comdat {
L0:
  %t0 = sitofp i32 0 to float
  %t1 = sitofp i32 0 to float
  %t2 = call ptr @"??0?$V@M@@QEAA@MM@Z"(ptr @"?Zero@?$V@M@@2U1@B", float %t1, float %t0)
  ret void
}

$"??__E?Zero@?$V@M@@2U1@B@@YAXXZ" = comdat any

$"?Zero@?$V@M@@2U1@B" = comdat any

@"?Zero@?$V@M@@2U1@B" = weak_odr dso_local global [8 x i8] zeroinitializer, comdat, align 4

define linkonce_odr dso_local void @"??__E?Zero@?$V@N@@2U1@B@@YAXXZ"() comdat {
L0:
  %t0 = sitofp i32 0 to double
  %t1 = sitofp i32 0 to double
  %t2 = call ptr @"??0?$V@N@@QEAA@NN@Z"(ptr @"?Zero@?$V@N@@2U1@B", double %t1, double %t0)
  ret void
}

$"??__E?Zero@?$V@N@@2U1@B@@YAXXZ" = comdat any

$"?Zero@?$V@N@@2U1@B" = comdat any

@"?Zero@?$V@N@@2U1@B" = weak_odr dso_local global [16 x i8] zeroinitializer, comdat, align 8

define linkonce_odr dso_local void @"??__E?One@?$V@N@@2U1@B@@YAXXZ"() comdat {
L0:
  %t0 = sitofp i32 1 to double
  %t1 = sitofp i32 1 to double
  %t2 = call ptr @"??0?$V@N@@QEAA@NN@Z"(ptr @"?One@?$V@N@@2U1@B", double %t1, double %t0)
  ret void
}

$"??__E?One@?$V@N@@2U1@B@@YAXXZ" = comdat any

$"?One@?$V@N@@2U1@B" = comdat any

@"?One@?$V@N@@2U1@B" = weak_odr dso_local global [16 x i8] zeroinitializer, comdat, align 8

$"?count@?$V@N@@2HA" = comdat any

@"?count@?$V@N@@2HA" = weak_odr dso_local global [4 x i8] c"\05\00\00\00", comdat, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = load double, ptr @"?One@?$V@N@@2U1@B", align 8
  %t1 = getelementptr inbounds i8, ptr @"?Zero@?$V@N@@2U1@B", i64 8
  %t2 = load double, ptr %t1, align 8
  %t3 = fadd double %t0, %t2
  %t4 = load float, ptr @"?Zero@?$V@M@@2U1@B", align 4
  %t5 = fpext float %t4 to double
  %t6 = fadd double %t3, %t5
  %t7 = fptosi double %t6 to i32
  %t8 = load i32, ptr @"?count@?$V@N@@2HA", align 4
  %t9 = add nsw i32 %t7, %t8
  ret i32 %t9
}

define linkonce_odr dso_local ptr @"??0?$V@M@@QEAA@MM@Z"(ptr %this, float %a0, float %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca float, align 4
  %v18 = alloca float, align 4
  store ptr %this, ptr %this.addr, align 8
  store float %a0, ptr %v17, align 4
  store float %a1, ptr %v18, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load float, ptr %v17, align 4
  store float %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  %t4 = load float, ptr %v18, align 4
  store float %t4, ptr %t3, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0?$V@M@@QEAA@MM@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$V@N@@QEAA@NN@Z"(ptr %this, double %a0, double %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca double, align 8
  %v18 = alloca double, align 8
  store ptr %this, ptr %this.addr, align 8
  store double %a0, ptr %v17, align 8
  store double %a1, ptr %v18, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load double, ptr %v17, align 8
  store double %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = load double, ptr %v18, align 8
  store double %t4, ptr %t3, align 8
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0?$V@N@@QEAA@NN@Z" = comdat any

@llvm.global_ctors = appending global [3 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"??__E?Zero@?$V@M@@2U1@B@@YAXXZ", ptr @"?Zero@?$V@M@@2U1@B" }, { i32, ptr, ptr } { i32 65535, ptr @"??__E?Zero@?$V@N@@2U1@B@@YAXXZ", ptr @"?Zero@?$V@N@@2U1@B" }, { i32, ptr, ptr } { i32 65535, ptr @"??__E?One@?$V@N@@2U1@B@@YAXXZ", ptr @"?One@?$V@N@@2U1@B" }]

@llvm.used = appending global [3 x ptr] [ptr @"?Zero@?$V@M@@2U1@B", ptr @"?Zero@?$V@N@@2U1@B", ptr @"?One@?$V@N@@2U1@B"], section "llvm.metadata"

