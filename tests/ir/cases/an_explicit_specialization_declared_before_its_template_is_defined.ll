target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call float @"??$pw@$02@@YAMM@Z"(float 0x4000000000000000)
  %t1 = fptosi float %t0 to i32
  ret i32 %t1
}

define linkonce_odr dso_local float @"??$pw@$02@@YAMM@Z"(float %a0) comdat {
L0:
  %v19 = alloca float, align 4
  store float %a0, ptr %v19, align 4
  %t0 = load float, ptr %v19, align 4
  %t1 = load float, ptr %v19, align 4
  %t2 = call float @"??$pw@$01@@YAMM@Z"(float %t1)
  %t3 = fmul float %t0, %t2
  ret float %t3
}

$"??$pw@$02@@YAMM@Z" = comdat any

define linkonce_odr dso_local float @"??$pw@$01@@YAMM@Z"(float %a0) comdat {
L0:
  %v19 = alloca float, align 4
  store float %a0, ptr %v19, align 4
  %t0 = load float, ptr %v19, align 4
  %t1 = load float, ptr %v19, align 4
  %t2 = call float @"??$pw@$00@@YAMM@Z"(float %t1)
  %t3 = fmul float %t0, %t2
  ret float %t3
}

$"??$pw@$01@@YAMM@Z" = comdat any

define linkonce_odr dso_local float @"??$pw@$00@@YAMM@Z"(float %a0) comdat {
L0:
  %v16 = alloca float, align 4
  store float %a0, ptr %v16, align 4
  %t0 = load float, ptr %v16, align 4
  ret float %t0
}

$"??$pw@$00@@YAMM@Z" = comdat any

