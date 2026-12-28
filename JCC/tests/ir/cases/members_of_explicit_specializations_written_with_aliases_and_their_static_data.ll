target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"global.init.0"() {
L0:
  %t0 = sitofp i32 1 to float
  %t1 = call ptr @"??0?$M@M$02@C@@QEAA@M@Z"(ptr @"?Zero@?$M@M$02@C@@2V12@B", float %t0)
  ret void
}

@"?Zero@?$M@M$02@C@@2V12@B" = dso_local dllexport global [4 x i8] zeroinitializer, align 4

define internal void @"global.init.1"() {
L0:
  %t0 = sitofp i32 2 to double
  %t1 = call ptr @"??0?$M@N$02@C@@QEAA@N@Z"(ptr @"?Zero@?$M@N$02@C@@2V12@B", double %t0)
  ret void
}

@"?Zero@?$M@N$02@C@@2V12@B" = dso_local dllexport global [8 x i8] zeroinitializer, align 8

define internal void @"global.init.2"() {
L0:
  %t0 = call ptr @"??0N@@QEAA@PEBD@Z"(ptr @"?NAME_X@@3UN@@B", ptr @.str.0)
  ret void
}

@"?NAME_X@@3UN@@B" = dso_local global [4 x i8] zeroinitializer, align 4

define dso_local dllexport void @"?Make@?$M@N$02@C@@SA?AV12@AEBV12@N@Z"(ptr sret([8 x i8]) align 8 %ret, ptr %a0, double %a1) {
L0:
  %v45 = alloca ptr, align 8
  %v46 = alloca double, align 8
  %v48 = alloca double, align 8
  store ptr %a0, ptr %v45, align 8
  store double %a1, ptr %v46, align 8
  %t0 = load ptr, ptr %v45, align 8
  %t1 = load double, ptr %t0, align 8
  %t2 = load double, ptr %v46, align 8
  %t3 = fadd double %t1, %t2
  store double %t3, ptr %v48, align 8
  %t4 = load double, ptr %v48, align 8
  %t5 = call ptr @"??0?$M@N$02@C@@QEAA@N@Z"(ptr %ret, double %t4)
  ret void
}

define dso_local dllexport void @"?Make@?$M@M$02@C@@SA?AV12@AEBV12@M@Z"(ptr sret([4 x i8]) align 4 %ret, ptr %a0, float %a1) {
L0:
  %v49 = alloca ptr, align 8
  %v50 = alloca float, align 4
  store ptr %a0, ptr %v49, align 8
  store float %a1, ptr %v50, align 4
  %t0 = load ptr, ptr %v49, align 8
  %t1 = load float, ptr %t0, align 4
  %t2 = load float, ptr %v50, align 4
  %t3 = fmul float %t1, %t2
  %t4 = call ptr @"??0?$M@M$02@C@@QEAA@M@Z"(ptr %ret, float %t3)
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [4 x i8], align 4
  %t0 = sitofp i32 3 to double
  call void @"?Make@?$M@N$02@C@@SA?AV12@AEBV12@N@Z"(ptr sret([8 x i8]) align 8 %m0, ptr @"?Zero@?$M@N$02@C@@2V12@B", double %t0)
  %t1 = load double, ptr %m0, align 8
  %t2 = sitofp i32 4 to float
  call void @"?Make@?$M@M$02@C@@SA?AV12@AEBV12@M@Z"(ptr sret([4 x i8]) align 4 %m1, ptr @"?Zero@?$M@M$02@C@@2V12@B", float %t2)
  %t3 = load float, ptr %m1, align 4
  %t4 = fpext float %t3 to double
  %t5 = fadd double %t1, %t4
  %t6 = fptosi double %t5 to i32
  %t7 = load i32, ptr @"?NAME_X@@3UN@@B", align 4
  %t8 = add nsw i32 %t6, %t7
  ret i32 %t8
}

define linkonce_odr dso_local ptr @"??0?$M@M$02@C@@QEAA@M@Z"(ptr %this, float %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v29 = alloca float, align 4
  store ptr %this, ptr %this.addr, align 8
  store float %a0, ptr %v29, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load float, ptr %v29, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  store float %t2, ptr %t3, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0?$M@M$02@C@@QEAA@M@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$M@N$02@C@@QEAA@N@Z"(ptr %this, double %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v37 = alloca double, align 8
  store ptr %this, ptr %this.addr, align 8
  store double %a0, ptr %v37, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load double, ptr %v37, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  store double %t2, ptr %t3, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0?$M@N$02@C@@QEAA@N@Z" = comdat any

define linkonce_odr dso_local ptr @"??0N@@QEAA@PEBD@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v79 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v79, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v79, align 8
  %t3 = sext i32 0 to i64
  %t4 = getelementptr inbounds i8, ptr %t2, i64 %t3
  %t5 = load i8, ptr %t4, align 1
  %t6 = sext i8 %t5 to i32
  store i32 %t6, ptr %t1, align 4
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0N@@QEAA@PEBD@Z" = comdat any

define weak_odr dso_local float @"??$Lerp@M@?$G@N$02@C@@QEBAMAEBMAEBN@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v66 = alloca ptr, align 8
  %v67 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v66, align 8
  store ptr %a1, ptr %v67, align 8
  %t0 = load ptr, ptr %v66, align 8
  %t1 = load float, ptr %t0, align 4
  %t2 = load ptr, ptr %v67, align 8
  %t3 = load double, ptr %t2, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = load double, ptr %t4, align 8
  %t6 = fmul double %t3, %t5
  %t7 = fptrunc double %t6 to float
  %t8 = fadd float %t1, %t7
  ret float %t8
}

$"??$Lerp@M@?$G@N$02@C@@QEBAMAEBMAEBN@Z" = comdat any

define weak_odr dso_local dllexport double @"??$Lerp@N@?$G@N$02@C@@QEBANAEBN0@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v66 = alloca ptr, align 8
  %v67 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v66, align 8
  store ptr %a1, ptr %v67, align 8
  %t0 = load ptr, ptr %v66, align 8
  %t1 = load double, ptr %t0, align 8
  %t2 = load ptr, ptr %v67, align 8
  %t3 = load double, ptr %t2, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = load double, ptr %t4, align 8
  %t6 = fmul double %t3, %t5
  %t7 = fadd double %t1, %t6
  ret double %t7
}

$"??$Lerp@N@?$G@N$02@C@@QEBANAEBN0@Z" = comdat any

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  call void @"global.init.1"()
  call void @"global.init.2"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

@.str.0 = private unnamed_addr constant [2 x i8] c"A\00", align 1

