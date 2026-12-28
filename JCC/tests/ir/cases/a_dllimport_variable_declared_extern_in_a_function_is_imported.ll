target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local float @"?Scale@@YAMM@Z"(float %a0) {
L0:
  %v15 = alloca float, align 4
  store float %a0, ptr %v15, align 4
  %t0 = load float, ptr %v15, align 4
  %t1 = load float, ptr @"?GWorldScale@@3MA", align 4
  %t2 = fmul float %t0, %t1
  ret float %t2
}

define dso_local i32 @"?SampleX@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?GSelectedSample@@3UFSample@@A", align 4
  ret i32 %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call float @"?Scale@@YAMM@Z"(float 0x4000000000000000)
  %t1 = fptosi float %t0 to i32
  %t2 = call i32 @"?SampleX@@YAHXZ"()
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

@"?GWorldScale@@3MA" = external dllimport global float, align 4

@"?GSelectedSample@@3UFSample@@A" = external dllimport global [8 x i8], align 4

