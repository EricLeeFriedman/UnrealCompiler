target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"??D@YA?AW4E@@W40@@Z"(i32 %a0) {
L0:
  %v16 = alloca i32, align 4
  store i32 %a0, ptr %v16, align 4
  %t0 = load i32, ptr %v16, align 4
  ret i32 %t0
}

define dso_local i32 @"?begin@@YA?AW4E@@W41@@Z"(i32 %a0) {
L0:
  %v18 = alloca i32, align 4
  store i32 %a0, ptr %v18, align 4
  %t0 = load i32, ptr %v18, align 4
  ret i32 %t0
}

define dso_local i32 @"?end@@YA?AW4E@@W41@@Z"(i32 %a0) {
L0:
  %v20 = alloca i32, align 4
  store i32 %a0, ptr %v20, align 4
  ret i32 3
}

define dso_local i32 @"??E@YA?AW4E@@AEAW40@@Z"(ptr %a0) {
L0:
  %v22 = alloca ptr, align 8
  store ptr %a0, ptr %v22, align 8
  %t0 = load ptr, ptr %v22, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  %t3 = load ptr, ptr %v22, align 8
  store i32 %t2, ptr %t3, align 4
  %t4 = load i32, ptr %t3, align 4
  ret i32 %t4
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %v25 = alloca i32, align 4
  %v26 = alloca i32, align 4
  store i32 0, ptr %v25, align 4
  store i32 0, ptr %m0, align 4
  %t0 = load i32, ptr %m0, align 4
  %t1 = call i32 @"?begin@@YA?AW4E@@W41@@Z"(i32 %t0)
  store i32 %t1, ptr %m1, align 4
  %t2 = load i32, ptr %m0, align 4
  %t3 = call i32 @"?end@@YA?AW4E@@W41@@Z"(i32 %t2)
  store i32 %t3, ptr %m2, align 4
  br label %L1
L1:
  %t4 = load i32, ptr %m1, align 4
  %t5 = load i32, ptr %m2, align 4
  %t6 = icmp ne i32 %t4, %t5
  br i1 %t6, label %L2, label %L4
L2:
  %t7 = load i32, ptr %m1, align 4
  %t8 = call i32 @"??D@YA?AW4E@@W40@@Z"(i32 %t7)
  store i32 %t8, ptr %v26, align 4
  %t9 = load i32, ptr %v26, align 4
  %t10 = load i32, ptr %v25, align 4
  %t11 = add nsw i32 %t10, %t9
  store i32 %t11, ptr %v25, align 4
  br label %L3
L3:
  %t12 = call i32 @"??E@YA?AW4E@@AEAW40@@Z"(ptr %m1)
  br label %L1
L4:
  %t13 = load i32, ptr %v25, align 4
  ret i32 %t13
}

