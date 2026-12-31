target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v32 = alloca [1 x i8], align 1
  %v33 = alloca i32, align 4
  store i32 0, ptr %v33, align 4
  %t0 = call i32 (ptr, ...) @"??$foo@H@@YAHAEBU?$A@H@@ZZ"(ptr %v32, ptr @.str.0)
  %t1 = mul nsw i32 %t0, 1000
  %t2 = call i32 (ptr, ...) @"??$foo@H@@YAHAEBHZZ"(ptr %v33, i32 1, i32 2)
  %t3 = mul nsw i32 %t2, 100
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i32 (ptr, ...) @"??$g@H@@YAHPEAHZZ"(ptr %v33, ptr @.str.0)
  %t6 = mul nsw i32 %t5, 10
  %t7 = add nsw i32 %t4, %t6
  %t8 = load i32, ptr %v33, align 4
  %t9 = call i32 (i32, ...) @"??$g@H@@YAHHZZ"(i32 %t8)
  %t10 = add nsw i32 %t7, %t9
  %t11 = call i32 (ptr, ...) @"??$foo@H@@YAHAEBU?$A@H@@ZZ"(ptr %v32)
  %t12 = mul nsw i32 %t11, 10000
  %t13 = add nsw i32 %t10, %t12
  ret i32 %t13
}

define linkonce_odr dso_local i32 @"??$foo@H@@YAHAEBU?$A@H@@ZZ"(ptr %a0, ...) comdat {
L0:
  %v20 = alloca ptr, align 8
  store ptr %a0, ptr %v20, align 8
  ret i32 2
}

$"??$foo@H@@YAHAEBU?$A@H@@ZZ" = comdat any

define linkonce_odr dso_local i32 @"??$foo@H@@YAHAEBHZZ"(ptr %a0, ...) comdat {
L0:
  %v16 = alloca ptr, align 8
  store ptr %a0, ptr %v16, align 8
  ret i32 1
}

$"??$foo@H@@YAHAEBHZZ" = comdat any

define linkonce_odr dso_local i32 @"??$g@H@@YAHPEAHZZ"(ptr %a0, ...) comdat {
L0:
  %v28 = alloca ptr, align 8
  store ptr %a0, ptr %v28, align 8
  ret i32 4
}

$"??$g@H@@YAHPEAHZZ" = comdat any

define linkonce_odr dso_local i32 @"??$g@H@@YAHHZZ"(i32 %a0, ...) comdat {
L0:
  %v24 = alloca i32, align 4
  store i32 %a0, ptr %v24, align 4
  ret i32 3
}

$"??$g@H@@YAHHZZ" = comdat any

@.str.0 = private unnamed_addr constant [2 x i8] c"y\00", align 1

