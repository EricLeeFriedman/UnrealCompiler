target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?z1@@3HA" = dso_local global i32 6, align 4

@"?z2@@3HA" = dso_local global i32 15, align 4

@"?z3@@3HA" = dso_local global i32 18, align 4

@"?z4@@3U?$Pair@HP6AHH@Z@@A" = dso_local global <{ [8 x i8], ptr }> <{ [8 x i8] c"\07\00\00\00\00\00\00\00", ptr @"?f1@@YAHH@Z" }>, align 8

define dso_local i32 @"?f1@@YAHH@Z"(i32 %a0) {
L0:
  %v52 = alloca i32, align 4
  store i32 %a0, ptr %v52, align 4
  %t0 = load i32, ptr %v52, align 4
  %t1 = add nsw i32 %t0, 100
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?z1@@3HA", align 4
  %t1 = load i32, ptr @"?z2@@3HA", align 4
  %t2 = add nsw i32 %t0, %t1
  %t3 = load i32, ptr @"?z3@@3HA", align 4
  %t4 = add nsw i32 %t2, %t3
  %t5 = load i32, ptr @"?z4@@3U?$Pair@HP6AHH@Z@@A", align 4
  %t6 = add nsw i32 %t4, %t5
  %t7 = getelementptr inbounds i8, ptr @"?z4@@3U?$Pair@HP6AHH@Z@@A", i64 8
  %t8 = load ptr, ptr %t7, align 8
  %t9 = call i32 %t8(i32 1)
  %t10 = add nsw i32 %t6, %t9
  ret i32 %t10
}

