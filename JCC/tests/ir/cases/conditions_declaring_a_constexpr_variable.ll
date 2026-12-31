target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?g@@3HA" = internal global i32 0, align 4

define dso_local i32 @"?f@@YAHH@Z"(i32 %a0) {
L0:
  %v12 = alloca i32, align 4
  %v15 = alloca i32, align 4
  %v16 = alloca i8, align 1
  %v17 = alloca ptr, align 8
  %v18 = alloca i8, align 1
  store i32 %a0, ptr %v12, align 4
  %t0 = load i32, ptr %v12, align 4
  %t1 = icmp ne i32 %t0, 0
  br i1 %t1, label %L1, label %L2
L1:
  store i32 1, ptr %v15, align 4
  br i1 true, label %L3, label %L4
L3:
  store ptr @"static.14.0", ptr %v17, align 8
  br label %L5
L5:
  %t2 = load ptr, ptr %v17, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = icmp sgt i32 %t3, 100
  br i1 %t4, label %L6, label %L8
L6:
  br label %L7
L7:
  store ptr null, ptr %v17, align 8
  br label %L5
L8:
  %t5 = load i32, ptr %v12, align 4
  %t6 = icmp eq i32 %t5, 7
  br i1 %t6, label %L9, label %L10
L9:
  ret i32 70
L10:
  br label %L4
L4:
  %t7 = load i32, ptr %v12, align 4
  %t8 = icmp sgt i32 %t7, 2
  br i1 %t8, label %L11, label %L12
L11:
  %t9 = load i32, ptr @"?g@@3HA", align 4
  %t10 = icmp eq i32 %t9, 0
  br label %L12
L12:
  %t11 = phi i1 [ false, %L4 ], [ %t10, %L11 ]
  %t12 = zext i1 %t11 to i8
  store i8 %t12, ptr %v18, align 1
  %t13 = load i8, ptr %v18, align 1
  %t14 = trunc i8 %t13 to i1
  br i1 %t14, label %L13, label %L14
L13:
  %t15 = load i32, ptr %v15, align 4
  %t16 = add nsw i32 30, %t15
  ret i32 %t16
L14:
  %t17 = load i32, ptr @"static.14.0", align 4
  ret i32 %t17
L2:
  ret i32 0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?f@@YAHH@Z"(i32 7)
  %t1 = mul nsw i32 %t0, 10000
  %t2 = call i32 @"?f@@YAHH@Z"(i32 3)
  %t3 = mul nsw i32 %t2, 100
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i32 @"?f@@YAHH@Z"(i32 1)
  %t6 = add nsw i32 %t4, %t5
  ret i32 %t6
}

@"static.14.0" = internal constant i32 5, align 4

