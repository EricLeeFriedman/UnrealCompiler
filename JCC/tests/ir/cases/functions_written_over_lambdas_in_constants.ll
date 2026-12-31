target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = sext i32 3 to i64
  %t1 = mul i64 336, %t0
  %t2 = add i64 265, %t1
  %t3 = add i64 %t2, 2
  %t4 = sext i32 10 to i64
  %t5 = mul i64 9, %t4
  %t6 = add i64 %t3, %t5
  %t7 = call i32 @"??$seen@$MP6AHH@Z0A@@@YAHXZ"()
  %t8 = sext i32 %t7 to i64
  %t9 = add i64 %t6, %t8
  %t10 = trunc i64 %t9 to i32
  ret i32 %t10
}

define linkonce_odr dso_local i32 @"??$seen@$MP6AHH@Z0A@@@YAHXZ"() comdat {
L0:
  %t0 = call i32 @"?see@@YAHP6AHH@Z@Z"(ptr null)
  ret i32 %t0
}

$"??$seen@$MP6AHH@Z0A@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?see@@YAHP6AHH@Z@Z"(ptr %a0) comdat {
L0:
  %v51 = alloca ptr, align 8
  store ptr %a0, ptr %v51, align 8
  %t0 = load ptr, ptr %v51, align 8
  %t1 = icmp ne ptr %t0, null
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load ptr, ptr %v51, align 8
  %t3 = call i32 %t2(i32 6)
  br label %L3
L2:
  br label %L3
L3:
  %t4 = phi i32 [ %t3, %L1 ], [ 1, %L2 ]
  ret i32 %t4
}

$"?see@@YAHP6AHH@Z@Z" = comdat any

