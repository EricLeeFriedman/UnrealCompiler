target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v76 = alloca [4 x i8], align 4
  %v77 = alloca [4 x i8], align 4
  store i32 10, ptr %v76, align 4
  store i32 3, ptr %v77, align 4
  %t0 = call i32 @"??$calc@Umy@@$0A@@@YAHAEAUmy@@H@Z"(ptr %v76, i32 4)
  %t1 = call i32 @"??$calc@Umy@@$0A@@@YAHAEAUmy@@HH@Z"(ptr %v76, i32 2, i32 3)
  %t2 = mul nsw i32 %t1, 100
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"??$both@Umy@@U1@$0A@$0A@@@YAHAEAUmy@@0@Z"(ptr %v76, ptr %v77)
  %t5 = mul nsw i32 %t4, 10000
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

define linkonce_odr dso_local i32 @"??$calc@Umy@@$0A@@@YAHAEAUmy@@H@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v48 = alloca ptr, align 8
  %v49 = alloca i32, align 4
  store ptr %a0, ptr %v48, align 8
  store i32 %a1, ptr %v49, align 4
  %t0 = load i32, ptr %v49, align 4
  %t1 = load ptr, ptr %v48, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

$"??$calc@Umy@@$0A@@@YAHAEAUmy@@H@Z" = comdat any

define linkonce_odr dso_local i32 @"??$calc@Umy@@$0A@@@YAHAEAUmy@@HH@Z"(ptr %a0, i32 %a1, i32 %a2) comdat {
L0:
  %v54 = alloca ptr, align 8
  %v55 = alloca i32, align 4
  %v56 = alloca i32, align 4
  store ptr %a0, ptr %v54, align 8
  store i32 %a1, ptr %v55, align 4
  store i32 %a2, ptr %v56, align 4
  %t0 = load i32, ptr %v55, align 4
  %t1 = load i32, ptr %v56, align 4
  %t2 = mul nsw i32 %t0, %t1
  %t3 = load ptr, ptr %v54, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

$"??$calc@Umy@@$0A@@@YAHAEAUmy@@HH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$both@Umy@@U1@$0A@$0A@@@YAHAEAUmy@@0@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v71 = alloca ptr, align 8
  %v72 = alloca ptr, align 8
  store ptr %a0, ptr %v71, align 8
  store ptr %a1, ptr %v72, align 8
  %t0 = load ptr, ptr %v71, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v72, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = sub nsw i32 %t1, %t3
  ret i32 %t4
}

$"??$both@Umy@@U1@$0A@$0A@@@YAHAEAUmy@@0@Z" = comdat any

