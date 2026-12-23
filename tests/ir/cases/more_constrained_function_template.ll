target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?lam@@3V<lambda_1>@0?A0x74C3D617@@B" = internal constant [1 x i8] zeroinitializer, align 1

define dso_local i32 @"?g@@YAHH@Z"(i32 %a0) {
L0:
  %v101 = alloca i32, align 4
  store i32 %a0, ptr %v101, align 4
  ret i32 3
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v113 = alloca i32, align 4
  store i32 0, ptr %v113, align 4
  %t0 = call i32 @"??$b@H@@YAHH@Z"(i32 1)
  %t1 = icmp ne i32 %t0, 1
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load i32, ptr %v113, align 4
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr %v113, align 4
  br label %L2
L2:
  %t4 = call i32 @"??$c@H@@YAHH@Z"(i32 1)
  %t5 = icmp ne i32 %t4, 1
  br i1 %t5, label %L3, label %L4
L3:
  %t6 = load i32, ptr %v113, align 4
  %t7 = add nsw i32 %t6, 2
  store i32 %t7, ptr %v113, align 4
  br label %L4
L4:
  %t8 = call i32 @"??$d@HH@@YAHHH@Z"(i32 1, i32 1)
  %t9 = icmp ne i32 %t8, 1
  br i1 %t9, label %L5, label %L6
L5:
  %t10 = load i32, ptr %v113, align 4
  %t11 = add nsw i32 %t10, 4
  store i32 %t11, ptr %v113, align 4
  br label %L6
L6:
  %t12 = call i32 @"??$e@H@@YAHH@Z"(i32 1)
  %t13 = icmp ne i32 %t12, 1
  br i1 %t13, label %L7, label %L8
L7:
  %t14 = load i32, ptr %v113, align 4
  %t15 = add nsw i32 %t14, 8
  store i32 %t15, ptr %v113, align 4
  br label %L8
L8:
  %t16 = call i32 @"??$f@HH@@YAHHH@Z"(i32 1, i32 1)
  %t17 = icmp ne i32 %t16, 1
  br i1 %t17, label %L9, label %L10
L9:
  %t18 = load i32, ptr %v113, align 4
  %t19 = add nsw i32 %t18, 16
  store i32 %t19, ptr %v113, align 4
  br label %L10
L10:
  %t20 = call i32 @"??$k@H@@YAHH@Z"(i32 1)
  %t21 = icmp ne i32 %t20, 1
  br i1 %t21, label %L11, label %L12
L11:
  %t22 = load i32, ptr %v113, align 4
  %t23 = add nsw i32 %t22, 128
  store i32 %t23, ptr %v113, align 4
  br label %L12
L12:
  %t24 = call i32 @"??$m@H@@YAHH@Z"(i32 1)
  %t25 = icmp ne i32 %t24, 1
  br i1 %t25, label %L13, label %L14
L13:
  %t26 = load i32, ptr %v113, align 4
  %t27 = add nsw i32 %t26, 1
  store i32 %t27, ptr %v113, align 4
  br label %L14
L14:
  %t28 = call i32 @"??$bb@H@@YAHH@Z"(i32 1)
  %t29 = icmp ne i32 %t28, 1
  br i1 %t29, label %L15, label %L16
L15:
  %t30 = load i32, ptr %v113, align 4
  %t31 = add nsw i32 %t30, 1
  store i32 %t31, ptr %v113, align 4
  br label %L16
L16:
  %t32 = load i32, ptr %v113, align 4
  ret i32 %t32
}

define linkonce_odr dso_local i32 @"??$b@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v22 = alloca i32, align 4
  store i32 %a0, ptr %v22, align 4
  ret i32 1
}

$"??$b@H@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$c@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v34 = alloca i32, align 4
  store i32 %a0, ptr %v34, align 4
  ret i32 1
}

$"??$c@H@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$d@HH@@YAHHH@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v45 = alloca i32, align 4
  %v46 = alloca i32, align 4
  store i32 %a0, ptr %v45, align 4
  store i32 %a1, ptr %v46, align 4
  ret i32 1
}

$"??$d@HH@@YAHHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$e@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v53 = alloca i32, align 4
  store i32 %a0, ptr %v53, align 4
  ret i32 1
}

$"??$e@H@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f@HH@@YAHHH@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v63 = alloca i32, align 4
  %v64 = alloca i32, align 4
  store i32 %a0, ptr %v63, align 4
  store i32 %a1, ptr %v64, align 4
  ret i32 1
}

$"??$f@HH@@YAHHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$k@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v73 = alloca i32, align 4
  store i32 %a0, ptr %v73, align 4
  ret i32 1
}

$"??$k@H@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$m@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v90 = alloca i32, align 4
  store i32 %a0, ptr %v90, align 4
  ret i32 1
}

$"??$m@H@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$bb@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v93 = alloca i32, align 4
  store i32 %a0, ptr %v93, align 4
  ret i32 1
}

$"??$bb@H@@YAHH@Z" = comdat any

