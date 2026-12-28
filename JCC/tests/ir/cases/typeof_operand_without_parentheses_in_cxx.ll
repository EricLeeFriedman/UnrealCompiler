target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?g@@3HA" = dso_local global i32 5, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v18 = alloca i32, align 4
  %v19 = alloca ptr, align 8
  %v20 = alloca i32, align 4
  %v21 = alloca ptr, align 8
  store i32 3, ptr %v18, align 4
  store ptr @"?g@@3HA", ptr %v19, align 8
  store i32 4, ptr %v20, align 4
  store ptr @"?g@@3HA", ptr %v21, align 8
  %t0 = load i32, ptr %v18, align 4
  %t1 = load ptr, ptr %v19, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t0, %t2
  %t4 = load i32, ptr %v20, align 4
  %t5 = add nsw i32 %t3, %t4
  %t6 = load ptr, ptr %v21, align 8
  %t7 = load i32, ptr %t6, align 4
  %t8 = add nsw i32 %t5, %t7
  %t9 = call i32 @"??$twice@H@@YAHH@Z"(i32 10)
  %t10 = add nsw i32 %t8, %t9
  ret i32 %t10
}

define linkonce_odr dso_local i32 @"??$twice@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v13 = alloca i32, align 4
  %v16 = alloca i32, align 4
  store i32 %a0, ptr %v13, align 4
  %t0 = load i32, ptr %v13, align 4
  store i32 %t0, ptr %v16, align 4
  %t1 = load i32, ptr %v16, align 4
  %t2 = load i32, ptr %v13, align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$twice@H@@YAHH@Z" = comdat any

