target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = mul nsw i32 1, 100
  %t1 = call i32 @"?f@?$Link@$0BI@@@SAHXZ"()
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define linkonce_odr dso_local i32 @"?f@?$Link@$0BI@@@SAHXZ"() comdat {
L0:
  %t0 = call i32 @"?f@?$Link@$0BH@@@SAHXZ"()
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

$"?f@?$Link@$0BI@@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@?$Link@$0BH@@@SAHXZ"() comdat {
L0:
  %t0 = call i32 @"?f@?$Link@$0BG@@@SAHXZ"()
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

$"?f@?$Link@$0BH@@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@?$Link@$0BG@@@SAHXZ"() comdat {
L0:
  %t0 = call i32 @"?f@?$Link@$0BF@@@SAHXZ"()
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

$"?f@?$Link@$0BG@@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@?$Link@$0BF@@@SAHXZ"() comdat {
L0:
  %t0 = call i32 @"?f@?$Link@$0BE@@@SAHXZ"()
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

$"?f@?$Link@$0BF@@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@?$Link@$0BE@@@SAHXZ"() comdat {
L0:
  %t0 = call i32 @"?f@?$Link@$0BD@@@SAHXZ"()
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

$"?f@?$Link@$0BE@@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@?$Link@$0BD@@@SAHXZ"() comdat {
L0:
  %t0 = call i32 @"?f@?$Link@$0BC@@@SAHXZ"()
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

$"?f@?$Link@$0BD@@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@?$Link@$0BC@@@SAHXZ"() comdat {
L0:
  %t0 = call i32 @"?f@?$Link@$0BB@@@SAHXZ"()
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

$"?f@?$Link@$0BC@@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@?$Link@$0BB@@@SAHXZ"() comdat {
L0:
  %t0 = call i32 @"?f@?$Link@$0BA@@@SAHXZ"()
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

$"?f@?$Link@$0BB@@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@?$Link@$0BA@@@SAHXZ"() comdat {
L0:
  %t0 = call i32 @"?f@?$Link@$0P@@@SAHXZ"()
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

$"?f@?$Link@$0BA@@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@?$Link@$0P@@@SAHXZ"() comdat {
L0:
  %t0 = call i32 @"?f@?$Link@$0O@@@SAHXZ"()
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

$"?f@?$Link@$0P@@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@?$Link@$0O@@@SAHXZ"() comdat {
L0:
  %t0 = call i32 @"?f@?$Link@$0N@@@SAHXZ"()
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

$"?f@?$Link@$0O@@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@?$Link@$0N@@@SAHXZ"() comdat {
L0:
  %t0 = call i32 @"?f@?$Link@$0M@@@SAHXZ"()
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

$"?f@?$Link@$0N@@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@?$Link@$0M@@@SAHXZ"() comdat {
L0:
  %t0 = call i32 @"?f@?$Link@$0L@@@SAHXZ"()
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

$"?f@?$Link@$0M@@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@?$Link@$0L@@@SAHXZ"() comdat {
L0:
  %t0 = call i32 @"?f@?$Link@$09@@SAHXZ"()
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

$"?f@?$Link@$0L@@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@?$Link@$09@@SAHXZ"() comdat {
L0:
  %t0 = call i32 @"?f@?$Link@$08@@SAHXZ"()
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

$"?f@?$Link@$09@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@?$Link@$08@@SAHXZ"() comdat {
L0:
  %t0 = call i32 @"?f@?$Link@$07@@SAHXZ"()
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

$"?f@?$Link@$08@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@?$Link@$07@@SAHXZ"() comdat {
L0:
  %t0 = call i32 @"?f@?$Link@$06@@SAHXZ"()
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

$"?f@?$Link@$07@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@?$Link@$06@@SAHXZ"() comdat {
L0:
  %t0 = call i32 @"?f@?$Link@$05@@SAHXZ"()
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

$"?f@?$Link@$06@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@?$Link@$05@@SAHXZ"() comdat {
L0:
  %t0 = call i32 @"?f@?$Link@$04@@SAHXZ"()
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

$"?f@?$Link@$05@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@?$Link@$04@@SAHXZ"() comdat {
L0:
  %t0 = call i32 @"?f@?$Link@$03@@SAHXZ"()
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

$"?f@?$Link@$04@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@?$Link@$03@@SAHXZ"() comdat {
L0:
  %t0 = call i32 @"?f@?$Link@$02@@SAHXZ"()
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

$"?f@?$Link@$03@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@?$Link@$02@@SAHXZ"() comdat {
L0:
  %t0 = call i32 @"?f@?$Link@$01@@SAHXZ"()
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

$"?f@?$Link@$02@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@?$Link@$01@@SAHXZ"() comdat {
L0:
  %t0 = call i32 @"?f@?$Link@$00@@SAHXZ"()
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

$"?f@?$Link@$01@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@?$Link@$00@@SAHXZ"() comdat {
L0:
  %t0 = call i32 @"?f@?$Link@$0A@@@SAHXZ"()
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

$"?f@?$Link@$00@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@?$Link@$0A@@@SAHXZ"() comdat {
L0:
  ret i32 0
}

$"?f@?$Link@$0A@@@SAHXZ" = comdat any

