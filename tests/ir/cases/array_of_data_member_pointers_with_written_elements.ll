target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?first@@3PAPEQA@@HA" = dso_local global [8 x i8] c"\FF\FF\FF\FF\FF\FF\FF\FF", align 4

@"?both@@3PAPEQA@@HA" = dso_local global [8 x i8] c"\FF\FF\FF\FF\FF\FF\FF\FF", align 4

@"?none@@3PAPEQA@@HA" = dso_local global [8 x i8] c"\FF\FF\FF\FF\FF\FF\FF\FF", align 4

@"?named@@3PAPEQA@@HA" = dso_local global [12 x i8] c"\04\00\00\00\FF\FF\FF\FF\00\00\00\00", align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v21 = alloca [8 x i8], align 4
  %v22 = alloca ptr, align 8
  %v23 = alloca i32, align 4
  %v24 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v21, i8 0, i64 8, i1 false)
  store i32 5, ptr %v21, align 4
  %t0 = getelementptr inbounds i8, ptr %v21, i64 4
  store i32 7, ptr %t0, align 4
  store ptr @"?first@@3PAPEQA@@HA", ptr %v22, align 8
  store i32 0, ptr %v23, align 4
  br label %L1
L1:
  %t1 = load i32, ptr %v23, align 4
  %t2 = zext i32 %t1 to i64
  %t3 = icmp ult i64 %t2, 8
  br i1 %t3, label %L2, label %L4
L2:
  %t4 = load ptr, ptr %v22, align 8
  %t5 = load i32, ptr %v23, align 4
  %t6 = zext i32 %t5 to i64
  %t7 = getelementptr inbounds i8, ptr %t4, i64 %t6
  %t8 = load i8, ptr %t7, align 1
  %t9 = zext i8 %t8 to i32
  %t10 = icmp ne i32 %t9, 255
  br i1 %t10, label %L5, label %L6
L5:
  ret i32 1
L6:
  br label %L3
L3:
  %t11 = load i32, ptr %v23, align 4
  %t12 = add i32 %t11, 1
  store i32 %t12, ptr %v23, align 4
  br label %L1
L4:
  store ptr @"?both@@3PAPEQA@@HA", ptr %v22, align 8
  store i32 0, ptr %v24, align 4
  br label %L7
L7:
  %t13 = load i32, ptr %v24, align 4
  %t14 = zext i32 %t13 to i64
  %t15 = icmp ult i64 %t14, 8
  br i1 %t15, label %L8, label %L10
L8:
  %t16 = load ptr, ptr %v22, align 8
  %t17 = load i32, ptr %v24, align 4
  %t18 = zext i32 %t17 to i64
  %t19 = getelementptr inbounds i8, ptr %t16, i64 %t18
  %t20 = load i8, ptr %t19, align 1
  %t21 = zext i8 %t20 to i32
  %t22 = icmp ne i32 %t21, 255
  br i1 %t22, label %L11, label %L12
L11:
  ret i32 2
L12:
  br label %L9
L9:
  %t23 = load i32, ptr %v24, align 4
  %t24 = add i32 %t23, 1
  store i32 %t24, ptr %v24, align 4
  br label %L7
L10:
  %t25 = sext i32 0 to i64
  %t26 = mul i64 %t25, 4
  %t27 = getelementptr inbounds i8, ptr @"?none@@3PAPEQA@@HA", i64 %t26
  %t28 = load i32, ptr %t27, align 4
  %t29 = icmp eq i32 %t28, -1
  br i1 %t29, label %L13, label %L14
L13:
  %t30 = sext i32 1 to i64
  %t31 = mul i64 %t30, 4
  %t32 = getelementptr inbounds i8, ptr @"?none@@3PAPEQA@@HA", i64 %t31
  %t33 = load i32, ptr %t32, align 4
  %t34 = icmp eq i32 %t33, -1
  br label %L14
L14:
  %t35 = phi i1 [ false, %L10 ], [ %t34, %L13 ]
  %t36 = xor i1 %t35, true
  br i1 %t36, label %L15, label %L16
L15:
  ret i32 3
L16:
  %t37 = sext i32 0 to i64
  %t38 = mul i64 %t37, 4
  %t39 = getelementptr inbounds i8, ptr @"?named@@3PAPEQA@@HA", i64 %t38
  %t40 = load i32, ptr %t39, align 4
  %t41 = sext i32 %t40 to i64
  %t42 = getelementptr inbounds i8, ptr %v21, i64 %t41
  %t43 = load i32, ptr %t42, align 4
  %t44 = icmp ne i32 %t43, 7
  br i1 %t44, label %L18, label %L17
L17:
  %t45 = sext i32 1 to i64
  %t46 = mul i64 %t45, 4
  %t47 = getelementptr inbounds i8, ptr @"?named@@3PAPEQA@@HA", i64 %t46
  %t48 = load i32, ptr %t47, align 4
  %t49 = icmp ne i32 %t48, -1
  br label %L18
L18:
  %t50 = phi i1 [ true, %L16 ], [ %t49, %L17 ]
  br i1 %t50, label %L20, label %L19
L19:
  %t51 = sext i32 2 to i64
  %t52 = mul i64 %t51, 4
  %t53 = getelementptr inbounds i8, ptr @"?named@@3PAPEQA@@HA", i64 %t52
  %t54 = load i32, ptr %t53, align 4
  %t55 = sext i32 %t54 to i64
  %t56 = getelementptr inbounds i8, ptr %v21, i64 %t55
  %t57 = load i32, ptr %t56, align 4
  %t58 = icmp ne i32 %t57, 5
  br label %L20
L20:
  %t59 = phi i1 [ true, %L18 ], [ %t58, %L19 ]
  br i1 %t59, label %L21, label %L22
L21:
  ret i32 4
L22:
  ret i32 7
}

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

