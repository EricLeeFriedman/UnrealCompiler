target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v40 = alloca i32, align 4
  %v41 = alloca i32, align 4
  %v42 = alloca [8 x i8], align 4
  br i1 true, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t0 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  store i32 %t0, ptr %v40, align 4
  br i1 true, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t1 = phi i32 [ 10, %L4 ], [ 0, %L5 ]
  store i32 %t1, ptr %v41, align 4
  %t2 = call ptr @"??0?$Pair@HH@@QEAA@HH@Z"(ptr %v42, i32 3, i32 4)
  %t3 = load i32, ptr %v40, align 4
  %t4 = load i32, ptr %v41, align 4
  %t5 = add nsw i32 %t3, %t4
  %t6 = load i32, ptr %v42, align 4
  %t7 = add nsw i32 %t5, %t6
  %t8 = getelementptr inbounds i8, ptr %v42, i64 4
  %t9 = load i32, ptr %t8, align 4
  %t10 = add nsw i32 %t7, %t9
  ret i32 %t10
}

define linkonce_odr dso_local ptr @"??0?$Pair@HH@@QEAA@HH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v35 = alloca i32, align 4
  %v36 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v35, align 4
  store i32 %a1, ptr %v36, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v35, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  %t4 = load i32, ptr %v36, align 4
  store i32 %t4, ptr %t3, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0?$Pair@HH@@QEAA@HH@Z" = comdat any

