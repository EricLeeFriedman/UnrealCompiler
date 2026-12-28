target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?left@@3HA" = dso_local global i32 0, align 4

define dso_local i32 @"?twice@@YAHH@Z"(i32 %a0) {
L0:
  %v11 = alloca i32, align 4
  store i32 %a0, ptr %v11, align 4
  %t0 = load i32, ptr %v11, align 4
  %t1 = mul nsw i32 %t0, 2
  ret i32 %t1
}

define dso_local i32 @"?thrice@@YAHH@Z"(i32 %a0) {
L0:
  %v13 = alloca i32, align 4
  store i32 %a0, ptr %v13, align 4
  %t0 = load i32, ptr %v13, align 4
  %t1 = mul nsw i32 %t0, 3
  ret i32 %t1
}

define dso_local void @"?after_leave@@YAXH@Z"(i32 %a0) {
L0:
  %v18 = alloca i32, align 4
  store i32 %a0, ptr %v18, align 4
  %t0 = load i32, ptr %v18, align 4
  %t1 = icmp eq i32 %t0, 1
  br i1 %t1, label %L1, label %L2
L1:
  call void @"?leave@@YAXXZ"()
  store i32 1, ptr @"?left@@3HA", align 4
  br label %L2
L2:
  %t2 = load i32, ptr %v18, align 4
  %t3 = icmp eq i32 %t2, 2
  br i1 %t3, label %L3, label %L4
L3:
  call void @"?leave_too@@YAXXZ"()
  store i32 2, ptr @"?left@@3HA", align 4
  br label %L4
L4:
  ret void
}

define dso_local i32 @"?kept@@YAHH@Z"(i32 %a0) noinline {
L0:
  %v27 = alloca i32, align 4
  store i32 %a0, ptr %v27, align 4
  %t0 = load i32, ptr %v27, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v30 = alloca i32, align 16
  %v31 = alloca i32, align 16
  store i32 3, ptr %v30, align 4
  store i32 4, ptr %v31, align 4
  %t0 = ptrtoint ptr %v30 to i64
  %t1 = ptrtoint ptr %v31 to i64
  %t2 = or i64 %t0, %t1
  %t3 = sext i32 16 to i64
  %t4 = urem i64 %t2, %t3
  %t5 = sext i32 0 to i64
  %t6 = icmp ne i64 %t4, %t5
  br i1 %t6, label %L1, label %L2
L1:
  ret i32 1
L2:
  %t7 = sext i32 5 to i64
  %t8 = icmp ne i64 5, %t7
  br i1 %t8, label %L4, label %L3
L3:
  %t9 = sext i32 16 to i64
  %t10 = icmp ne i64 16, %t9
  br label %L4
L4:
  %t11 = phi i1 [ true, %L2 ], [ %t10, %L3 ]
  br i1 %t11, label %L5, label %L6
L5:
  ret i32 2
L6:
  %t12 = call i32 @"?twice@@YAHH@Z"(i32 2)
  %t13 = icmp ne i32 %t12, 4
  br i1 %t13, label %L8, label %L7
L7:
  %t14 = call i32 @"?thrice@@YAHH@Z"(i32 2)
  %t15 = icmp ne i32 %t14, 6
  br label %L8
L8:
  %t16 = phi i1 [ true, %L6 ], [ %t15, %L7 ]
  br i1 %t16, label %L10, label %L9
L9:
  %t17 = call i32 @"?kept@@YAHH@Z"(i32 1)
  %t18 = icmp ne i32 %t17, 2
  br label %L10
L10:
  %t19 = phi i1 [ true, %L8 ], [ %t18, %L9 ]
  br i1 %t19, label %L11, label %L12
L11:
  ret i32 3
L12:
  call void @"?after_leave@@YAXH@Z"(i32 0)
  %t20 = load i32, ptr %v30, align 4
  switch i32 %t20, label %L13 [
    i32 3, label %L14
    i32 5, label %L15
  ]
L14:
  %t21 = load i32, ptr %v30, align 4
  %t22 = add nsw i32 %t21, 1
  store i32 %t22, ptr %v30, align 4
  br label %L15
L15:
  %t23 = load i32, ptr @"?left@@3HA", align 4
  ret i32 %t23
L13:
  ret i32 4
}

define dso_local void @"?leave@@YAXXZ"() {
L0:
  br label %L1
L1:
  br label %L2
L2:
  %t0 = load i32, ptr @"?left@@3HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?left@@3HA", align 4
  br label %L3
L3:
  br label %L1
L4:
  ret void
}

define dso_local void @"?leave_too@@YAXXZ"() {
L0:
  br label %L1
L1:
  br label %L2
L2:
  %t0 = load i32, ptr @"?left@@3HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?left@@3HA", align 4
  br label %L3
L3:
  br label %L1
L4:
  ret void
}

