target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$through@H@@YAHH@Z"(i32 4)
  %t1 = mul nsw i32 %t0, 1000
  %t2 = call i32 @"??$pointed@D@@YAHD@Z"(i8 97)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define linkonce_odr dso_local i32 @"??$through@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v21 = alloca i32, align 4
  store i32 %a0, ptr %v21, align 4
  %t0 = sub nsw i32 0, 3
  %t1 = load i32, ptr %v21, align 4
  %t2 = sub nsw i32 %t0, %t1
  %t3 = call i32 @"??$call@P6AHH@Z@@YAHP6AHH@ZH@Z"(ptr @"abs", i32 %t2)
  ret i32 %t3
}

$"??$through@H@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$pointed@D@@YAHD@Z"(i8 %a0) comdat {
L0:
  %v27 = alloca i8, align 1
  %v33 = alloca ptr, align 8
  %v35 = alloca ptr, align 8
  store i8 %a0, ptr %v27, align 1
  store ptr @"toupper", ptr %v33, align 8
  store ptr @"toupper", ptr %v35, align 8
  %t0 = load ptr, ptr %v33, align 8
  %t1 = load i8, ptr %v27, align 1
  %t2 = sext i8 %t1 to i32
  %t3 = call i32 %t0(i32 %t2)
  %t4 = load ptr, ptr %v35, align 8
  %t5 = sext i8 98 to i32
  %t6 = call i32 %t4(i32 %t5)
  %t7 = add nsw i32 %t3, %t6
  %t8 = sext i8 99 to i32
  %t9 = call i32 @"??$call@P6AHH@Z@@YAHP6AHH@ZH@Z"(ptr @"toupper", i32 %t8)
  %t10 = add nsw i32 %t7, %t9
  ret i32 %t10
}

$"??$pointed@D@@YAHD@Z" = comdat any

define linkonce_odr dso_local i32 @"??$call@P6AHH@Z@@YAHP6AHH@ZH@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v16 = alloca ptr, align 8
  %v17 = alloca i32, align 4
  store ptr %a0, ptr %v16, align 8
  store i32 %a1, ptr %v17, align 4
  %t0 = load ptr, ptr %v16, align 8
  %t1 = load i32, ptr %v17, align 4
  %t2 = call i32 %t0(i32 %t1)
  ret i32 %t2
}

$"??$call@P6AHH@Z@@YAHP6AHH@ZH@Z" = comdat any

declare dso_local i32 @"abs"(i32)

declare dso_local i32 @"toupper"(i32)

