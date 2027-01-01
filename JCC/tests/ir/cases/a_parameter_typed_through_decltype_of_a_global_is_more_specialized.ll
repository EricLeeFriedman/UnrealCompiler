target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?m@@3UM@@A" = dso_local global [1 x i8] zeroinitializer, align 1

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v37 = alloca i32, align 4
  %v38 = alloca i32, align 4
  store i32 0, ptr %v37, align 4
  store i32 0, ptr %v38, align 4
  %t0 = load i8, ptr %m0, align 1
  %t1 = call i32 @"??$f@H@@YAHU?$rid@Vr1@@@n@@AEAH1@Z"(i8 %t0, ptr %v38, ptr %v37)
  ret i32 %t1
}

define linkonce_odr dso_local i32 @"??$f@H@@YAHU?$rid@Vr1@@@n@@AEAH1@Z"(i8 %a0, ptr %a1, ptr %a2) comdat {
L0:
  %v31 = alloca [1 x i8], align 1
  %v32 = alloca ptr, align 8
  %v33 = alloca ptr, align 8
  store i8 %a0, ptr %v31, align 1
  store ptr %a1, ptr %v32, align 8
  store ptr %a2, ptr %v33, align 8
  ret i32 2
}

$"??$f@H@@YAHU?$rid@Vr1@@@n@@AEAH1@Z" = comdat any

