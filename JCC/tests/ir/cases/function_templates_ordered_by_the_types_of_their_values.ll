target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?numbers@@3PAHA" = dso_local global [3 x i32] zeroinitializer, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = call i32 @"??$bound@H$02@@YAHAEAY02H@Z"(ptr @"?numbers@@3PAHA")
  %t1 = load i8, ptr %m0, align 1
  %t2 = call i32 @"??$value@H$02@@YAHU?$Any@$MH02@@H@Z"(i8 %t1, i32 1)
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t0, %t3
  %t5 = call i32 @"??$size@H$02@@YAHAEAY02$$CBH@Z"(ptr @"?numbers@@3PAHA")
  %t6 = mul nsw i32 %t5, 100
  %t7 = add nsw i32 %t4, %t6
  ret i32 %t7
}

define linkonce_odr dso_local i32 @"??$bound@H$02@@YAHAEAY02H@Z"(ptr %a0) comdat {
L0:
  %v22 = alloca ptr, align 8
  store ptr %a0, ptr %v22, align 8
  ret i32 1
}

$"??$bound@H$02@@YAHAEAY02H@Z" = comdat any

define linkonce_odr dso_local i32 @"??$value@H$02@@YAHU?$Any@$MH02@@H@Z"(i8 %a0, i32 %a1) comdat {
L0:
  %v32 = alloca [1 x i8], align 1
  %v33 = alloca i32, align 4
  store i8 %a0, ptr %v32, align 1
  store i32 %a1, ptr %v33, align 4
  ret i32 3
}

$"??$value@H$02@@YAHU?$Any@$MH02@@H@Z" = comdat any

define linkonce_odr dso_local i32 @"??$size@H$02@@YAHAEAY02$$CBH@Z"(ptr %a0) comdat {
L0:
  %v44 = alloca ptr, align 8
  store ptr %a0, ptr %v44, align 8
  ret i32 5
}

$"??$size@H$02@@YAHAEAY02$$CBH@Z" = comdat any

