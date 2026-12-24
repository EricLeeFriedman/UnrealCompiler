target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"global.init.0"() {
L0:
  %t0 = call float @"?Loge@M@@YAMM@Z"(float 0x4024000000000000)
  %t1 = fdiv float 0x3FF0000000000000, %t0
  store float %t1, ptr @"?L@K@@3MB", align 4
  ret void
}

@"?L@K@@3MB" = internal global [4 x i8] zeroinitializer, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v33 = alloca [16 x i8], align 8
  %t0 = fpext float 0x4177D78400000000 to double
  %t1 = fpext float 0x4028000000000000 to double
  %t2 = call ptr @"??0V2@@QEAA@NN@Z"(ptr %v33, double %t1, double %t0)
  %t3 = load double, ptr %v33, align 8
  %t4 = getelementptr inbounds i8, ptr %v33, i64 8
  %t5 = load double, ptr %t4, align 8
  %t6 = fdiv double %t5, 0x412E848000000000
  %t7 = fadd double %t3, %t6
  %t8 = fptosi double %t7 to i32
  %t9 = load float, ptr @"?L@K@@3MB", align 4
  %t10 = fmul float %t9, 0x408F400000000000
  %t11 = fptosi float %t10 to i32
  %t12 = add nsw i32 %t8, %t11
  %t13 = fptosi double 0x4034000000000000 to i32
  %t14 = add nsw i32 %t12, %t13
  ret i32 %t14
}

define linkonce_odr dso_local float @"?Loge@M@@YAMM@Z"(float %a0) comdat {
L0:
  %v12 = alloca float, align 4
  store float %a0, ptr %v12, align 4
  %t0 = load float, ptr %v12, align 4
  %t1 = fcmp ogt float %t0, 0x3FF0000000000000
  br i1 %t1, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t2 = phi float [ 0x40026BB1A0000000, %L1 ], [ 0x0000000000000000, %L2 ]
  ret float %t2
}

$"?Loge@M@@YAMM@Z" = comdat any

define linkonce_odr dso_local ptr @"??0V2@@QEAA@NN@Z"(ptr %this, double %a0, double %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v29 = alloca double, align 8
  %v30 = alloca double, align 8
  store ptr %this, ptr %this.addr, align 8
  store double %a0, ptr %v29, align 8
  store double %a1, ptr %v30, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load double, ptr %v29, align 8
  store double %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = load double, ptr %v30, align 8
  store double %t4, ptr %t3, align 8
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0V2@@QEAA@NN@Z" = comdat any

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

