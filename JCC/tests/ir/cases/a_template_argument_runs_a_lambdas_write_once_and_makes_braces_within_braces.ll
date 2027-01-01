target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i64 @"?get@?$Told@$0CAAPOF@@@SA_JXZ"()
  %t1 = trunc i64 %t0 to i32
  %t2 = call i64 @"?get@?$Told@$0NF@@@SA_JXZ"()
  %t3 = trunc i64 %t2 to i32
  %t4 = mul nsw i32 %t3, 10000000
  %t5 = add nsw i32 %t1, %t4
  ret i32 %t5
}

define linkonce_odr dso_local i64 @"?get@?$Told@$0CAAPOF@@@SA_JXZ"() comdat {
L0:
  ret i64 2101221
}

$"?get@?$Told@$0CAAPOF@@@SA_JXZ" = comdat any

define linkonce_odr dso_local i64 @"?get@?$Told@$0NF@@@SA_JXZ"() comdat {
L0:
  ret i64 213
}

$"?get@?$Told@$0NF@@@SA_JXZ" = comdat any

