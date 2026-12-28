target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v22 = alloca [8 x i8], align 8
  %t0 = call ptr @"??0B@@QEAA@PEBD@Z"(ptr %v22, ptr @.str.0)
  %t1 = load ptr, ptr %v22, align 8
  %t2 = sext i32 1 to i64
  %t3 = getelementptr inbounds i8, ptr %t1, i64 %t2
  %t4 = load i8, ptr %t3, align 1
  %t5 = sext i8 %t4 to i32
  %t6 = sext i8 55 to i32
  %t7 = icmp eq i32 %t5, %t6
  br i1 %t7, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t8 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  %t9 = sext i32 2 to i64
  %t10 = getelementptr inbounds i8, ptr @.str.1, i64 %t9
  %t11 = load i8, ptr %t10, align 1
  %t12 = sext i8 %t11 to i32
  %t13 = sext i8 122 to i32
  %t14 = icmp eq i32 %t12, %t13
  br i1 %t14, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t15 = phi i32 [ 2, %L4 ], [ 0, %L5 ]
  %t16 = add nsw i32 %t8, %t15
  %t17 = sext i32 0 to i64
  %t18 = getelementptr inbounds i8, ptr @.str.2, i64 %t17
  %t19 = load i8, ptr %t18, align 1
  %t20 = sext i8 %t19 to i32
  %t21 = sext i8 113 to i32
  %t22 = icmp eq i32 %t20, %t21
  br i1 %t22, label %L7, label %L8
L7:
  br label %L9
L8:
  br label %L9
L9:
  %t23 = phi i32 [ 4, %L7 ], [ 0, %L8 ]
  %t24 = add nsw i32 %t16, %t23
  ret i32 %t24
}

define linkonce_odr dso_local ptr @"??0B@@QEAA@PEBD@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v19 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v19, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v19, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0B@@QEAA@PEBD@Z" = comdat any

@.str.0 = private unnamed_addr constant [39 x i8] c"{7651A703-06E5-11D1-8EBD-00A0C90F26EA}\00", align 1

@.str.1 = private unnamed_addr constant [4 x i8] c"xyz\00", align 1

@.str.2 = private unnamed_addr constant [2 x i8] c"q\00", align 1

