target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?total@@3HA" = dso_local global i32 0, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v25 = alloca i32, align 4
  %v26 = alloca i32, align 4
  %v27 = alloca i32, align 4
  %t0 = call i32 @"?body@@YAHHH@Z"(i32 5, i32 2)
  store i32 %t0, ptr %v25, align 4
  %t1 = call i32 @"?early@@YAHH@Z"(i32 1)
  store i32 %t1, ptr %v26, align 4
  %t2 = call i32 @"?early@@YAHH@Z"(i32 0)
  store i32 %t2, ptr %v27, align 4
  %t3 = load i32, ptr %v25, align 4
  %t4 = mul nsw i32 %t3, 10000
  %t5 = load i32, ptr %v26, align 4
  %t6 = mul nsw i32 %t5, 1000
  %t7 = add nsw i32 %t4, %t6
  %t8 = load i32, ptr %v27, align 4
  %t9 = add nsw i32 %t7, %t8
  %t10 = load i32, ptr @"?total@@3HA", align 4
  %t11 = add nsw i32 %t9, %t10
  ret i32 %t11
}

define internal i32 @"?body@@YAHHH@Z"(i32 %a0, i32 %a1) {
L0:
  %v15 = alloca i32, align 4
  %v16 = alloca i32, align 4
  %v18 = alloca i32, align 4
  %v19 = alloca i32, align 4
  store i32 %a0, ptr %v15, align 4
  store i32 %a1, ptr %v16, align 4
  store i32 0, ptr %v18, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v18, align 4
  %t1 = load i32, ptr %v15, align 4
  %t2 = icmp slt i32 %t0, %t1
  br i1 %t2, label %L2, label %L4
L2:
  %t3 = load i32, ptr %v18, align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr %v19, align 4
  %t5 = load i32, ptr %v18, align 4
  %t6 = load i32, ptr %v16, align 4
  %t7 = icmp eq i32 %t5, %t6
  br i1 %t7, label %L5, label %L6
L5:
  call void @"?add@@YAXPEAH@Z"(ptr %v19)
  br label %L4
L6:
  call void @"?bar@@YAXXZ"()
  call void @"?add@@YAXPEAH@Z"(ptr %v19)
  br label %L3
L3:
  %t8 = load i32, ptr %v18, align 4
  %t9 = add nsw i32 %t8, 1
  store i32 %t9, ptr %v18, align 4
  br label %L1
L4:
  %t10 = load i32, ptr @"?total@@3HA", align 4
  ret i32 %t10
}

define internal i32 @"?early@@YAHH@Z"(i32 %a0) {
L0:
  %v20 = alloca i32, align 4
  %v22 = alloca i32, align 4
  %v23 = alloca i32, align 4
  store i32 %a0, ptr %v20, align 4
  store i32 100, ptr %v22, align 4
  %t0 = load i32, ptr %v20, align 4
  %t1 = icmp ne i32 %t0, 0
  br i1 %t1, label %L1, label %L2
L1:
  call void @"?add@@YAXPEAH@Z"(ptr %v22)
  ret i32 1
L2:
  store i32 1000, ptr %v23, align 4
  call void @"?add@@YAXPEAH@Z"(ptr %v23)
  call void @"?add@@YAXPEAH@Z"(ptr %v22)
  ret i32 2
}

define internal void @"?add@@YAXPEAH@Z"(ptr %a0) {
L0:
  %v12 = alloca ptr, align 8
  store ptr %a0, ptr %v12, align 8
  %t0 = load ptr, ptr %v12, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr @"?total@@3HA", align 4
  %t3 = add nsw i32 %t2, %t1
  store i32 %t3, ptr @"?total@@3HA", align 4
  ret void
}

define internal void @"?bar@@YAXXZ"() {
L0:
  ret void
}

