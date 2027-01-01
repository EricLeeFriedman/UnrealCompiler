target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$go@_J@@YAHXZ"()
  %t1 = mul nsw i32 %t0, 100
  %t2 = call i32 @"??$go@H@@YAHXZ"()
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define linkonce_odr dso_local i32 @"??$go@_J@@YAHXZ"() comdat {
L0:
  %t0 = call i32 @"??$ref@$1?kP@?$P@$07@@2UAP@@B@PF@@SAHXZ"()
  ret i32 %t0
}

$"??$go@_J@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$go@H@@YAHXZ"() comdat {
L0:
  %t0 = call i32 @"??$ref@$1?kP@?$P@$03@@2UAP@@B@PF@@SAHXZ"()
  ret i32 %t0
}

$"??$go@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$ref@$1?kP@?$P@$07@@2UAP@@B@PF@@SAHXZ"() comdat {
L0:
  %t0 = load i32, ptr @"?kP@?$P@$07@@2UAP@@B", align 4
  ret i32 %t0
}

$"??$ref@$1?kP@?$P@$07@@2UAP@@B@PF@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$ref@$1?kP@?$P@$03@@2UAP@@B@PF@@SAHXZ"() comdat {
L0:
  %t0 = load i32, ptr @"?kP@?$P@$03@@2UAP@@B", align 4
  ret i32 %t0
}

$"??$ref@$1?kP@?$P@$03@@2UAP@@B@PF@@SAHXZ" = comdat any

$"?kP@?$P@$07@@2UAP@@B" = comdat any

@"?kP@?$P@$07@@2UAP@@B" = linkonce_odr dso_local constant [4 x i8] c"\08\00\00\00", comdat, align 4

$"?kP@?$P@$03@@2UAP@@B" = comdat any

@"?kP@?$P@$03@@2UAP@@B" = linkonce_odr dso_local constant [4 x i8] c"\04\00\00\00", comdat, align 4

