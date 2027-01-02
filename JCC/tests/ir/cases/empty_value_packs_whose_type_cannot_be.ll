target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v56 = alloca i32, align 4
  %v57 = alloca i32, align 4
  store i32 0, ptr %v56, align 4
  %t0 = call i32 @"??$ref@H$S@@YAHPEAH@Z"(ptr %v56)
  store i32 %t0, ptr %v57, align 4
  %t1 = load i32, ptr %v57, align 4
  %t2 = mul nsw i32 %t1, 3
  %t3 = call i32 (...) @"??$ref@X@@YAHZZ"(ptr null)
  %t4 = add nsw i32 %t2, %t3
  store i32 %t4, ptr %v57, align 4
  %t5 = load i32, ptr %v57, align 4
  %t6 = mul nsw i32 %t5, 3
  %t7 = call i32 (ptr, ...) @"??$pointer@H@@YAHAEBHZZ"(ptr %v56)
  %t8 = add nsw i32 %t6, %t7
  store i32 %t8, ptr %v57, align 4
  %t9 = load i32, ptr %v57, align 4
  %t10 = mul nsw i32 %t9, 3
  store i32 3, ptr %m0, align 4
  %t11 = call i32 @"??$pointer@H$S@@YAH$$QEAH@Z"(ptr %m0)
  %t12 = add nsw i32 %t10, %t11
  store i32 %t12, ptr %v57, align 4
  %t13 = load i32, ptr %v57, align 4
  %t14 = mul nsw i32 %t13, 3
  %t15 = call i32 @"??$function@H$S@@YAHH@Z"(i32 1)
  %t16 = add nsw i32 %t14, %t15
  store i32 %t16, ptr %v57, align 4
  %t17 = load i32, ptr %v57, align 4
  %t18 = mul nsw i32 %t17, 3
  %t19 = call i32 @"??$function@$$BY01H@@YAHJ@Z"(i32 1)
  %t20 = add nsw i32 %t18, %t19
  store i32 %t20, ptr %v57, align 4
  %t21 = load i32, ptr %v57, align 4
  %t22 = mul nsw i32 %t21, 3
  %t23 = call i32 @"??$array@H$S@@YAHH@Z"(i32 1)
  %t24 = add nsw i32 %t22, %t23
  store i32 %t24, ptr %v57, align 4
  %t25 = load i32, ptr %v57, align 4
  %t26 = mul nsw i32 %t25, 3
  %t27 = call i32 @"??$array@X@@YAHJ@Z"(i32 1)
  %t28 = add nsw i32 %t26, %t27
  store i32 %t28, ptr %v57, align 4
  %t29 = load i32, ptr %v57, align 4
  %t30 = mul nsw i32 %t29, 3
  %t31 = call i32 @"??$each@HD$$Z$S@@YAHH@Z"(i32 1)
  %t32 = add nsw i32 %t30, %t31
  ret i32 %t32
}

define linkonce_odr dso_local i32 @"??$ref@H$S@@YAHPEAH@Z"(ptr %a0) comdat {
L0:
  %v13 = alloca ptr, align 8
  store ptr %a0, ptr %v13, align 8
  ret i32 1
}

$"??$ref@H$S@@YAHPEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$ref@X@@YAHZZ"(...) comdat {
L0:
  ret i32 2
}

$"??$ref@X@@YAHZZ" = comdat any

define linkonce_odr dso_local i32 @"??$pointer@H@@YAHAEBHZZ"(ptr %a0, ...) comdat {
L0:
  %v25 = alloca ptr, align 8
  store ptr %a0, ptr %v25, align 8
  ret i32 2
}

$"??$pointer@H@@YAHAEBHZZ" = comdat any

define linkonce_odr dso_local i32 @"??$pointer@H$S@@YAH$$QEAH@Z"(ptr %a0) comdat {
L0:
  %v21 = alloca ptr, align 8
  store ptr %a0, ptr %v21, align 8
  ret i32 1
}

$"??$pointer@H$S@@YAH$$QEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$function@H$S@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v30 = alloca i32, align 4
  store i32 %a0, ptr %v30, align 4
  ret i32 1
}

$"??$function@H$S@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$function@$$BY01H@@YAHJ@Z"(i32 %a0) comdat {
L0:
  %v34 = alloca i32, align 4
  store i32 %a0, ptr %v34, align 4
  ret i32 2
}

$"??$function@$$BY01H@@YAHJ@Z" = comdat any

define linkonce_odr dso_local i32 @"??$array@H$S@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v39 = alloca i32, align 4
  store i32 %a0, ptr %v39, align 4
  ret i32 1
}

$"??$array@H$S@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$array@X@@YAHJ@Z"(i32 %a0) comdat {
L0:
  %v43 = alloca i32, align 4
  store i32 %a0, ptr %v43, align 4
  ret i32 2
}

$"??$array@X@@YAHJ@Z" = comdat any

define linkonce_odr dso_local i32 @"??$each@HD$$Z$S@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v48 = alloca i32, align 4
  store i32 %a0, ptr %v48, align 4
  ret i32 1
}

$"??$each@HD$$Z$S@@YAHH@Z" = comdat any

