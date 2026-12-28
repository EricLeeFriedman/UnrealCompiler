target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"counter" = dso_local global i32 0, align 4

@"wide" = dso_local global i64 0, align 8

@"level" = dso_local global float 0.0, align 4

@"cursor" = dso_local global ptr null, align 8

@"flag" = internal global i8 0, align 1

@"slots" = dso_local global [4 x i32] zeroinitializer, align 16

define dso_local i32 @"run"() {
L0:
  %v18 = alloca i32, align 4
  %v19 = alloca i32, align 4
  store i32 3, ptr %v18, align 4
  store i32 0, ptr %v19, align 4
  store atomic i32 5, ptr @"counter" seq_cst, align 4
  %t0 = atomicrmw add ptr @"counter", i32 1 seq_cst, align 4
  %t1 = atomicrmw add ptr @"counter", i32 1 seq_cst, align 4
  %t2 = atomicrmw sub ptr @"counter", i32 2 seq_cst, align 4
  %t3 = atomicrmw or ptr @"counter", i32 8 seq_cst, align 4
  %t4 = load atomic i32, ptr @"counter" seq_cst, align 4
  br label %L1
L1:
  %t5 = phi i32 [ %t4, %L0 ], [ %t6, %L1 ]
  %t7 = mul nsw i32 %t5, 2
  %t8 = cmpxchg ptr @"counter", i32 %t5, i32 %t7 seq_cst seq_cst, align 4
  %t6 = extractvalue { i32, i1 } %t8, 0
  %t9 = extractvalue { i32, i1 } %t8, 1
  br i1 %t9, label %L2, label %L1
L2:
  %t10 = sext i32 2 to i64
  %t11 = atomicrmw add ptr @"wide", i64 %t10 seq_cst, align 8
  %t12 = load atomic i32, ptr @"level" seq_cst, align 4
  br label %L3
L3:
  %t13 = phi i32 [ %t12, %L2 ], [ %t14, %L3 ]
  %t15 = bitcast i32 %t13 to float
  %t16 = fadd float %t15, 0x3FF8000000000000
  %t17 = bitcast float %t16 to i32
  %t18 = cmpxchg ptr @"level", i32 %t13, i32 %t17 seq_cst seq_cst, align 4
  %t14 = extractvalue { i32, i1 } %t18, 0
  %t19 = extractvalue { i32, i1 } %t18, 1
  br i1 %t19, label %L4, label %L3
L4:
  store atomic ptr @"slots", ptr @"cursor" seq_cst, align 8
  %t20 = icmp ne i32 1, 0
  %t21 = zext i1 %t20 to i8
  store atomic i8 %t21, ptr @"flag" seq_cst, align 1
  %t22 = load atomic i32, ptr @"counter" seq_cst, align 4
  %t23 = load i32, ptr %v19, align 4
  %t24 = add nsw i32 %t23, %t22
  store i32 %t24, ptr %v19, align 4
  %t25 = load atomic i32, ptr %v18 seq_cst, align 4
  %t26 = load i32, ptr %v19, align 4
  %t27 = add nsw i32 %t26, %t25
  store i32 %t27, ptr %v19, align 4
  %t28 = load atomic i64, ptr @"wide" seq_cst, align 8
  %t29 = trunc i64 %t28 to i32
  %t30 = load i32, ptr %v19, align 4
  %t31 = add nsw i32 %t30, %t29
  store i32 %t31, ptr %v19, align 4
  %t32 = load atomic float, ptr @"level" seq_cst, align 4
  %t33 = fptosi float %t32 to i32
  %t34 = load i32, ptr %v19, align 4
  %t35 = add nsw i32 %t34, %t33
  store i32 %t35, ptr %v19, align 4
  %t36 = load atomic i8, ptr @"flag" seq_cst, align 1
  %t37 = trunc i8 %t36 to i1
  %t38 = load i32, ptr %v19, align 4
  %t39 = zext i1 %t37 to i32
  %t40 = add nsw i32 %t38, %t39
  store i32 %t40, ptr %v19, align 4
  %t41 = load atomic ptr, ptr @"cursor" seq_cst, align 8
  %t42 = icmp ne ptr %t41, null
  %t43 = load i32, ptr %v19, align 4
  %t44 = zext i1 %t42 to i32
  %t45 = add nsw i32 %t43, %t44
  store i32 %t45, ptr %v19, align 4
  %t46 = atomicrmw add ptr @"counter", i32 1 seq_cst, align 4
  %t47 = load i32, ptr %v19, align 4
  %t48 = add nsw i32 %t47, %t46
  store i32 %t48, ptr %v19, align 4
  %t49 = load i32, ptr %v19, align 4
  ret i32 %t49
}

