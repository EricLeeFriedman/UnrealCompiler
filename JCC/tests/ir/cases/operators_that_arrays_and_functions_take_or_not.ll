target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?a@@3PAHA" = dso_local global [2 x i32] zeroinitializer, align 4

@"?m@@3PAY01HA" = dso_local global [16 x i8] zeroinitializer, align 16

define dso_local void @"?f@@YAXXZ"() {
L0:
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v174 = alloca i32, align 4
  %v175 = alloca double, align 8
  %v176 = alloca i8, align 1
  %v177 = alloca ptr, align 8
  %v178 = alloca ptr, align 8
  %v179 = alloca [1 x i8], align 1
  %v180 = alloca i32, align 4
  %v181 = alloca i32, align 4
  %v182 = alloca i32, align 4
  %v183 = alloca i32, align 4
  %v184 = alloca ptr, align 8
  %v185 = alloca ptr, align 8
  %v186 = alloca ptr, align 8
  %v187 = alloca [17 x i32], align 4
  %v188 = alloca [17 x i32], align 4
  %v189 = alloca i32, align 4
  store i32 0, ptr %v174, align 4
  %t0 = sitofp i32 0 to double
  store double %t0, ptr %v175, align 8
  %t1 = zext i1 false to i8
  store i8 %t1, ptr %v176, align 1
  store ptr @"?a@@3PAHA", ptr %v177, align 8
  store ptr null, ptr %v178, align 8
  store i32 0, ptr %v180, align 4
  store i32 0, ptr %v181, align 4
  store i32 1, ptr %v182, align 4
  store i32 -1, ptr %v183, align 4
  store ptr null, ptr %v184, align 8
  store ptr null, ptr %v185, align 8
  store ptr null, ptr %v186, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v187, i8 0, i64 68, i1 false)
  store i32 405748736, ptr %v187, align 4
  %t2 = getelementptr inbounds i8, ptr %v187, i64 4
  store i32 472808640, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %v187, i64 8
  store i32 472808640, ptr %t3, align 4
  %t4 = getelementptr inbounds i8, ptr %v187, i64 12
  store i32 1069170687, ptr %t4, align 4
  %t5 = getelementptr inbounds i8, ptr %v187, i64 16
  store i32 532299463, ptr %t5, align 4
  %t6 = getelementptr inbounds i8, ptr %v187, i64 20
  store i32 1069170687, ptr %t6, align 4
  %t7 = getelementptr inbounds i8, ptr %v187, i64 24
  store i32 472808643, ptr %t7, align 4
  %t8 = getelementptr inbounds i8, ptr %v187, i64 28
  store i32 405683202, ptr %t8, align 4
  %t9 = getelementptr inbounds i8, ptr %v187, i64 32
  store i32 268566530, ptr %t9, align 4
  %t10 = getelementptr inbounds i8, ptr %v187, i64 36
  store i32 272237570, ptr %t10, align 4
  %t11 = getelementptr inbounds i8, ptr %v187, i64 40
  store i32 523911154, ptr %t11, align 4
  %t12 = getelementptr inbounds i8, ptr %v187, i64 44
  store i32 523911152, ptr %t12, align 4
  %t13 = getelementptr inbounds i8, ptr %v187, i64 48
  store i32 403585026, ptr %t13, align 4
  %t14 = getelementptr inbounds i8, ptr %v187, i64 52
  store i32 405748738, ptr %t14, align 4
  %t15 = getelementptr inbounds i8, ptr %v187, i64 56
  store i32 403585026, ptr %t15, align 4
  %t16 = getelementptr inbounds i8, ptr %v187, i64 60
  store i32 403585026, ptr %t16, align 4
  %t17 = getelementptr inbounds i8, ptr %v187, i64 64
  store i32 472808640, ptr %t17, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v188, i8 0, i64 68, i1 false)
  store i32 403651584, ptr %v188, align 4
  %t18 = getelementptr inbounds i8, ptr %v188, i64 4
  store i32 470711488, ptr %t18, align 4
  %t19 = getelementptr inbounds i8, ptr %v188, i64 8
  store i32 470711488, ptr %t19, align 4
  %t20 = getelementptr inbounds i8, ptr %v188, i64 12
  store i32 1069170687, ptr %t20, align 4
  %t21 = getelementptr inbounds i8, ptr %v188, i64 16
  store i32 532299463, ptr %t21, align 4
  %t22 = getelementptr inbounds i8, ptr %v188, i64 20
  store i32 1069170687, ptr %t22, align 4
  %t23 = getelementptr inbounds i8, ptr %v188, i64 24
  store i32 470711491, ptr %t23, align 4
  %t24 = getelementptr inbounds i8, ptr %v188, i64 28
  store i32 403586050, ptr %t24, align 4
  %t25 = getelementptr inbounds i8, ptr %v188, i64 32
  store i32 268566530, ptr %t25, align 4
  %t26 = getelementptr inbounds i8, ptr %v188, i64 36
  store i32 272237570, ptr %t26, align 4
  %t27 = getelementptr inbounds i8, ptr %v188, i64 40
  store i32 523911154, ptr %t27, align 4
  %t28 = getelementptr inbounds i8, ptr %v188, i64 44
  store i32 523911152, ptr %t28, align 4
  %t29 = getelementptr inbounds i8, ptr %v188, i64 48
  store i32 403585026, ptr %t29, align 4
  %t30 = getelementptr inbounds i8, ptr %v188, i64 52
  store i32 403651586, ptr %t30, align 4
  %t31 = getelementptr inbounds i8, ptr %v188, i64 56
  store i32 403585026, ptr %t31, align 4
  %t32 = getelementptr inbounds i8, ptr %v188, i64 60
  store i32 403585026, ptr %t32, align 4
  %t33 = getelementptr inbounds i8, ptr %v188, i64 64
  store i32 470711488, ptr %t33, align 4
  store i32 0, ptr %v189, align 4
  br label %L1
L1:
  %t34 = load i32, ptr %v189, align 4
  %t35 = icmp slt i32 %t34, 17
  br i1 %t35, label %L2, label %L4
L2:
  %t36 = load i32, ptr %v189, align 4
  %t37 = sext i32 %t36 to i64
  %t38 = mul i64 %t37, 4
  %t39 = getelementptr inbounds i8, ptr %v187, i64 %t38
  %t40 = load i32, ptr %t39, align 4
  %t41 = load i32, ptr %v189, align 4
  %t42 = sext i32 %t41 to i64
  %t43 = mul i64 %t42, 4
  %t44 = getelementptr inbounds i8, ptr %v188, i64 %t43
  %t45 = load i32, ptr %t44, align 4
  %t46 = icmp ne i32 %t40, %t45
  br i1 %t46, label %L5, label %L6
L5:
  %t47 = load i32, ptr %v189, align 4
  %t48 = add nsw i32 %t47, 1
  ret i32 %t48
L6:
  br label %L3
L3:
  %t49 = load i32, ptr %v189, align 4
  %t50 = add nsw i32 %t49, 1
  store i32 %t50, ptr %v189, align 4
  br label %L1
L4:
  ret i32 0
}

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

