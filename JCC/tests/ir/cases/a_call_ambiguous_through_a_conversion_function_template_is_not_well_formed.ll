target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?GetTypeHash@@YAIAEBUA@@@Z"(ptr %a0) {
L0:
  %v23 = alloca ptr, align 8
  store ptr %a0, ptr %v23, align 8
  ret i32 1
}

define dso_local i32 @"?GetTypeHash@@YAIAEBUB@@@Z"(ptr %a0) {
L0:
  %v25 = alloca ptr, align 8
  store ptr %a0, ptr %v25, align 8
  ret i32 2
}

define dso_local i32 @"?GetTypeHash@@YAIUD@@@Z"(i32 %a0) {
L0:
  %v27 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v27, align 4
  ret i32 3
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 (...) @"??$f@UV@@@@YAHZZ"(i32 0)
  %t1 = call i32 (...) @"??$f@UW@@@@YAHZZ"(i32 0)
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"??$f@UOne@@@@YAHH@Z"(i32 0)
  %t5 = mul nsw i32 %t4, 100
  %t6 = add nsw i32 %t3, %t5
  br i1 false, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t7 = phi i32 [ 1000, %L1 ], [ 2000, %L2 ]
  %t8 = add nsw i32 %t6, %t7
  br i1 true, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t9 = phi i32 [ 10000, %L4 ], [ 20000, %L5 ]
  %t10 = add nsw i32 %t8, %t9
  br i1 true, label %L7, label %L8
L7:
  br label %L9
L8:
  br label %L9
L9:
  %t11 = phi i32 [ 100000, %L7 ], [ 200000, %L8 ]
  %t12 = add nsw i32 %t10, %t11
  ret i32 %t12
}

define linkonce_odr dso_local i32 @"??$f@UV@@@@YAHZZ"(...) comdat {
L0:
  ret i32 2
}

$"??$f@UV@@@@YAHZZ" = comdat any

define linkonce_odr dso_local i32 @"??$f@UW@@@@YAHZZ"(...) comdat {
L0:
  ret i32 2
}

$"??$f@UW@@@@YAHZZ" = comdat any

define linkonce_odr dso_local i32 @"??$f@UOne@@@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v65 = alloca i32, align 4
  store i32 %a0, ptr %v65, align 4
  ret i32 1
}

$"??$f@UOne@@@@YAHH@Z" = comdat any

