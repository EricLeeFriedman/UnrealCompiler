target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?g@?$B@$0A@$0A@@@SAHXZ"()
  %t1 = call i32 @"?f@?$D@$0A@$0?0@@@SAHXZ"()
  %t2 = add nsw i32 %t0, %t1
  %t3 = call i32 @"?f@?$B@$0A@$1?x@A@@QEAAXXZ@@SAHXZ"()
  %t4 = add nsw i32 %t2, %t3
  %t5 = call i32 @"?f@?$D@$0A@$0A@@@SAHXZ"()
  %t6 = add nsw i32 %t4, %t5
  %t7 = sub nsw i32 %t6, 2
  ret i32 %t7
}

define linkonce_odr dso_local i32 @"?g@?$B@$0A@$0A@@@SAHXZ"() comdat {
L0:
  ret i32 2
}

$"?g@?$B@$0A@$0A@@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@?$D@$0A@$0?0@@@SAHXZ"() comdat {
L0:
  ret i32 3
}

$"?f@?$D@$0A@$0?0@@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@?$B@$0A@$1?x@A@@QEAAXXZ@@SAHXZ"() comdat {
L0:
  ret i32 1
}

$"?f@?$B@$0A@$1?x@A@@QEAAXXZ@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@?$D@$0A@$0A@@@SAHXZ"() comdat {
L0:
  ret i32 3
}

$"?f@?$D@$0A@$0A@@@SAHXZ" = comdat any

