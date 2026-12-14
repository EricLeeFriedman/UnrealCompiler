target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?big@@3_JC" = dso_local global i64 1152921573326323713, align 8

@"?odd@@3HC" = dso_local global i32 16777217, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v21 = alloca float, align 4
  %v22 = alloca i8, align 1
  %v23 = alloca float, align 4
  %t0 = load atomic volatile i64, ptr @"?big@@3_JC" acquire, align 8
  %t1 = sitofp i64 %t0 to float
  store float %t1, ptr %v21, align 4
  %t2 = load atomic volatile i32, ptr @"?odd@@3HC" acquire, align 4
  %t3 = sitofp i32 %t2 to float
  %t4 = fcmp oeq float %t3, 0x4170000000000000
  %t5 = zext i1 %t4 to i8
  store i8 %t5, ptr %v22, align 1
  %t6 = load atomic volatile i32, ptr @"?odd@@3HC" acquire, align 4
  %t7 = sitofp i32 %t6 to float
  %t8 = fadd float %t7, 0x3FF0000000000000
  store float %t8, ptr %v23, align 4
  %t9 = load i8, ptr %v22, align 1
  %t10 = trunc i8 %t9 to i1
  %t11 = zext i1 true to i32
  %t12 = zext i1 %t10 to i32
  %t13 = icmp eq i32 %t11, %t12
  br i1 %t13, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t14 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  %t15 = sitofp i32 16777217 to float
  %t16 = fadd float %t15, 0x3FF0000000000000
  %t17 = load float, ptr %v23, align 4
  %t18 = fcmp oeq float %t16, %t17
  br i1 %t18, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t19 = phi i32 [ 2, %L4 ], [ 0, %L5 ]
  %t20 = add nsw i32 %t14, %t19
  %t21 = sitofp i64 1152921573326323713 to float
  %t22 = load float, ptr %v21, align 4
  %t23 = fcmp oeq float %t21, %t22
  br i1 %t23, label %L7, label %L8
L7:
  br label %L9
L8:
  br label %L9
L9:
  %t24 = phi i32 [ 4, %L7 ], [ 0, %L8 ]
  %t25 = add nsw i32 %t20, %t24
  br i1 true, label %L10, label %L11
L10:
  br label %L12
L11:
  br label %L12
L12:
  %t26 = phi i32 [ 8, %L10 ], [ 0, %L11 ]
  %t27 = add nsw i32 %t25, %t26
  %t28 = sitofp i64 1152921573326323713 to float
  %t29 = fmul float %t28, 0x3FF0000000000000
  %t30 = load float, ptr %v21, align 4
  %t31 = fcmp oeq float %t29, %t30
  br i1 %t31, label %L13, label %L14
L13:
  br label %L15
L14:
  br label %L15
L15:
  %t32 = phi i32 [ 16, %L13 ], [ 0, %L14 ]
  %t33 = add nsw i32 %t27, %t32
  ret i32 %t33
}

