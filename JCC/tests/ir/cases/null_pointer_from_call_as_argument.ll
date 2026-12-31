target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?hh@@3UH@@B" = internal constant [16 x i8] c"\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00", align 8

define dso_local i32 @"?h@@YAHXZ"() {
L0:
  ret i32 5
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call ptr @"??$a@H$MPEAH0A@@@YAPEAHH@Z"(i32 1)
  %t1 = icmp eq ptr %t0, null
  %t2 = call i32 @"??$b@H$MP6AHXZ0A@@@YAHH@Z"(i32 1)
  %t3 = mul nsw i32 %t2, 10
  %t4 = zext i1 %t1 to i32
  %t5 = add nsw i32 %t4, %t3
  %t6 = call i32 @"??$k@$MPEAH0A@@@YAHXZ"()
  %t7 = mul nsw i32 %t6, 100
  %t8 = add nsw i32 %t5, %t7
  %t9 = call i32 @"??$k@$MP6AHXZ1?h@@YAHXZ@@YAHXZ"()
  %t10 = mul nsw i32 %t9, 1000
  %t11 = add nsw i32 %t8, %t10
  %t12 = call i32 @"??$k@$MPEQS@@H0?0@@YAHXZ"()
  %t13 = mul nsw i32 %t12, 10000
  %t14 = add nsw i32 %t11, %t13
  %t15 = mul nsw i32 8, 100000
  %t16 = add nsw i32 %t14, %t15
  ret i32 %t16
}

define linkonce_odr dso_local ptr @"??$a@H$MPEAH0A@@@YAPEAHH@Z"(i32 %a0) comdat {
L0:
  %v42 = alloca i32, align 4
  store i32 %a0, ptr %v42, align 4
  ret ptr null
}

$"??$a@H$MPEAH0A@@@YAPEAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$b@H$MP6AHXZ0A@@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v47 = alloca i32, align 4
  store i32 %a0, ptr %v47, align 4
  ret i32 1
}

$"??$b@H$MP6AHXZ0A@@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$k@$MPEAH0A@@@YAHXZ"() comdat {
L0:
  %t0 = icmp eq ptr null, null
  br i1 %t0, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t1 = phi i32 [ 2, %L1 ], [ 3, %L2 ]
  ret i32 %t1
}

$"??$k@$MPEAH0A@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k@$MP6AHXZ1?h@@YAHXZ@@YAHXZ"() comdat {
L0:
  %t0 = icmp eq ptr @"?h@@YAHXZ", null
  br i1 %t0, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t1 = phi i32 [ 2, %L1 ], [ 3, %L2 ]
  ret i32 %t1
}

$"??$k@$MP6AHXZ1?h@@YAHXZ@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k@$MPEQS@@H0?0@@YAHXZ"() comdat {
L0:
  %t0 = icmp eq i32 -1, -1
  br i1 %t0, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t1 = phi i32 [ 2, %L1 ], [ 3, %L2 ]
  ret i32 %t1
}

$"??$k@$MPEQS@@H0?0@@YAHXZ" = comdat any

