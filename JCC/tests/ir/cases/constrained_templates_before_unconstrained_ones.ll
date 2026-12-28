target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v40 = alloca [1 x i8], align 1
  %t0 = call i32 @"??$one@H@P@@QEAAHXZ"(ptr %v40)
  %t1 = call i32 @"??$one@N@P@@QEAAHXZ"(ptr %v40)
  %t2 = add nsw i32 %t0, %t1
  %t3 = call i32 @"??$two@D@P@@QEAAHHPEBD@Z"(ptr %v40, i32 1, ptr @.str.0)
  %t4 = mul nsw i32 %t3, 1000
  %t5 = add nsw i32 %t2, %t4
  %t6 = call i32 @"??$f@H@@YAHH@Z"(i32 1)
  %t7 = mul nsw i32 %t6, 10000
  %t8 = add nsw i32 %t5, %t7
  %t9 = call i32 @"??$f@N@@YAHN@Z"(double 0x3FF0000000000000)
  %t10 = mul nsw i32 %t9, 100000
  %t11 = add nsw i32 %t8, %t10
  ret i32 %t11
}

define linkonce_odr dso_local i32 @"??$one@H@P@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 1
}

$"??$one@H@P@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$one@N@P@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 100
}

$"??$one@N@P@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$two@D@P@@QEAAHHPEBD@Z"(ptr %this, i32 %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v27 = alloca i32, align 4
  %v28 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v27, align 4
  store ptr %a1, ptr %v28, align 8
  ret i32 2
}

$"??$two@D@P@@QEAAHHPEBD@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v36 = alloca i32, align 4
  store i32 %a0, ptr %v36, align 4
  ret i32 20
}

$"??$f@H@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f@N@@YAHN@Z"(double %a0) comdat {
L0:
  %v32 = alloca double, align 8
  store double %a0, ptr %v32, align 8
  ret i32 10
}

$"??$f@N@@YAHN@Z" = comdat any

@.str.0 = private unnamed_addr constant [2 x i8] c"x\00", align 1

