target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?get@?$Pick@U?$Al@H@@$00@@SAHXZ"()
  br i1 true, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t1 = phi i32 [ 10, %L1 ], [ 20, %L2 ]
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define linkonce_odr dso_local i32 @"?get@?$Pick@U?$Al@H@@$00@@SAHXZ"() comdat {
L0:
  ret i32 1
}

$"?get@?$Pick@U?$Al@H@@$00@@SAHXZ" = comdat any

