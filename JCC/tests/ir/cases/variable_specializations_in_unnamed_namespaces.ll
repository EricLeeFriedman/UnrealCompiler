target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"??$a@H@?A0x74C3D617@@3HA" = internal global [4 x i8] c"\02\00\00\00", align 4

@"??$c@H@?A0x74C3D617@@3HB" = internal constant [4 x i8] c"\04\00\00\00", align 4

@"??$d@H@@3HB" = dso_local constant [4 x i8] c"\06\00\00\00", align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"??$a@H@?A0x74C3D617@@3HA", align 4
  %t1 = mul nsw i32 %t0, 100
  %t2 = mul nsw i32 4, 10
  %t3 = add nsw i32 %t1, %t2
  %t4 = add nsw i32 %t3, 6
  ret i32 %t4
}

