target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$traits@U?$It@$00@@@@YAHXZ"()
  %t1 = call i32 @"??$traits@UJ@@@@YAHXZ"()
  %t2 = mul nsw i32 %t1, 2
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

define linkonce_odr dso_local i32 @"??$traits@U?$It@$00@@@@YAHXZ"() comdat {
L0:
  %v40 = alloca i32, align 4
  store i32 0, ptr %v40, align 4
  %t0 = load i32, ptr %v40, align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr %v40, align 4
  %t2 = load i32, ptr %v40, align 4
  %t3 = add nsw i32 %t2, 10
  store i32 %t3, ptr %v40, align 4
  %t4 = load i32, ptr %v40, align 4
  %t5 = add nsw i32 %t4, 1000
  store i32 %t5, ptr %v40, align 4
  %t6 = load i32, ptr %v40, align 4
  %t7 = add nsw i32 %t6, 100000
  store i32 %t7, ptr %v40, align 4
  %t8 = load i32, ptr %v40, align 4
  ret i32 %t8
}

$"??$traits@U?$It@$00@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$traits@UJ@@@@YAHXZ"() comdat {
L0:
  %v40 = alloca i32, align 4
  store i32 0, ptr %v40, align 4
  %t0 = load i32, ptr %v40, align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr %v40, align 4
  %t2 = load i32, ptr %v40, align 4
  %t3 = add nsw i32 %t2, 10
  store i32 %t3, ptr %v40, align 4
  %t4 = load i32, ptr %v40, align 4
  %t5 = add nsw i32 %t4, 1000
  store i32 %t5, ptr %v40, align 4
  %t6 = load i32, ptr %v40, align 4
  %t7 = add nsw i32 %t6, 100000
  store i32 %t7, ptr %v40, align 4
  %t8 = load i32, ptr %v40, align 4
  ret i32 %t8
}

$"??$traits@UJ@@@@YAHXZ" = comdat any

