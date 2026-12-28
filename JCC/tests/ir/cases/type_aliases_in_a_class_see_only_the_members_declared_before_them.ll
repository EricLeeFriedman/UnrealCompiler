target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?Id@Mid@@SAHXZ"()
  ret i32 %t0
}

define linkonce_odr dso_local i32 @"?Id@Mid@@SAHXZ"() comdat {
L0:
  %t0 = call i32 @"?Do@?$Init@UMid@@URoot@@@@SAHXZ"()
  %t1 = add nsw i32 10, %t0
  ret i32 %t1
}

$"?Id@Mid@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?Do@?$Init@UMid@@URoot@@@@SAHXZ"() comdat {
L0:
  %t0 = call i32 @"?Id@Root@@SAHXZ"()
  ret i32 %t0
}

$"?Do@?$Init@UMid@@URoot@@@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?Id@Root@@SAHXZ"() comdat {
L0:
  %t0 = call i32 @"?Do@?$Init@URoot@@X@@SAHXZ"()
  %t1 = add nsw i32 1, %t0
  ret i32 %t1
}

$"?Id@Root@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?Do@?$Init@URoot@@X@@SAHXZ"() comdat {
L0:
  ret i32 0
}

$"?Do@?$Init@URoot@@X@@SAHXZ" = comdat any

