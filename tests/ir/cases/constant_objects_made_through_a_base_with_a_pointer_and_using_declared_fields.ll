target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?text@@3QBDB" = internal constant [6 x i8] c"Hello\00", align 1

@"?dynamic_view@@3V?$View@$$CBD$0A@@@B" = internal constant <{ ptr, [8 x i8] }> <{ ptr @.str.1, [8 x i8] c"\06\00\00\00\00\00\00\00" }>, align 8

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v66 = alloca i32, align 4
  store i32 6, ptr %v66, align 4
  %t0 = mul nsw i32 6, 10
  %t1 = load i32, ptr %v66, align 4
  %t2 = add nsw i32 %t1, %t0
  store i32 %t2, ptr %v66, align 4
  %t3 = mul nsw i32 5, 100
  %t4 = load i32, ptr %v66, align 4
  %t5 = add nsw i32 %t4, %t3
  store i32 %t5, ptr %v66, align 4
  %t6 = load i32, ptr %v66, align 4
  %t7 = add nsw i32 %t6, 97
  store i32 %t7, ptr %v66, align 4
  %t8 = load i32, ptr %v66, align 4
  %t9 = srem i32 %t8, 251
  ret i32 %t9
}

@.str.0 = private unnamed_addr constant [6 x i8] c"Hello\00", align 1

@.str.1 = private unnamed_addr constant [6 x i8] c"Hello\00", align 1

