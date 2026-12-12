target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v21 = alloca [4 x i32], align 4
  %v22 = alloca i32, align 4
  %v23 = alloca i8, align 1
  %v24 = alloca i64, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v21, i8 0, i64 16, i1 false)
  store i32 0, ptr %v21, align 4
  %t0 = getelementptr inbounds i8, ptr %v21, i64 4
  store i32 0, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v21, i64 8
  store i32 0, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v21, i64 12
  store i32 0, ptr %t2, align 4
  %t3 = call { i32, i32, i32, i32 } asm sideeffect "cpuid", "={ax},={bx},={cx},={dx},{ax},{cx},~{dirflag},~{fpsr},~{flags}"(i32 0, i32 0)
  %t4 = extractvalue { i32, i32, i32, i32 } %t3, 0
  store i32 %t4, ptr %v21, align 4
  %t5 = extractvalue { i32, i32, i32, i32 } %t3, 1
  %t6 = getelementptr inbounds i8, ptr %v21, i64 4
  store i32 %t5, ptr %t6, align 4
  %t7 = extractvalue { i32, i32, i32, i32 } %t3, 2
  %t8 = getelementptr inbounds i8, ptr %v21, i64 8
  store i32 %t7, ptr %t8, align 4
  %t9 = extractvalue { i32, i32, i32, i32 } %t3, 3
  %t10 = getelementptr inbounds i8, ptr %v21, i64 12
  store i32 %t9, ptr %t10, align 4
  %t11 = sext i32 0 to i64
  %t12 = mul i64 %t11, 4
  %t13 = getelementptr inbounds i8, ptr %v21, i64 %t12
  %t14 = load i32, ptr %t13, align 4
  store i32 %t14, ptr %v22, align 4
  %t15 = call { i32, i32, i32, i32 } asm sideeffect "cpuid", "={ax},={bx},={cx},={dx},{ax},{cx},~{dirflag},~{fpsr},~{flags}"(i32 1, i32 0)
  %t16 = extractvalue { i32, i32, i32, i32 } %t15, 0
  store i32 %t16, ptr %v21, align 4
  %t17 = extractvalue { i32, i32, i32, i32 } %t15, 1
  %t18 = getelementptr inbounds i8, ptr %v21, i64 4
  store i32 %t17, ptr %t18, align 4
  %t19 = extractvalue { i32, i32, i32, i32 } %t15, 2
  %t20 = getelementptr inbounds i8, ptr %v21, i64 8
  store i32 %t19, ptr %t20, align 4
  %t21 = extractvalue { i32, i32, i32, i32 } %t15, 3
  %t22 = getelementptr inbounds i8, ptr %v21, i64 12
  store i32 %t21, ptr %t22, align 4
  %t23 = sext i32 2 to i64
  %t24 = mul i64 %t23, 4
  %t25 = getelementptr inbounds i8, ptr %v21, i64 %t24
  %t26 = load i32, ptr %t25, align 4
  %t27 = shl i32 1, 27
  %t28 = and i32 %t26, %t27
  %t29 = icmp ne i32 %t28, 0
  %t30 = zext i1 %t29 to i8
  store i8 %t30, ptr %v23, align 1
  %t31 = load i8, ptr %v23, align 1
  %t32 = trunc i8 %t31 to i1
  br i1 %t32, label %L1, label %L2
L1:
  %t33 = call { i32, i32 } asm sideeffect "xgetbv", "={ax},={dx},{cx},~{dirflag},~{fpsr},~{flags}"(i32 0)
  %t34 = extractvalue { i32, i32 } %t33, 0
  %t35 = extractvalue { i32, i32 } %t33, 1
  %t36 = zext i32 %t34 to i64
  %t37 = zext i32 %t35 to i64
  %t38 = shl i64 %t37, 32
  %t39 = or i64 %t38, %t36
  br label %L3
L2:
  %t40 = sext i32 3 to i64
  br label %L3
L3:
  %t41 = phi i64 [ %t39, %L1 ], [ %t40, %L2 ]
  store i64 %t41, ptr %v24, align 8
  %t42 = load i32, ptr %v22, align 4
  %t43 = icmp sgt i32 %t42, 0
  br i1 %t43, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t44 = phi i32 [ 1, %L4 ], [ 0, %L5 ]
  %t45 = load i64, ptr %v24, align 8
  %t46 = sext i32 3 to i64
  %t47 = and i64 %t45, %t46
  %t48 = sext i32 3 to i64
  %t49 = icmp eq i64 %t47, %t48
  br i1 %t49, label %L7, label %L8
L7:
  br label %L9
L8:
  br label %L9
L9:
  %t50 = phi i32 [ 10, %L7 ], [ 0, %L8 ]
  %t51 = add nsw i32 %t44, %t50
  ret i32 %t51
}

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

