target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v81 = alloca i32, align 4
  %t0 = call i32 @"??$size_of@U?$sequence@_K$0A@$00@@@@YAHXZ"()
  store i32 %t0, ptr %v81, align 4
  %t1 = mul nsw i32 10, 1
  %t2 = load i32, ptr %v81, align 4
  %t3 = add nsw i32 %t2, %t1
  store i32 %t3, ptr %v81, align 4
  %t4 = mul nsw i32 100, 2
  %t5 = load i32, ptr %v81, align 4
  %t6 = add nsw i32 %t5, %t4
  store i32 %t6, ptr %v81, align 4
  %t7 = mul nsw i32 1000, 3
  %t8 = load i32, ptr %v81, align 4
  %t9 = add nsw i32 %t8, %t7
  store i32 %t9, ptr %v81, align 4
  %t10 = load i32, ptr %v81, align 4
  ret i32 %t10
}

define linkonce_odr dso_local i32 @"??$size_of@U?$sequence@_K$0A@$00@@@@YAHXZ"() comdat {
L0:
  ret i32 2
}

$"??$size_of@U?$sequence@_K$0A@$00@@@@YAHXZ" = comdat any

