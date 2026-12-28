target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?h@foo@@QEAAHXZ"(ptr %this) {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call i32 @"?call@?$F@$1?f@foo@@SAHH@Z@@SAHH@Z"(i32 1)
  %t1 = call i32 @"?call@?$F@$1?f@foo@@SAHH@Z@@SAHH@Z"(i32 2)
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v59 = alloca [1 x i8], align 1
  %t0 = call i32 @"?h@foo@@QEAAHXZ"(ptr %v59)
  %t1 = mul nsw i32 %t0, 1000
  %t2 = call i32 @"?run@?$A@H$1??$cmp1@H@@YAHHH@Z@@SAHHH@Z"(i32 3, i32 5)
  %t3 = mul nsw i32 %t2, 100
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i32 @"?run@?$A@D$1??$cmp1@D@@YAHDD@Z@@SAHDD@Z"(i8 98, i8 97)
  %t6 = add nsw i32 %t5, 1
  %t7 = mul nsw i32 %t6, 10
  %t8 = add nsw i32 %t4, %t7
  %t9 = call i32 @"?run@?$B@HH$1??$sum@HH@@YAHAEBH0@Z@@SAHHH@Z"(i32 1, i32 2)
  %t10 = add nsw i32 %t8, %t9
  ret i32 %t10
}

define linkonce_odr dso_local i32 @"?call@?$F@$1?f@foo@@SAHH@Z@@SAHH@Z"(i32 %a0) comdat {
L0:
  %v23 = alloca i32, align 4
  store i32 %a0, ptr %v23, align 4
  %t0 = load i32, ptr %v23, align 4
  %t1 = call i32 @"?f@foo@@SAHH@Z"(i32 %t0)
  ret i32 %t1
}

$"?call@?$F@$1?f@foo@@SAHH@Z@@SAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?run@?$A@H$1??$cmp1@H@@YAHHH@Z@@SAHHH@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v38 = alloca i32, align 4
  %v39 = alloca i32, align 4
  store i32 %a0, ptr %v38, align 4
  store i32 %a1, ptr %v39, align 4
  %t0 = load i32, ptr %v39, align 4
  %t1 = load i32, ptr %v38, align 4
  %t2 = call i32 @"??$cmp1@H@@YAHHH@Z"(i32 %t1, i32 %t0)
  ret i32 %t2
}

$"?run@?$A@H$1??$cmp1@H@@YAHHH@Z@@SAHHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?run@?$A@D$1??$cmp1@D@@YAHDD@Z@@SAHDD@Z"(i8 %a0, i8 %a1) comdat {
L0:
  %v38 = alloca i8, align 1
  %v39 = alloca i8, align 1
  store i8 %a0, ptr %v38, align 1
  store i8 %a1, ptr %v39, align 1
  %t0 = load i8, ptr %v39, align 1
  %t1 = load i8, ptr %v38, align 1
  %t2 = call i32 @"??$cmp1@D@@YAHDD@Z"(i8 %t1, i8 %t0)
  ret i32 %t2
}

$"?run@?$A@D$1??$cmp1@D@@YAHDD@Z@@SAHDD@Z" = comdat any

define linkonce_odr dso_local i32 @"?run@?$B@HH$1??$sum@HH@@YAHAEBH0@Z@@SAHHH@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v49 = alloca i32, align 4
  %v50 = alloca i32, align 4
  store i32 %a0, ptr %v49, align 4
  store i32 %a1, ptr %v50, align 4
  %t0 = call i32 @"??$sum@HH@@YAHAEBH0@Z"(ptr %v49, ptr %v50)
  ret i32 %t0
}

$"?run@?$B@HH$1??$sum@HH@@YAHAEBH0@Z@@SAHHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@foo@@SAHH@Z"(i32 %a0) comdat {
L0:
  %v15 = alloca i32, align 4
  store i32 %a0, ptr %v15, align 4
  %t0 = load i32, ptr %v15, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

$"?f@foo@@SAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$cmp1@H@@YAHHH@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v27 = alloca i32, align 4
  %v28 = alloca i32, align 4
  store i32 %a0, ptr %v27, align 4
  store i32 %a1, ptr %v28, align 4
  %t0 = load i32, ptr %v27, align 4
  %t1 = load i32, ptr %v28, align 4
  %t2 = icmp slt i32 %t0, %t1
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = sub nsw i32 0, 1
  br label %L3
L2:
  %t4 = load i32, ptr %v27, align 4
  %t5 = load i32, ptr %v28, align 4
  %t6 = icmp sgt i32 %t4, %t5
  br i1 %t6, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t7 = phi i32 [ 1, %L4 ], [ 0, %L5 ]
  br label %L3
L3:
  %t8 = phi i32 [ %t3, %L1 ], [ %t7, %L6 ]
  ret i32 %t8
}

$"??$cmp1@H@@YAHHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$cmp1@D@@YAHDD@Z"(i8 %a0, i8 %a1) comdat {
L0:
  %v27 = alloca i8, align 1
  %v28 = alloca i8, align 1
  store i8 %a0, ptr %v27, align 1
  store i8 %a1, ptr %v28, align 1
  %t0 = load i8, ptr %v27, align 1
  %t1 = load i8, ptr %v28, align 1
  %t2 = sext i8 %t0 to i32
  %t3 = sext i8 %t1 to i32
  %t4 = icmp slt i32 %t2, %t3
  br i1 %t4, label %L1, label %L2
L1:
  %t5 = sub nsw i32 0, 1
  br label %L3
L2:
  %t6 = load i8, ptr %v27, align 1
  %t7 = load i8, ptr %v28, align 1
  %t8 = sext i8 %t6 to i32
  %t9 = sext i8 %t7 to i32
  %t10 = icmp sgt i32 %t8, %t9
  br i1 %t10, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t11 = phi i32 [ 1, %L4 ], [ 0, %L5 ]
  br label %L3
L3:
  %t12 = phi i32 [ %t5, %L1 ], [ %t11, %L6 ]
  ret i32 %t12
}

$"??$cmp1@D@@YAHDD@Z" = comdat any

define linkonce_odr dso_local i32 @"??$sum@HH@@YAHAEBH0@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v54 = alloca ptr, align 8
  %v55 = alloca ptr, align 8
  store ptr %a0, ptr %v54, align 8
  store ptr %a1, ptr %v55, align 8
  %t0 = load ptr, ptr %v54, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v55, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

$"??$sum@HH@@YAHAEBH0@Z" = comdat any

