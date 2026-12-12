target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

$"PKEY_A" = comdat any

@"PKEY_A" = weak_odr dso_local constant [20 x i8] c"\01\00\00\00\02\00\03\00\04\05\06\07\08\09\0A\0B\0C\00\00\00", comdat, align 4

@"Local" = internal constant [20 x i8] c"\09\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00", align 4

@"PKEY_B" = dso_local constant [20 x i8] c"\02\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\05\00\00\00", align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"PKEY_A", i64 16
  %t1 = load i32, ptr %t0, align 4
  %t2 = getelementptr inbounds i8, ptr @"PKEY_B", i64 16
  %t3 = load i32, ptr %t2, align 4
  %t4 = add i32 %t1, %t3
  %t5 = load i32, ptr @"Local", align 4
  %t6 = add i32 %t4, %t5
  ret i32 %t6
}

