target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?twice@@YAHH@Z"(i32 %a0) {
L0:
  %v20 = alloca i32, align 4
  store i32 %a0, ptr %v20, align 4
  %t0 = load i32, ptr %v20, align 4
  %t1 = mul nsw i32 %t0, 2
  ret i32 %t1
}

define dso_local float @"?twice@@YAMM@Z"(float %a0) {
L0:
  %v22 = alloca float, align 4
  store float %a0, ptr %v22, align 4
  %t0 = load float, ptr %v22, align 4
  %t1 = fmul float %t0, 0x4008000000000000
  ret float %t1
}

define dso_local i32 @"?thrice@@YAHH@Z"(i32 %a0) {
L0:
  %v24 = alloca i32, align 4
  store i32 %a0, ptr %v24, align 4
  %t0 = load i32, ptr %v24, align 4
  %t1 = mul nsw i32 %t0, 3
  ret i32 %t1
}

define dso_local float @"?thrice@@YAMM@Z"(float %a0) {
L0:
  %v26 = alloca float, align 4
  store float %a0, ptr %v26, align 4
  %t0 = load float, ptr %v26, align 4
  %t1 = fmul float %t0, 0x4014000000000000
  ret float %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v29 = alloca i32, align 4
  %v30 = alloca float, align 4
  %v31 = alloca i32, align 4
  store i32 10, ptr %v29, align 4
  store float 0x4000000000000000, ptr %v30, align 4
  %t0 = load i32, ptr %v29, align 4
  %t1 = call i32 @"??$pick@HH@@YAHP6AHH@Z0H@Z"(ptr @"?twice@@YAHH@Z", ptr @"?thrice@@YAHH@Z", i32 %t0)
  store i32 %t1, ptr %v31, align 4
  %t2 = load float, ptr %v30, align 4
  %t3 = call i32 @"??$pick@MM@@YAHP6AMM@Z0M@Z"(ptr @"?twice@@YAMM@Z", ptr @"?thrice@@YAMM@Z", float %t2)
  %t4 = load i32, ptr %v31, align 4
  %t5 = add nsw i32 %t4, %t3
  store i32 %t5, ptr %v31, align 4
  %t6 = load i32, ptr %v31, align 4
  ret i32 %t6
}

define linkonce_odr dso_local i32 @"??$pick@HH@@YAHP6AHH@Z0H@Z"(ptr %a0, ptr %a1, i32 %a2) comdat {
L0:
  %v14 = alloca ptr, align 8
  %v16 = alloca ptr, align 8
  %v33 = alloca i32, align 4
  store ptr %a0, ptr %v14, align 8
  store ptr %a1, ptr %v16, align 8
  store i32 %a2, ptr %v33, align 4
  %t0 = load ptr, ptr %v14, align 8
  %t1 = load i32, ptr %v33, align 4
  %t2 = call i32 %t0(i32 %t1)
  %t3 = load ptr, ptr %v16, align 8
  %t4 = load i32, ptr %v33, align 4
  %t5 = call i32 %t3(i32 %t4)
  %t6 = add nsw i32 %t2, %t5
  ret i32 %t6
}

$"??$pick@HH@@YAHP6AHH@Z0H@Z" = comdat any

define linkonce_odr dso_local i32 @"??$pick@MM@@YAHP6AMM@Z0M@Z"(ptr %a0, ptr %a1, float %a2) comdat {
L0:
  %v14 = alloca ptr, align 8
  %v16 = alloca ptr, align 8
  %v33 = alloca float, align 4
  store ptr %a0, ptr %v14, align 8
  store ptr %a1, ptr %v16, align 8
  store float %a2, ptr %v33, align 4
  %t0 = load ptr, ptr %v14, align 8
  %t1 = load float, ptr %v33, align 4
  %t2 = call float %t0(float %t1)
  %t3 = load ptr, ptr %v16, align 8
  %t4 = load float, ptr %v33, align 4
  %t5 = call float %t3(float %t4)
  %t6 = fadd float %t2, %t5
  %t7 = fptosi float %t6 to i32
  ret i32 %t7
}

$"??$pick@MM@@YAHP6AMM@Z0M@Z" = comdat any

