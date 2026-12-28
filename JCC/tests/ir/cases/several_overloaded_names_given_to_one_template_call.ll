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

define dso_local i8 @"?twice@@YADD@Z"(i8 %a0) {
L0:
  %v41 = alloca i8, align 1
  store i8 %a0, ptr %v41, align 1
  %t0 = load i8, ptr %v41, align 1
  %t1 = sext i8 %t0 to i32
  %t2 = mul nsw i32 %t1, 2
  %t3 = trunc i32 %t2 to i8
  ret i8 %t3
}

define dso_local i8 @"?thrice@@YADD@Z"(i8 %a0) {
L0:
  %v43 = alloca i8, align 1
  store i8 %a0, ptr %v43, align 1
  %t0 = load i8, ptr %v43, align 1
  %t1 = sext i8 %t0 to i32
  %t2 = mul nsw i32 %t1, 3
  %t3 = trunc i32 %t2 to i8
  ret i8 %t3
}

define dso_local i16 @"?twice@@YAFF@Z"(i16 %a0) {
L0:
  %v45 = alloca i16, align 2
  store i16 %a0, ptr %v45, align 2
  %t0 = load i16, ptr %v45, align 2
  %t1 = sext i16 %t0 to i32
  %t2 = mul nsw i32 %t1, 2
  %t3 = trunc i32 %t2 to i16
  ret i16 %t3
}

define dso_local i16 @"?thrice@@YAFF@Z"(i16 %a0) {
L0:
  %v47 = alloca i16, align 2
  store i16 %a0, ptr %v47, align 2
  %t0 = load i16, ptr %v47, align 2
  %t1 = sext i16 %t0 to i32
  %t2 = mul nsw i32 %t1, 3
  %t3 = trunc i32 %t2 to i16
  ret i16 %t3
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v50 = alloca i32, align 4
  %v51 = alloca float, align 4
  %v52 = alloca i32, align 4
  store i32 10, ptr %v50, align 4
  store float 0x4000000000000000, ptr %v51, align 4
  %t0 = load i32, ptr %v50, align 4
  %t1 = call i32 @"??$pick@HH@@YAHP6AHH@Z0H@Z"(ptr @"?twice@@YAHH@Z", ptr @"?thrice@@YAHH@Z", i32 %t0)
  store i32 %t1, ptr %v52, align 4
  %t2 = load float, ptr %v51, align 4
  %t3 = call i32 @"??$pick@MM@@YAHP6AMM@Z0M@Z"(ptr @"?twice@@YAMM@Z", ptr @"?thrice@@YAMM@Z", float %t2)
  %t4 = load i32, ptr %v52, align 4
  %t5 = add nsw i32 %t4, %t3
  store i32 %t5, ptr %v52, align 4
  %t6 = load i32, ptr %v50, align 4
  %t7 = call i32 @"??$four@HH@@YAHP6AHH@Z000H@Z"(ptr @"?twice@@YAHH@Z", ptr @"?thrice@@YAHH@Z", ptr @"?twice@@YAHH@Z", ptr @"?thrice@@YAHH@Z", i32 %t6)
  %t8 = load i32, ptr %v52, align 4
  %t9 = add nsw i32 %t8, %t7
  store i32 %t9, ptr %v52, align 4
  %t10 = load i32, ptr %v52, align 4
  ret i32 %t10
}

define linkonce_odr dso_local i32 @"??$pick@HH@@YAHP6AHH@Z0H@Z"(ptr %a0, ptr %a1, i32 %a2) comdat {
L0:
  %v14 = alloca ptr, align 8
  %v16 = alloca ptr, align 8
  %v54 = alloca i32, align 4
  store ptr %a0, ptr %v14, align 8
  store ptr %a1, ptr %v16, align 8
  store i32 %a2, ptr %v54, align 4
  %t0 = load ptr, ptr %v14, align 8
  %t1 = load i32, ptr %v54, align 4
  %t2 = call i32 %t0(i32 %t1)
  %t3 = load ptr, ptr %v16, align 8
  %t4 = load i32, ptr %v54, align 4
  %t5 = call i32 %t3(i32 %t4)
  %t6 = add nsw i32 %t2, %t5
  ret i32 %t6
}

$"??$pick@HH@@YAHP6AHH@Z0H@Z" = comdat any

define linkonce_odr dso_local i32 @"??$pick@MM@@YAHP6AMM@Z0M@Z"(ptr %a0, ptr %a1, float %a2) comdat {
L0:
  %v14 = alloca ptr, align 8
  %v16 = alloca ptr, align 8
  %v54 = alloca float, align 4
  store ptr %a0, ptr %v14, align 8
  store ptr %a1, ptr %v16, align 8
  store float %a2, ptr %v54, align 4
  %t0 = load ptr, ptr %v14, align 8
  %t1 = load float, ptr %v54, align 4
  %t2 = call float %t0(float %t1)
  %t3 = load ptr, ptr %v16, align 8
  %t4 = load float, ptr %v54, align 4
  %t5 = call float %t3(float %t4)
  %t6 = fadd float %t2, %t5
  %t7 = fptosi float %t6 to i32
  ret i32 %t7
}

$"??$pick@MM@@YAHP6AMM@Z0M@Z" = comdat any

define linkonce_odr dso_local i32 @"??$four@HH@@YAHP6AHH@Z000H@Z"(ptr %a0, ptr %a1, ptr %a2, ptr %a3, i32 %a4) comdat {
L0:
  %v31 = alloca ptr, align 8
  %v33 = alloca ptr, align 8
  %v35 = alloca ptr, align 8
  %v37 = alloca ptr, align 8
  %v54 = alloca i32, align 4
  store ptr %a0, ptr %v31, align 8
  store ptr %a1, ptr %v33, align 8
  store ptr %a2, ptr %v35, align 8
  store ptr %a3, ptr %v37, align 8
  store i32 %a4, ptr %v54, align 4
  %t0 = load ptr, ptr %v31, align 8
  %t1 = load i32, ptr %v54, align 4
  %t2 = call i32 %t0(i32 %t1)
  %t3 = load ptr, ptr %v33, align 8
  %t4 = load i32, ptr %v54, align 4
  %t5 = call i32 %t3(i32 %t4)
  %t6 = add nsw i32 %t2, %t5
  %t7 = load ptr, ptr %v35, align 8
  %t8 = load i32, ptr %v54, align 4
  %t9 = call i32 %t7(i32 %t8)
  %t10 = add nsw i32 %t6, %t9
  %t11 = load ptr, ptr %v37, align 8
  %t12 = load i32, ptr %v54, align 4
  %t13 = call i32 %t11(i32 %t12)
  %t14 = add nsw i32 %t10, %t13
  ret i32 %t14
}

$"??$four@HH@@YAHP6AHH@Z000H@Z" = comdat any

