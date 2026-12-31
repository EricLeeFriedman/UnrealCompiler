target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v23 = alloca i8, align 1
  %v24 = alloca i16, align 2
  %t0 = call i32 @"??$given@$0?IA@@@YAHXZ"()
  %t1 = call i32 @"??$given@$00@@YAHXZ"()
  %t2 = mul nsw i32 %t1, 1000
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"??$given@$00@@YAHXZ"()
  %t5 = mul nsw i32 %t4, 10000
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

define linkonce_odr dso_local i32 @"??$given@$0?IA@@@YAHXZ"() comdat {
L0:
  ret i32 4294967168
}

$"??$given@$0?IA@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$given@$00@@YAHXZ"() comdat {
L0:
  ret i32 1
}

$"??$given@$00@@YAHXZ" = comdat any

