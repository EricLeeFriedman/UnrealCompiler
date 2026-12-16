target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$size_of_argument@$$A8@@EGBAHH@Z@@YAHXZ"()
  %t1 = call i32 @"??$size_of_argument@$$A8@@EHCAHH@Z@@YAHXZ"()
  %t2 = add nsw i32 %t0, %t1
  %t3 = call i32 @"??$size_of_argument@P8Plain@@EGBAHXZ@@YAHXZ"()
  %t4 = add nsw i32 %t2, %t3
  %t5 = call i32 @"??$size_of_argument@P8Plain@@EHAAHXZ@@YAHXZ"()
  %t6 = add nsw i32 %t4, %t5
  %t7 = call i32 @"??$size_of_argument@P8Plain@@EGCAHXZ@@YAHXZ"()
  %t8 = add nsw i32 %t6, %t7
  ret i32 %t8
}

define linkonce_odr dso_local i32 @"??$size_of_argument@$$A8@@EGBAHH@Z@@YAHXZ"() comdat {
L0:
  ret i32 1
}

$"??$size_of_argument@$$A8@@EGBAHH@Z@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$size_of_argument@$$A8@@EHCAHH@Z@@YAHXZ"() comdat {
L0:
  ret i32 1
}

$"??$size_of_argument@$$A8@@EHCAHH@Z@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$size_of_argument@P8Plain@@EGBAHXZ@@YAHXZ"() comdat {
L0:
  ret i32 1
}

$"??$size_of_argument@P8Plain@@EGBAHXZ@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$size_of_argument@P8Plain@@EHAAHXZ@@YAHXZ"() comdat {
L0:
  ret i32 1
}

$"??$size_of_argument@P8Plain@@EHAAHXZ@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$size_of_argument@P8Plain@@EGCAHXZ@@YAHXZ"() comdat {
L0:
  ret i32 1
}

$"??$size_of_argument@P8Plain@@EGCAHXZ@@YAHXZ" = comdat any

