target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v33 = alloca i32, align 4
  %t0 = call i32 @"??$quiet@UCmp@@UQuiet@@@@YAHXZ"()
  %t1 = mul nsw i32 %t0, 10
  %t2 = call i32 @"??$quiet@UCmp@@ULoud@@@@YAHXZ"()
  %t3 = add nsw i32 %t1, %t2
  store i32 %t3, ptr %v33, align 4
  %t4 = load i32, ptr %v33, align 4
  %t5 = add nsw i32 %t4, 3
  ret i32 %t5
}

define linkonce_odr dso_local i32 @"??$quiet@UCmp@@UQuiet@@@@YAHXZ"() comdat {
L0:
  ret i32 1
}

$"??$quiet@UCmp@@UQuiet@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$quiet@UCmp@@ULoud@@@@YAHXZ"() comdat {
L0:
  ret i32 0
}

$"??$quiet@UCmp@@ULoud@@@@YAHXZ" = comdat any

