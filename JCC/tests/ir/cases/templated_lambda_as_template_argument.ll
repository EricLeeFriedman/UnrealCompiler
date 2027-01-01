target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?u_a@@YAHXZ"() {
L0:
  %t0 = call i32 (...) @"??$aa@UA@@@@YAHZZ"(i32 0)
  ret i32 %t0
}

define dso_local i32 @"?u_b@@YAHXZ"() {
L0:
  %t0 = call i32 (...) @"??$ab@UB@@@@YAHZZ"(i32 0)
  ret i32 %t0
}

define dso_local i32 @"?u_c@@YAHXZ"() {
L0:
  %t0 = call i32 (...) @"??$ac@UC@@@@YAHZZ"(i32 0)
  ret i32 %t0
}

define dso_local i32 @"?u_d@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$ad@UD@@@@YAHH@Z"(i32 0)
  ret i32 %t0
}

define dso_local i32 @"?u_e@@YAHXZ"() {
L0:
  %t0 = call i32 (...) @"??$ae@UE@@@@YAHZZ"(i32 0)
  ret i32 %t0
}

define dso_local i32 @"?u_f@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$af@UF@@@@YAHH@Z"(i32 0)
  ret i32 %t0
}

define dso_local i32 @"?u_g@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$ag@UG@@@@YAHH@Z"(i32 0)
  ret i32 %t0
}

define dso_local i32 @"?u_h@@YAHXZ"() {
L0:
  %t0 = call i32 (...) @"??$ah@UH@@@@YAHZZ"(i32 0)
  ret i32 %t0
}

define dso_local i32 @"?u_i@@YAHXZ"() {
L0:
  %t0 = call i32 (...) @"??$ai@UO1@@@@YAHZZ"(i32 0)
  ret i32 %t0
}

define dso_local i32 @"?u_j@@YAHXZ"() {
L0:
  %t0 = call i32 (...) @"??$aj@U?$Ov@UL1@@V<lambda_1>@?A0x74C3D617@@@@@@YAHZZ"(i32 0)
  ret i32 %t0
}

define dso_local i32 @"?u_k@@YAHXZ"() {
L0:
  %t0 = call i32 (...) @"??$ak@U?$Ov@V<lambda_2>@?A0x74C3D617@@V<lambda_3>@?A0x74C3D617@@@@@@YAHZZ"(i32 0)
  ret i32 %t0
}

define dso_local i32 @"?u_l@@YAHXZ"() {
L0:
  %t0 = call i32 (...) @"??$al@U?$Ov@V<lambda_4>@?A0x74C3D617@@UL2@@@@@@YAHZZ"(i32 0)
  ret i32 %t0
}

define dso_local i32 @"?u_m@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$am@UB@@@@YAHH@Z"(i32 0)
  ret i32 %t0
}

define dso_local i32 @"?u_n@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$an@UH@@@@YAHH@Z"(i32 0)
  ret i32 %t0
}

define dso_local i32 @"?c_o@@YAHXZ"() {
L0:
  %t0 = call i32 (...) @"??$afn@H@@YAHZZ"(i32 0)
  ret i32 %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v319 = alloca i32, align 4
  store i32 0, ptr %v319, align 4
  %t0 = load i32, ptr %v319, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?c_o@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v319, align 4
  %t4 = load i32, ptr %v319, align 4
  %t5 = and i32 %t4, 2147483647
  ret i32 %t5
}

define linkonce_odr dso_local i32 @"??$aa@UA@@@@YAHZZ"(...) comdat {
L0:
  ret i32 0
}

$"??$aa@UA@@@@YAHZZ" = comdat any

define linkonce_odr dso_local i32 @"??$ab@UB@@@@YAHZZ"(...) comdat {
L0:
  ret i32 0
}

$"??$ab@UB@@@@YAHZZ" = comdat any

define linkonce_odr dso_local i32 @"??$ac@UC@@@@YAHZZ"(...) comdat {
L0:
  ret i32 0
}

$"??$ac@UC@@@@YAHZZ" = comdat any

define linkonce_odr dso_local i32 @"??$ad@UD@@@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v188 = alloca i32, align 4
  store i32 %a0, ptr %v188, align 4
  ret i32 1
}

$"??$ad@UD@@@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$ae@UE@@@@YAHZZ"(...) comdat {
L0:
  ret i32 0
}

$"??$ae@UE@@@@YAHZZ" = comdat any

define linkonce_odr dso_local i32 @"??$af@UF@@@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v208 = alloca i32, align 4
  store i32 %a0, ptr %v208, align 4
  ret i32 1
}

$"??$af@UF@@@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$ag@UG@@@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v218 = alloca i32, align 4
  store i32 %a0, ptr %v218, align 4
  ret i32 1
}

$"??$ag@UG@@@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$ah@UH@@@@YAHZZ"(...) comdat {
L0:
  ret i32 0
}

$"??$ah@UH@@@@YAHZZ" = comdat any

define linkonce_odr dso_local i32 @"??$ai@UO1@@@@YAHZZ"(...) comdat {
L0:
  ret i32 0
}

$"??$ai@UO1@@@@YAHZZ" = comdat any

define linkonce_odr dso_local i32 @"??$aj@U?$Ov@UL1@@V<lambda_1>@?A0x74C3D617@@@@@@YAHZZ"(...) comdat {
L0:
  ret i32 0
}

$"??$aj@U?$Ov@UL1@@V<lambda_1>@?A0x74C3D617@@@@@@YAHZZ" = comdat any

define linkonce_odr dso_local i32 @"??$ak@U?$Ov@V<lambda_2>@?A0x74C3D617@@V<lambda_3>@?A0x74C3D617@@@@@@YAHZZ"(...) comdat {
L0:
  ret i32 0
}

$"??$ak@U?$Ov@V<lambda_2>@?A0x74C3D617@@V<lambda_3>@?A0x74C3D617@@@@@@YAHZZ" = comdat any

define linkonce_odr dso_local i32 @"??$al@U?$Ov@V<lambda_4>@?A0x74C3D617@@UL2@@@@@@YAHZZ"(...) comdat {
L0:
  ret i32 0
}

$"??$al@U?$Ov@V<lambda_4>@?A0x74C3D617@@UL2@@@@@@YAHZZ" = comdat any

define linkonce_odr dso_local i32 @"??$am@UB@@@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v278 = alloca i32, align 4
  store i32 %a0, ptr %v278, align 4
  ret i32 1
}

$"??$am@UB@@@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$an@UH@@@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v288 = alloca i32, align 4
  store i32 %a0, ptr %v288, align 4
  ret i32 1
}

$"??$an@UH@@@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$afn@H@@YAHZZ"(...) comdat {
L0:
  ret i32 0
}

$"??$afn@H@@YAHZZ" = comdat any

@"?arr@@3PAHA" = external dso_local global [3 x i32], align 4

