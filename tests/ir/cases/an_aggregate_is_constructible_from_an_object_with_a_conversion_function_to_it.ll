target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$make@UU@@USrc@@@@YAHXZ"()
  %t1 = mul nsw i32 %t0, 100
  %t2 = call i32 @"??$make@UU@@UOther@@@@YAHXZ"()
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i32 @"??$make@UU@@U1@@@YAHXZ"()
  %t6 = add nsw i32 %t4, %t5
  ret i32 %t6
}

define dso_local i32 @"?run2@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$base_ok@UU@@AEBUD2@@@@YAHXZ"()
  %t1 = mul nsw i32 %t0, 10
  %t2 = call i32 @"??$base_ok@UD2@@AEBUU@@@@YAHXZ"()
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define linkonce_odr dso_local i32 @"??$make@UU@@USrc@@@@YAHXZ"() comdat {
L0:
  ret i32 1
}

$"??$make@UU@@USrc@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$make@UU@@UOther@@@@YAHXZ"() comdat {
L0:
  ret i32 2
}

$"??$make@UU@@UOther@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$make@UU@@U1@@@YAHXZ"() comdat {
L0:
  ret i32 1
}

$"??$make@UU@@U1@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$base_ok@UU@@AEBUD2@@@@YAHXZ"() comdat {
L0:
  ret i32 1
}

$"??$base_ok@UU@@AEBUD2@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$base_ok@UD2@@AEBUU@@@@YAHXZ"() comdat {
L0:
  ret i32 1
}

$"??$base_ok@UD2@@AEBUU@@@@YAHXZ" = comdat any

