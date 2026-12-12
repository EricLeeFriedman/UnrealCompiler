target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call float @"??$pw@$02@?A0x7FC3D3CA@@YAMM@Z"(float 0x4000000000000000)
  %t1 = fptosi float %t0 to i32
  %t2 = call float @"??$pw@$01@?A0x7FC3D3CA@@YAMM@Z"(float 0x4008000000000000)
  %t3 = fptosi float %t2 to i32
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

define linkonce_odr dso_local float @"??$pw@$02@?A0x7FC3D3CA@@YAMM@Z"(float %a0) comdat {
L0:
  %v20 = alloca float, align 4
  store float %a0, ptr %v20, align 4
  %t0 = load float, ptr %v20, align 4
  %t1 = load float, ptr %v20, align 4
  %t2 = call float @"??$pw@$01@?A0x7FC3D3CA@@YAMM@Z"(float %t1)
  %t3 = fmul float %t0, %t2
  ret float %t3
}

$"??$pw@$02@?A0x7FC3D3CA@@YAMM@Z" = comdat any

define linkonce_odr dso_local float @"??$pw@$01@?A0x7FC3D3CA@@YAMM@Z"(float %a0) comdat {
L0:
  %v20 = alloca float, align 4
  store float %a0, ptr %v20, align 4
  %t0 = load float, ptr %v20, align 4
  %t1 = load float, ptr %v20, align 4
  %t2 = call float @"??$pw@$00@?A0x7FC3D3CA@@YAMM@Z"(float %t1)
  %t3 = fmul float %t0, %t2
  ret float %t3
}

$"??$pw@$01@?A0x7FC3D3CA@@YAMM@Z" = comdat any

define linkonce_odr dso_local float @"??$pw@$00@?A0x7FC3D3CA@@YAMM@Z"(float %a0) comdat {
L0:
  %v17 = alloca float, align 4
  store float %a0, ptr %v17, align 4
  %t0 = load float, ptr %v17, align 4
  ret float %t0
}

$"??$pw@$00@?A0x7FC3D3CA@@YAMM@Z" = comdat any

