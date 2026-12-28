target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?Get@?$Ad@UA@@@@SAHXZ"()
  %t1 = mul nsw i32 %t0, 100
  %t2 = call i32 @"?Get@?$Ad@UB@@@@SAHXZ"()
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i32 @"?Get@?$Ad@UC@@@@SAHXZ"()
  %t6 = add nsw i32 %t4, %t5
  %t7 = call i32 @"?Get@?$Named@P8A@@EAAXAEBUP@@@Z$1?Reset@1@QEAAX0@Z@@SAHXZ"()
  %t8 = add nsw i32 %t6, %t7
  ret i32 %t8
}

define linkonce_odr dso_local i32 @"?Get@?$Ad@UA@@@@SAHXZ"() comdat {
L0:
  br i1 true, label %L1, label %L2
L1:
  ret i32 1
L2:
  ret i32 2
L3:
  unreachable
}

$"?Get@?$Ad@UA@@@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?Get@?$Ad@UB@@@@SAHXZ"() comdat {
L0:
  br i1 false, label %L1, label %L2
L1:
  ret i32 1
L2:
  ret i32 2
L3:
  unreachable
}

$"?Get@?$Ad@UB@@@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?Get@?$Ad@UC@@@@SAHXZ"() comdat {
L0:
  br i1 false, label %L1, label %L2
L1:
  ret i32 1
L2:
  ret i32 2
L3:
  unreachable
}

$"?Get@?$Ad@UC@@@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?Get@?$Named@P8A@@EAAXAEBUP@@@Z$1?Reset@1@QEAAX0@Z@@SAHXZ"() comdat {
L0:
  ret i32 7
}

$"?Get@?$Named@P8A@@EAAXAEBUP@@@Z$1?Reset@1@QEAAX0@Z@@SAHXZ" = comdat any

