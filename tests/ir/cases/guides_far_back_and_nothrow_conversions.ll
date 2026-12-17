target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v815 = alloca ptr, align 8
  %v816 = alloca [8 x i8], align 8
  %v817 = alloca i32, align 4
  store ptr @.str.0, ptr %v815, align 8
  %t0 = load ptr, ptr %v815, align 8
  %t1 = load ptr, ptr %v815, align 8
  %t2 = sext i32 2 to i64
  %t3 = getelementptr inbounds i8, ptr %t1, i64 %t2
  %t4 = call ptr @"??$?0PEBD@?$List@H@lib@@QEAA@PEBD0@Z"(ptr %v816, ptr %t0, ptr %t3)
  br i1 true, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t5 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  store i32 %t5, ptr %v817, align 4
  %t6 = xor i1 false, true
  br i1 %t6, label %L4, label %L5
L4:
  %t7 = load i32, ptr %v817, align 4
  %t8 = add nsw i32 %t7, 2
  store i32 %t8, ptr %v817, align 4
  br label %L5
L5:
  br i1 true, label %L6, label %L7
L6:
  %t9 = load i32, ptr %v817, align 4
  %t10 = add nsw i32 %t9, 4
  store i32 %t10, ptr %v817, align 4
  br label %L7
L7:
  br i1 true, label %L8, label %L9
L8:
  %t11 = load i32, ptr %v817, align 4
  %t12 = add nsw i32 %t11, 8
  store i32 %t12, ptr %v817, align 4
  br label %L9
L9:
  %t13 = load i32, ptr %v817, align 4
  ret i32 %t13
}

define linkonce_odr dso_local ptr @"??$?0PEBD@?$List@H@lib@@QEAA@PEBD0@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v18 = alloca ptr, align 8
  %v19 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v18, align 8
  store ptr %a1, ptr %v19, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store ptr null, ptr %t1, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??$?0PEBD@?$List@H@lib@@QEAA@PEBD0@Z" = comdat any

@.str.0 = private unnamed_addr constant [3 x i8] c"ab\00", align 1

