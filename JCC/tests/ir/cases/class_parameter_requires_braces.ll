target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?f@?$S@$2UV@@H00H0A@@@@SAHXZ"()
  %t1 = mul nsw i32 %t0, 1000
  %t2 = call i32 @"?f@?$S@$2UV@@H0A@H0A@@@@SAHXZ"()
  %t3 = mul nsw i32 %t2, 100
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i32 @"?f@?$T@$00@@SAHXZ"()
  %t6 = mul nsw i32 %t5, 10
  %t7 = add nsw i32 %t4, %t6
  %t8 = call i32 @"?f@?$T@$0A@@@SAHXZ"()
  %t9 = add nsw i32 %t7, %t8
  ret i32 %t9
}

define linkonce_odr dso_local i32 @"?f@?$S@$2UV@@H00H0A@@@@SAHXZ"() comdat {
L0:
  ret i32 1
}

$"?f@?$S@$2UV@@H00H0A@@@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@?$S@$2UV@@H0A@H0A@@@@SAHXZ"() comdat {
L0:
  ret i32 2
}

$"?f@?$S@$2UV@@H0A@H0A@@@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@?$T@$00@@SAHXZ"() comdat {
L0:
  ret i32 3
}

$"?f@?$T@$00@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@?$T@$0A@@@SAHXZ"() comdat {
L0:
  ret i32 4
}

$"?f@?$T@$0A@@@SAHXZ" = comdat any

