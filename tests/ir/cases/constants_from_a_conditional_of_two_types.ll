target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?F@@3HB" = internal constant i32 8, align 4

@"?one@@3HC" = dso_local global i32 1, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v19 = alloca i8, align 1
  %v20 = alloca i64, align 8
  %v21 = alloca double, align 8
  %t0 = sub nsw i32 0, 1
  %t1 = load atomic volatile i32, ptr @"?one@@3HC" acquire, align 4
  %t2 = icmp ne i32 %t1, 0
  br i1 %t2, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t3 = phi i32 [ 256, %L1 ], [ 5, %L2 ]
  %t4 = icmp ult i32 %t0, %t3
  %t5 = zext i1 %t4 to i8
  store i8 %t5, ptr %v19, align 1
  %t6 = load atomic volatile i32, ptr @"?one@@3HC" acquire, align 4
  %t7 = icmp ne i32 %t6, 0
  br i1 %t7, label %L4, label %L5
L4:
  %t8 = sub nsw i32 0, 1
  br label %L6
L5:
  br label %L6
L6:
  %t9 = phi i32 [ %t8, %L4 ], [ 5, %L5 ]
  %t10 = zext i32 %t9 to i64
  store i64 %t10, ptr %v20, align 8
  %t11 = load atomic volatile i32, ptr @"?one@@3HC" acquire, align 4
  %t12 = icmp ne i32 %t11, 0
  br i1 %t12, label %L7, label %L8
L7:
  %t13 = sitofp i32 3 to double
  br label %L9
L8:
  br label %L9
L9:
  %t14 = phi double [ %t13, %L7 ], [ 0x3FE0000000000000, %L8 ]
  %t15 = sitofp i32 2 to double
  %t16 = fdiv double %t14, %t15
  store double %t16, ptr %v21, align 8
  br i1 false, label %L10, label %L11
L10:
  br label %L12
L11:
  br label %L12
L12:
  %t17 = phi i32 [ 1, %L10 ], [ 0, %L11 ]
  br i1 false, label %L13, label %L14
L13:
  br label %L15
L14:
  br label %L15
L15:
  %t18 = phi i32 [ 2, %L13 ], [ 0, %L14 ]
  %t19 = add nsw i32 %t17, %t18
  %t20 = load i8, ptr %v19, align 1
  %t21 = trunc i8 %t20 to i1
  br i1 %t21, label %L16, label %L17
L16:
  br label %L18
L17:
  br label %L18
L18:
  %t22 = phi i32 [ 4, %L16 ], [ 0, %L17 ]
  %t23 = add nsw i32 %t19, %t22
  %t24 = load i64, ptr %v20, align 8
  %t25 = icmp eq i64 4294967295, %t24
  br i1 %t25, label %L19, label %L20
L19:
  br label %L21
L20:
  br label %L21
L21:
  %t26 = phi i32 [ 8, %L19 ], [ 0, %L20 ]
  %t27 = add nsw i32 %t23, %t26
  %t28 = icmp eq i64 9223372036854775807, 9223372036854775807
  br i1 %t28, label %L22, label %L23
L22:
  br label %L24
L23:
  br label %L24
L24:
  %t29 = phi i32 [ 16, %L22 ], [ 0, %L23 ]
  %t30 = add nsw i32 %t27, %t29
  br i1 true, label %L25, label %L26
L25:
  %t31 = sitofp i32 3 to double
  br label %L27
L26:
  br label %L27
L27:
  %t32 = phi double [ %t31, %L25 ], [ 0x3FE0000000000000, %L26 ]
  %t33 = sitofp i32 2 to double
  %t34 = fdiv double %t32, %t33
  %t35 = load double, ptr %v21, align 8
  %t36 = fcmp oeq double %t34, %t35
  br i1 %t36, label %L28, label %L29
L28:
  br label %L30
L29:
  br label %L30
L30:
  %t37 = phi i32 [ 32, %L28 ], [ 0, %L29 ]
  %t38 = add nsw i32 %t30, %t37
  %t39 = mul nsw i32 8, 64
  %t40 = add nsw i32 %t38, %t39
  ret i32 %t40
}

