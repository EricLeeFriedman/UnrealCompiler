target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?c_g@w@c_V@@YAHH@Z"(i32 %a0) {
L0:
  %v13 = alloca i32, align 4
  store i32 %a0, ptr %v13, align 4
  ret i32 1
}

define dso_local i32 @"?c_g@c_V@@YAHJ@Z"(i32 %a0) {
L0:
  %v15 = alloca i32, align 4
  store i32 %a0, ptr %v15, align 4
  ret i32 2
}

define dso_local i32 @"?c_g@c_X@@YAHN@Z"(double %a0) {
L0:
  %v18 = alloca double, align 8
  store double %a0, ptr %v18, align 8
  ret i32 3
}

define dso_local i32 @"?c_q@@YAHM@Z"(float %a0) {
L0:
  %v33 = alloca float, align 4
  store float %a0, ptr %v33, align 4
  ret i32 7
}

define dso_local i32 @"?c_q@c_U@@YAHH@Z"(i32 %a0) {
L0:
  %v36 = alloca i32, align 4
  store i32 %a0, ptr %v36, align 4
  ret i32 8
}

define dso_local i32 @"?c_q@c_N@@YAHM@Z"(float %a0) {
L0:
  %v40 = alloca float, align 4
  store float %a0, ptr %v40, align 4
  ret i32 9
}

define dso_local i32 @"?c_functions@@YAHXZ"() {
L0:
  %v46 = alloca ptr, align 8
  %v48 = alloca ptr, align 8
  %v50 = alloca ptr, align 8
  store ptr @"?c_g@w@c_V@@YAHH@Z", ptr %v46, align 8
  store ptr @"?c_g@c_V@@YAHJ@Z", ptr %v48, align 8
  store ptr @"?c_g@c_X@@YAHN@Z", ptr %v50, align 8
  %t0 = load ptr, ptr %v46, align 8
  %t1 = call i32 %t0(i32 1)
  %t2 = mul nsw i32 %t1, 100
  %t3 = load ptr, ptr %v48, align 8
  %t4 = call i32 %t3(i32 1)
  %t5 = mul nsw i32 %t4, 10
  %t6 = add nsw i32 %t2, %t5
  %t7 = load ptr, ptr %v50, align 8
  %t8 = sitofp i32 1 to double
  %t9 = call i32 %t7(double %t8)
  %t10 = add nsw i32 %t6, %t9
  ret i32 %t10
}

define dso_local i32 @"?c_templates@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v54 = alloca ptr, align 8
  %v56 = alloca ptr, align 8
  %v58 = alloca ptr, align 8
  %v59 = alloca ptr, align 8
  %v60 = alloca ptr, align 8
  store ptr @"??$c_m@H@c_Y@@YAHAEBQEAPEAH@Z", ptr %v54, align 8
  store ptr @"??$c_m@H@@YAHAEBQEAH@Z", ptr %v56, align 8
  store ptr @"??$c_m@H@@YAHAEBH@Z", ptr %v58, align 8
  store ptr null, ptr %v59, align 8
  store ptr null, ptr %v60, align 8
  %t0 = load ptr, ptr %v54, align 8
  %t1 = call i32 %t0(ptr %v59)
  %t2 = mul nsw i32 %t1, 100
  %t3 = load ptr, ptr %v56, align 8
  %t4 = call i32 %t3(ptr %v60)
  %t5 = mul nsw i32 %t4, 10
  %t6 = add nsw i32 %t2, %t5
  %t7 = load ptr, ptr %v58, align 8
  store i32 1, ptr %m0, align 4
  %t8 = call i32 %t7(ptr %m0)
  %t9 = add nsw i32 %t6, %t8
  ret i32 %t9
}

define dso_local i32 @"?c_qualified@@YAHXZ"() {
L0:
  %v63 = alloca ptr, align 8
  store ptr @"?c_q@c_N@@YAHM@Z", ptr %v63, align 8
  %t0 = load ptr, ptr %v63, align 8
  %t1 = sitofp i32 1 to float
  %t2 = call i32 %t0(float %t1)
  ret i32 %t2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?c_functions@@YAHXZ"()
  %t1 = mul nsw i32 %t0, 10000
  %t2 = call i32 @"?c_templates@@YAHXZ"()
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i32 @"?c_qualified@@YAHXZ"()
  %t6 = add nsw i32 %t4, %t5
  ret i32 %t6
}

define linkonce_odr dso_local i32 @"??$c_m@H@c_Y@@YAHAEBQEAPEAH@Z"(ptr %a0) comdat {
L0:
  %v30 = alloca ptr, align 8
  store ptr %a0, ptr %v30, align 8
  ret i32 6
}

$"??$c_m@H@c_Y@@YAHAEBQEAPEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$c_m@H@@YAHAEBQEAH@Z"(ptr %a0) comdat {
L0:
  %v25 = alloca ptr, align 8
  store ptr %a0, ptr %v25, align 8
  ret i32 5
}

$"??$c_m@H@@YAHAEBQEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$c_m@H@@YAHAEBH@Z"(ptr %a0) comdat {
L0:
  %v21 = alloca ptr, align 8
  store ptr %a0, ptr %v21, align 8
  ret i32 4
}

$"??$c_m@H@@YAHAEBH@Z" = comdat any

