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
  %v178 = alloca i32, align 4
  %v179 = alloca double, align 8
  %v180 = alloca i8, align 1
  %v181 = alloca ptr, align 8
  %v182 = alloca ptr, align 8
  %v183 = alloca [1 x i8], align 1
  %v184 = alloca i32, align 4
  %v185 = alloca i32, align 4
  %v186 = alloca i32, align 4
  %v187 = alloca i32, align 4
  %v188 = alloca ptr, align 8
  %v189 = alloca ptr, align 8
  %v190 = alloca ptr, align 8
  %v191 = alloca ptr, align 8
  %v192 = alloca ptr, align 8
  %v193 = alloca ptr, align 8
  %v194 = alloca [20 x i32], align 4
  %v195 = alloca [20 x i32], align 4
  %v196 = alloca i32, align 4
  store i32 0, ptr %v178, align 4
  %t0 = sitofp i32 0 to double
  store double %t0, ptr %v179, align 8
  %t1 = zext i1 false to i8
  store i8 %t1, ptr %v180, align 1
  store ptr @"?a@@3PAHA", ptr %v181, align 8
  store ptr null, ptr %v182, align 8
  store i32 0, ptr %v184, align 4
  store i32 0, ptr %v185, align 4
  store i32 1, ptr %v186, align 4
  store i32 -1, ptr %v187, align 4
  store ptr null, ptr %v188, align 8
  store ptr null, ptr %v189, align 8
  store ptr null, ptr %v190, align 8
  store ptr null, ptr %v191, align 8
  store ptr null, ptr %v192, align 8
  store ptr null, ptr %v193, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v194, i8 0, i64 80, i1 false)
  store i32 473378085, ptr %v194, align 4
  %t2 = getelementptr inbounds i8, ptr %v194, i64 4
  store i32 347549095, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %v194, i64 8
  store i32 339160357, ptr %t3, align 4
  %t4 = getelementptr inbounds i8, ptr %v194, i64 12
  store i32 880747644, ptr %t4, align 4
  %t5 = getelementptr inbounds i8, ptr %v194, i64 16
  store i32 879296636, ptr %t5, align 4
  %t6 = getelementptr inbounds i8, ptr %v194, i64 20
  store i32 880743548, ptr %t6, align 4
  %t7 = getelementptr inbounds i8, ptr %v194, i64 24
  store i32 347548967, ptr %t7, align 4
  %t8 = getelementptr inbounds i8, ptr %v194, i64 28
  store i32 473378599, ptr %t8, align 4
  %t9 = getelementptr inbounds i8, ptr %v194, i64 32
  store i32 50397216, ptr %t9, align 4
  %t10 = getelementptr inbounds i8, ptr %v194, i64 36
  store i32 75449468, ptr %t10, align 4
  %t11 = getelementptr inbounds i8, ptr %v194, i64 40
  store i32 880739452, ptr %t11, align 4
  %t12 = getelementptr inbounds i8, ptr %v194, i64 44
  store i32 343811196, ptr %t12, align 4
  %t13 = getelementptr inbounds i8, ptr %v194, i64 48
  store i32 270598180, ptr %t13, align 4
  %t14 = getelementptr inbounds i8, ptr %v194, i64 52
  store i32 473378085, ptr %t14, align 4
  %t15 = getelementptr inbounds i8, ptr %v194, i64 56
  store i32 137693991, ptr %t15, align 4
  %t16 = getelementptr inbounds i8, ptr %v194, i64 60
  store i32 270598180, ptr %t16, align 4
  %t17 = getelementptr inbounds i8, ptr %v194, i64 64
  store i32 338962724, ptr %t17, align 4
  %t18 = getelementptr inbounds i8, ptr %v194, i64 68
  store i32 339160869, ptr %t18, align 4
  %t19 = getelementptr inbounds i8, ptr %v194, i64 72
  store i32 339160869, ptr %t19, align 4
  %t20 = getelementptr inbounds i8, ptr %v194, i64 76
  store i32 347416868, ptr %t20, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v195, i8 0, i64 80, i1 false)
  store i32 406260772, ptr %v195, align 4
  %t21 = getelementptr inbounds i8, ptr %v195, i64 4
  store i32 280432039, ptr %t21, align 4
  %t22 = getelementptr inbounds i8, ptr %v195, i64 8
  store i32 272043301, ptr %t22, align 4
  %t23 = getelementptr inbounds i8, ptr %v195, i64 12
  store i32 880747644, ptr %t23, align 4
  %t24 = getelementptr inbounds i8, ptr %v195, i64 16
  store i32 879296636, ptr %t24, align 4
  %t25 = getelementptr inbounds i8, ptr %v195, i64 20
  store i32 880743548, ptr %t25, align 4
  %t26 = getelementptr inbounds i8, ptr %v195, i64 24
  store i32 280431911, ptr %t26, align 4
  %t27 = getelementptr inbounds i8, ptr %v195, i64 28
  store i32 272043815, ptr %t27, align 4
  %t28 = getelementptr inbounds i8, ptr %v195, i64 32
  store i32 50397216, ptr %t28, align 4
  %t29 = getelementptr inbounds i8, ptr %v195, i64 36
  store i32 75449468, ptr %t29, align 4
  %t30 = getelementptr inbounds i8, ptr %v195, i64 40
  store i32 880739452, ptr %t30, align 4
  %t31 = getelementptr inbounds i8, ptr %v195, i64 44
  store i32 343811196, ptr %t31, align 4
  %t32 = getelementptr inbounds i8, ptr %v195, i64 48
  store i32 270598180, ptr %t32, align 4
  %t33 = getelementptr inbounds i8, ptr %v195, i64 52
  store i32 406260772, ptr %t33, align 4
  %t34 = getelementptr inbounds i8, ptr %v195, i64 56
  store i32 137693991, ptr %t34, align 4
  %t35 = getelementptr inbounds i8, ptr %v195, i64 60
  store i32 270598180, ptr %t35, align 4
  %t36 = getelementptr inbounds i8, ptr %v195, i64 64
  store i32 271845668, ptr %t36, align 4
  %t37 = getelementptr inbounds i8, ptr %v195, i64 68
  store i32 272043813, ptr %t37, align 4
  %t38 = getelementptr inbounds i8, ptr %v195, i64 72
  store i32 272043813, ptr %t38, align 4
  %t39 = getelementptr inbounds i8, ptr %v195, i64 76
  store i32 280299812, ptr %t39, align 4
  store i32 0, ptr %v196, align 4
  br label %L1
L1:
  %t40 = load i32, ptr %v196, align 4
  %t41 = icmp slt i32 %t40, 20
  br i1 %t41, label %L2, label %L4
L2:
  %t42 = load i32, ptr %v196, align 4
  %t43 = sext i32 %t42 to i64
  %t44 = mul i64 %t43, 4
  %t45 = getelementptr inbounds i8, ptr %v194, i64 %t44
  %t46 = load i32, ptr %t45, align 4
  %t47 = load i32, ptr %v196, align 4
  %t48 = sext i32 %t47 to i64
  %t49 = mul i64 %t48, 4
  %t50 = getelementptr inbounds i8, ptr %v195, i64 %t49
  %t51 = load i32, ptr %t50, align 4
  %t52 = icmp ne i32 %t46, %t51
  br i1 %t52, label %L5, label %L6
L5:
  %t53 = load i32, ptr %v196, align 4
  %t54 = add nsw i32 %t53, 1
  ret i32 %t54
L6:
  br label %L3
L3:
  %t55 = load i32, ptr %v196, align 4
  %t56 = add nsw i32 %t55, 1
  store i32 %t56, ptr %v196, align 4
  br label %L1
L4:
  ret i32 0
}

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

