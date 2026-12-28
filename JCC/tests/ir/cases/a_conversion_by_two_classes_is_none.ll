target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v75 = alloca [4 x i8], align 4
  %v76 = alloca [4 x i8], align 4
  %t0 = call ptr @"??$?0W4er@@@?$EO@UC1@@@@QEAA@W4er@@PEAX@Z"(ptr %v75, i32 3, ptr null)
  %t1 = call ptr @"??$?0UC1@@@?$EO@UC1@@@@QEAA@$$QEAUC1@@PEAX@Z"(ptr %v76, ptr %m0, ptr null)
  br i1 false, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t2 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  br i1 false, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t3 = phi i32 [ 2, %L4 ], [ 0, %L5 ]
  %t4 = add nsw i32 %t2, %t3
  br i1 false, label %L7, label %L8
L7:
  br label %L9
L8:
  br label %L9
L9:
  %t5 = phi i32 [ 4, %L7 ], [ 0, %L8 ]
  %t6 = add nsw i32 %t4, %t5
  br i1 true, label %L10, label %L11
L10:
  br label %L12
L11:
  br label %L12
L12:
  %t7 = phi i32 [ 8, %L10 ], [ 0, %L11 ]
  %t8 = add nsw i32 %t6, %t7
  %t9 = load i32, ptr %v75, align 4
  %t10 = mul nsw i32 %t9, 16
  %t11 = add nsw i32 %t8, %t10
  %t12 = load i32, ptr %v76, align 4
  %t13 = mul nsw i32 %t12, 256
  %t14 = add nsw i32 %t11, %t13
  ret i32 %t14
}

define linkonce_odr dso_local ptr @"??$?0W4er@@@?$EO@UC1@@@@QEAA@W4er@@PEAX@Z"(ptr %this, i32 %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v63 = alloca i32, align 4
  %v64 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v63, align 4
  store ptr %a1, ptr %v64, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??$?0W4er@@@?$EO@UC1@@@@QEAA@W4er@@PEAX@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0UC1@@@?$EO@UC1@@@@QEAA@$$QEAUC1@@PEAX@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v70 = alloca ptr, align 8
  %v71 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v70, align 8
  store ptr %a1, ptr %v71, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 3, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??$?0UC1@@@?$EO@UC1@@@@QEAA@$$QEAUC1@@PEAX@Z" = comdat any

