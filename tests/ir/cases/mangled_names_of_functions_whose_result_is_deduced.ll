target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v37 = alloca i32, align 4
  %v38 = alloca [1 x i8], align 1
  store i32 0, ptr %v37, align 4
  %t0 = call i32 @"??$f3@H@@YA?A_PH@Z"(i32 2)
  %t1 = call ptr @"??$f4@H@@YA?A_TAEAH@Z"(ptr %v37)
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t0, %t2
  %t4 = call ptr @"??$f5@H@@YAAEB_PAEAH@Z"(ptr %v37)
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t3, %t5
  %t7 = call ptr @"??$f7@H@@YAAEA_PAEAH@Z"(ptr %v37)
  %t8 = load i32, ptr %t7, align 4
  %t9 = add nsw i32 %t6, %t8
  %t10 = call i32 @"?m@?$C@H@@QEAA@XZ"(ptr %v38)
  %t11 = add nsw i32 %t9, %t10
  %t12 = call i32 @"??$n@H@?$C@H@@QEAA?A_PH@Z"(ptr %v38, i32 1)
  %t13 = add nsw i32 %t11, %t12
  ret i32 %t13
}

define linkonce_odr dso_local i32 @"??$f3@H@@YA?A_PH@Z"(i32 %a0) comdat {
L0:
  %v12 = alloca i32, align 4
  store i32 %a0, ptr %v12, align 4
  %t0 = load i32, ptr %v12, align 4
  ret i32 %t0
}

$"??$f3@H@@YA?A_PH@Z" = comdat any

define linkonce_odr dso_local ptr @"??$f4@H@@YA?A_TAEAH@Z"(ptr %a0) comdat {
L0:
  %v16 = alloca ptr, align 8
  store ptr %a0, ptr %v16, align 8
  %t0 = load ptr, ptr %v16, align 8
  ret ptr %t0
}

$"??$f4@H@@YA?A_TAEAH@Z" = comdat any

define linkonce_odr dso_local ptr @"??$f5@H@@YAAEB_PAEAH@Z"(ptr %a0) comdat {
L0:
  %v20 = alloca ptr, align 8
  store ptr %a0, ptr %v20, align 8
  %t0 = load ptr, ptr %v20, align 8
  ret ptr %t0
}

$"??$f5@H@@YAAEB_PAEAH@Z" = comdat any

define linkonce_odr dso_local ptr @"??$f7@H@@YAAEA_PAEAH@Z"(ptr %a0) comdat {
L0:
  %v24 = alloca ptr, align 8
  store ptr %a0, ptr %v24, align 8
  %t0 = load ptr, ptr %v24, align 8
  ret ptr %t0
}

$"??$f7@H@@YAAEA_PAEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"?m@?$C@H@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 1
}

$"?m@?$C@H@@QEAA@XZ" = comdat any

define linkonce_odr dso_local i32 @"??$n@H@?$C@H@@QEAA?A_PH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v33 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v33, align 4
  %t0 = load i32, ptr %v33, align 4
  ret i32 %t0
}

$"??$n@H@?$C@H@@QEAA?A_PH@Z" = comdat any

