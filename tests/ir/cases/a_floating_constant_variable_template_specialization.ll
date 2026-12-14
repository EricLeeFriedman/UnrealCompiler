target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local float @"?g@@YAMM@Z"(float %a0) {
L0:
  %v20 = alloca float, align 4
  store float %a0, ptr %v20, align 4
  %t0 = load float, ptr %v20, align 4
  %t1 = sitofp i32 2 to float
  %t2 = fmul float %t0, %t1
  ret float %t2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = load float, ptr @"??$DefaultMax@M@?A0x74C3D617@@3MB", align 4
  %t1 = call float @"?g@@YAMM@Z"(float %t0)
  %t2 = sitofp i32 10 to float
  %t3 = fmul float %t1, %t2
  %t4 = fptosi float %t3 to i32
  %t5 = load double, ptr @"??$DefaultMax@N@?A0x74C3D617@@3NB", align 8
  %t6 = fptosi double %t5 to i32
  %t7 = add nsw i32 %t4, %t6
  ret i32 %t7
}

$"??$DefaultMax@M@?A0x74C3D617@@3MB" = comdat any

@"??$DefaultMax@M@?A0x74C3D617@@3MB" = linkonce_odr dso_local constant [4 x i8] c"\00\00`@", comdat, align 4

$"??$DefaultMax@N@?A0x74C3D617@@3NB" = comdat any

@"??$DefaultMax@N@?A0x74C3D617@@3NB" = linkonce_odr dso_local constant [8 x i8] c"\00\00\00\00\00\00\0C@", comdat, align 8

