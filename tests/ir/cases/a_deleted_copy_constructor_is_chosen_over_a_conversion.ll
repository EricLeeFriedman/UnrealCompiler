target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local void @"?by_value@@YAXUNoCopy@@@Z"(ptr %a0) {
L0:
  %v50 = alloca ptr, align 8
  store ptr %a0, ptr %v50, align 8
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v53 = alloca i32, align 4
  store i32 0, ptr %v53, align 4
  br i1 false, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t0 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  %t1 = load i32, ptr %v53, align 4
  %t2 = add nsw i32 %t1, %t0
  store i32 %t2, ptr %v53, align 4
  br i1 true, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t3 = phi i32 [ 2, %L4 ], [ 0, %L5 ]
  %t4 = load i32, ptr %v53, align 4
  %t5 = add nsw i32 %t4, %t3
  store i32 %t5, ptr %v53, align 4
  br i1 false, label %L7, label %L8
L7:
  br label %L9
L8:
  br label %L9
L9:
  %t6 = phi i32 [ 4, %L7 ], [ 0, %L8 ]
  %t7 = load i32, ptr %v53, align 4
  %t8 = add nsw i32 %t7, %t6
  store i32 %t8, ptr %v53, align 4
  br i1 true, label %L10, label %L11
L10:
  br label %L12
L11:
  br label %L12
L12:
  %t9 = phi i32 [ 8, %L10 ], [ 0, %L11 ]
  %t10 = load i32, ptr %v53, align 4
  %t11 = add nsw i32 %t10, %t9
  store i32 %t11, ptr %v53, align 4
  %t12 = load i32, ptr %v53, align 4
  ret i32 %t12
}

