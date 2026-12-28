target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?outstanding_work@@3U?$ow@$0A@@@B" = internal constant [4 x i8] c"\FF\FF\FF\FF", align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$d1@U?$Ex@$03@@@@YAHXZ"()
  %t1 = call i32 @"??$d1@U?$Ex@$0A@@@@@YAHXZ"()
  %t2 = mul nsw i32 10, %t1
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"??$d2@H@@YAHXZ"()
  %t5 = mul nsw i32 100, %t4
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

define linkonce_odr dso_local i32 @"??$d1@U?$Ex@$03@@@@YAHXZ"() comdat {
L0:
  %t0 = call i32 @"??$b@$00@@YAHXZ"()
  ret i32 %t0
}

$"??$d1@U?$Ex@$03@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$d1@U?$Ex@$0A@@@@@YAHXZ"() comdat {
L0:
  %t0 = call i32 @"??$b@$0A@@@YAHXZ"()
  ret i32 %t0
}

$"??$d1@U?$Ex@$0A@@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$d2@H@@YAHXZ"() comdat {
L0:
  %t0 = call i32 @"??$b@$0A@@@YAHXZ"()
  ret i32 %t0
}

$"??$d2@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$b@$00@@YAHXZ"() comdat {
L0:
  ret i32 1
}

$"??$b@$00@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$b@$0A@@@YAHXZ"() comdat {
L0:
  ret i32 2
}

$"??$b@$0A@@@YAHXZ" = comdat any

