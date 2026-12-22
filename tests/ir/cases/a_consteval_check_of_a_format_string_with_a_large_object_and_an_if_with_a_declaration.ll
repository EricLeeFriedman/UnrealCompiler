target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?consteval_if@@YAHH@Z"(i32 %a0) {
L0:
  %v60 = alloca i32, align 4
  %v62 = alloca i32, align 4
  %v63 = alloca i32, align 4
  store i32 %a0, ptr %v60, align 4
  store i32 0, ptr %v62, align 4
  %t0 = load i32, ptr %v60, align 4
  %t1 = sub nsw i32 %t0, 1
  store i32 %t1, ptr %v63, align 4
  %t2 = load i32, ptr %v63, align 4
  %t3 = icmp ne i32 %t2, 0
  br i1 %t3, label %L1, label %L2
L1:
  %t4 = load i32, ptr %v63, align 4
  %t5 = mul nsw i32 %t4, 2
  store i32 %t5, ptr %v62, align 4
  br label %L2
L2:
  %t6 = load i32, ptr %v62, align 4
  ret i32 %t6
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$Assert@$0A@@@YAHXZ"()
  %t1 = call i32 @"??$Assert@$01@@YAHXZ"()
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"??$Assert@$02@@YAHXZ"()
  %t5 = mul nsw i32 %t4, 100
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"??$pick@$06@@YAHXZ"()
  %t8 = mul nsw i32 %t7, 1000
  %t9 = add nsw i32 %t6, %t8
  %t10 = call i32 @"??$pick@$00@@YAHXZ"()
  %t11 = mul nsw i32 %t10, 100000
  %t12 = add nsw i32 %t9, %t11
  %t13 = call i32 @"?consteval_if@@YAHH@Z"(i32 4)
  %t14 = add nsw i32 %t12, %t13
  ret i32 %t14
}

define linkonce_odr dso_local i32 @"??$Assert@$0A@@@YAHXZ"() comdat {
L0:
  %t0 = zext i16 0 to i32
  ret i32 %t0
}

$"??$Assert@$0A@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$Assert@$01@@YAHXZ"() comdat {
L0:
  %t0 = zext i16 2 to i32
  ret i32 %t0
}

$"??$Assert@$01@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$Assert@$02@@YAHXZ"() comdat {
L0:
  %t0 = zext i16 3 to i32
  ret i32 %t0
}

$"??$Assert@$02@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$pick@$06@@YAHXZ"() comdat {
L0:
  %v59 = alloca i32, align 4
  %t0 = sdiv i32 7, 2
  store i32 %t0, ptr %v59, align 4
  %t1 = load i32, ptr %v59, align 4
  %t2 = mul nsw i32 %t1, 3
  ret i32 %t2
}

$"??$pick@$06@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$pick@$00@@YAHXZ"() comdat {
L0:
  %v59 = alloca i32, align 4
  %t0 = sdiv i32 1, 2
  store i32 %t0, ptr %v59, align 4
  %t1 = sub nsw i32 0, 1
  ret i32 %t1
}

$"??$pick@$00@@YAHXZ" = comdat any

