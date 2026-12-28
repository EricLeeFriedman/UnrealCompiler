target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?answers@@3HA" = dso_local global i32 0, align 4

define dso_local i32 @"?f@@YAHPEAH@Z"(ptr %a0) {
L0:
  %v11 = alloca ptr, align 8
  store ptr %a0, ptr %v11, align 8
  ret i32 1
}

define dso_local i32 @"?f@@YAHZZ"(...) {
L0:
  ret i32 0
}

define dso_local void @"?told@@YAXH@Z"(i32 %a0) {
L0:
  %v30 = alloca i32, align 4
  store i32 %a0, ptr %v30, align 4
  %t0 = load i32, ptr @"?answers@@3HA", align 4
  %t1 = mul nsw i32 %t0, 2
  %t2 = load i32, ptr %v30, align 4
  %t3 = add nsw i32 %t1, %t2
  store i32 %t3, ptr @"?answers@@3HA", align 4
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  call void @"??$ask@H$0A@@@YAXXZ"()
  %t0 = call i32 (...) @"?f@@YAHZZ"(i32 0)
  call void @"?told@@YAXH@Z"(i32 %t0)
  %t1 = call i32 @"?f@@YAHPEAH@Z"(ptr null)
  call void @"?told@@YAXH@Z"(i32 %t1)
  %t2 = load i32, ptr @"?answers@@3HA", align 4
  %t3 = shl i32 1, 12
  %t4 = sub nsw i32 %t3, 1
  %t5 = shl i32 %t4, 8
  %t6 = add nsw i32 %t5, 1
  %t7 = mul nsw i32 %t6, 4
  %t8 = add nsw i32 %t7, 1
  %t9 = icmp eq i32 %t2, %t8
  br i1 %t9, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t10 = phi i32 [ 0, %L1 ], [ 1, %L2 ]
  ret i32 %t10
}

define linkonce_odr dso_local void @"??$ask@H$0A@@@YAXXZ"() comdat {
L0:
  %v36 = alloca i32, align 4
  %v37 = alloca i32, align 4
  %v38 = alloca i32, align 4
  %v39 = alloca i32, align 4
  %v40 = alloca i32, align 4
  %v41 = alloca i32, align 4
  store i32 0, ptr %v36, align 4
  store i32 0, ptr %v37, align 4
  %t0 = load i32, ptr %v36, align 4
  store i32 %t0, ptr %v38, align 4
  store i32 0, ptr %v39, align 4
  %t1 = sub i64 4, 4
  %t2 = trunc i64 %t1 to i32
  store i32 %t2, ptr %v40, align 4
  store i32 0, ptr %v41, align 4
  %t3 = load i32, ptr %v36, align 4
  %t4 = call i32 @"?f@@YAHPEAH@Z"(ptr null)
  call void @"?told@@YAXH@Z"(i32 %t4)
  %t5 = load i32, ptr %v37, align 4
  %t6 = call i32 @"?f@@YAHPEAH@Z"(ptr null)
  call void @"?told@@YAXH@Z"(i32 %t6)
  %t7 = load i32, ptr %v38, align 4
  %t8 = call i32 @"?f@@YAHPEAH@Z"(ptr null)
  call void @"?told@@YAXH@Z"(i32 %t8)
  %t9 = call i32 @"?f@@YAHPEAH@Z"(ptr null)
  call void @"?told@@YAXH@Z"(i32 %t9)
  %t10 = call i32 @"?f@@YAHPEAH@Z"(ptr null)
  call void @"?told@@YAXH@Z"(i32 %t10)
  %t11 = call i32 @"?f@@YAHPEAH@Z"(ptr null)
  call void @"?told@@YAXH@Z"(i32 %t11)
  %t12 = call i32 @"?f@@YAHPEAH@Z"(ptr null)
  call void @"?told@@YAXH@Z"(i32 %t12)
  %t13 = call i32 @"?f@@YAHPEAH@Z"(ptr null)
  call void @"?told@@YAXH@Z"(i32 %t13)
  %t14 = call i32 @"?f@@YAHPEAH@Z"(ptr null)
  call void @"?told@@YAXH@Z"(i32 %t14)
  %t15 = call i32 @"?f@@YAHPEAH@Z"(ptr null)
  call void @"?told@@YAXH@Z"(i32 %t15)
  %t16 = sext i32 4 to i64
  %t17 = sub i64 4, %t16
  %t18 = call i32 @"?f@@YAHPEAH@Z"(ptr null)
  call void @"?told@@YAXH@Z"(i32 %t18)
  %t19 = sext i32 4 to i64
  %t20 = sub i64 4, %t19
  %t21 = call i32 @"?f@@YAHPEAH@Z"(ptr null)
  call void @"?told@@YAXH@Z"(i32 %t21)
  %t22 = load i32, ptr %v39, align 4
  %t23 = call i32 (...) @"?f@@YAHZZ"(i32 %t22)
  call void @"?told@@YAXH@Z"(i32 %t23)
  %t24 = load i32, ptr %v40, align 4
  %t25 = call i32 (...) @"?f@@YAHZZ"(i32 %t24)
  call void @"?told@@YAXH@Z"(i32 %t25)
  %t26 = load i32, ptr %v41, align 4
  %t27 = call i32 (...) @"?f@@YAHZZ"(i32 %t26)
  call void @"?told@@YAXH@Z"(i32 %t27)
  %t28 = call i32 (...) @"?f@@YAHZZ"(i32 0)
  call void @"?told@@YAXH@Z"(i32 %t28)
  %t29 = add nsw i32 0, 0
  %t30 = call i32 (...) @"?f@@YAHZZ"(i32 %t29)
  call void @"?told@@YAXH@Z"(i32 %t30)
  %t31 = sub i64 4, 4
  %t32 = call i32 (...) @"?f@@YAHZZ"(i64 %t31)
  call void @"?told@@YAXH@Z"(i32 %t32)
  %t33 = call i32 (...) @"?f@@YAHZZ"(i32 0)
  call void @"?told@@YAXH@Z"(i32 %t33)
  %t34 = call i32 @"?f@@YAHPEAH@Z"(ptr null)
  call void @"?told@@YAXH@Z"(i32 %t34)
  ret void
}

$"??$ask@H$0A@@@YAXXZ" = comdat any

