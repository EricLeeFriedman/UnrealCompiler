target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?a@@3UA@@B" = internal constant [4 x i8] c"\15\03\00\00", align 4

@"?b@@3UB@@B" = internal constant [4 x i8] c"\C8\01\00\00", align 4

define dso_local i32 @"?c_b@@YAHXZ"() {
L0:
  ret i32 456
}

define dso_local i32 @"?c_c@@YAHXZ"() {
L0:
  ret i32 350
}

define dso_local i32 @"?c_d@@YAHXZ"() {
L0:
  ret i32 123
}

define dso_local i32 @"?c_f@@YAHXZ"() {
L0:
  ret i32 36
}

define dso_local i32 @"?c_h@@YAHXZ"() {
L0:
  ret i32 8
}

define dso_local i32 @"?c_j@@YAHXZ"() {
L0:
  ret i32 4
}

define dso_local i32 @"?c_k@@YAHXZ"() {
L0:
  ret i32 789
}

define dso_local i32 @"?c_l@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?b@@3UB@@B", align 4
  ret i32 %t0
}

define dso_local i32 @"?c_m@@YAHXZ"() {
L0:
  %v73 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0C@@QEAA@H@Z"(ptr %v73, i32 8)
  %t1 = load i32, ptr %v73, align 4
  ret i32 %t1
}

define dso_local i32 @"?c_n@@YAHXZ"() {
L0:
  ret i32 123
}

define dso_local i32 @"?c_o@@YAHXZ"() {
L0:
  ret i32 400
}

define dso_local i32 @"?c_p@@YAHXZ"() {
L0:
  ret i32 4
}

define dso_local i32 @"?c_q@@YAHXZ"() {
L0:
  ret i32 124
}

define dso_local i32 @"?c_r@@YAHXZ"() {
L0:
  ret i32 1234
}

define dso_local i32 @"?c_s@@YAHXZ"() {
L0:
  ret i32 1234
}

define dso_local i32 @"?c_t@@YAHXZ"() {
L0:
  ret i32 2
}

define dso_local i32 @"?c_u@@YAHXZ"() {
L0:
  ret i32 805
}

define dso_local i32 @"?c_v@@YAHXZ"() {
L0:
  ret i32 13296
}

define dso_local i32 @"?c_w@@YAHXZ"() {
L0:
  ret i32 99
}

define dso_local i32 @"?c_x@@YAHXZ"() {
L0:
  ret i32 2367
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v148 = alloca i32, align 4
  store i32 0, ptr %v148, align 4
  %t0 = load i32, ptr %v148, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?c_b@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v148, align 4
  %t4 = load i32, ptr %v148, align 4
  %t5 = mul i32 %t4, 31
  %t6 = call i32 @"?c_c@@YAHXZ"()
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v148, align 4
  %t8 = load i32, ptr %v148, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"?c_d@@YAHXZ"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v148, align 4
  %t12 = load i32, ptr %v148, align 4
  %t13 = mul i32 %t12, 31
  %t14 = call i32 @"?c_f@@YAHXZ"()
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v148, align 4
  %t16 = load i32, ptr %v148, align 4
  %t17 = mul i32 %t16, 31
  %t18 = call i32 @"?c_h@@YAHXZ"()
  %t19 = add i32 %t17, %t18
  store i32 %t19, ptr %v148, align 4
  %t20 = load i32, ptr %v148, align 4
  %t21 = mul i32 %t20, 31
  %t22 = call i32 @"?c_j@@YAHXZ"()
  %t23 = add i32 %t21, %t22
  store i32 %t23, ptr %v148, align 4
  %t24 = load i32, ptr %v148, align 4
  %t25 = mul i32 %t24, 31
  %t26 = call i32 @"?c_k@@YAHXZ"()
  %t27 = add i32 %t25, %t26
  store i32 %t27, ptr %v148, align 4
  %t28 = load i32, ptr %v148, align 4
  %t29 = mul i32 %t28, 31
  %t30 = call i32 @"?c_l@@YAHXZ"()
  %t31 = add i32 %t29, %t30
  store i32 %t31, ptr %v148, align 4
  %t32 = load i32, ptr %v148, align 4
  %t33 = mul i32 %t32, 31
  %t34 = call i32 @"?c_m@@YAHXZ"()
  %t35 = add i32 %t33, %t34
  store i32 %t35, ptr %v148, align 4
  %t36 = load i32, ptr %v148, align 4
  %t37 = mul i32 %t36, 31
  %t38 = call i32 @"?c_n@@YAHXZ"()
  %t39 = add i32 %t37, %t38
  store i32 %t39, ptr %v148, align 4
  %t40 = load i32, ptr %v148, align 4
  %t41 = mul i32 %t40, 31
  %t42 = call i32 @"?c_o@@YAHXZ"()
  %t43 = add i32 %t41, %t42
  store i32 %t43, ptr %v148, align 4
  %t44 = load i32, ptr %v148, align 4
  %t45 = mul i32 %t44, 31
  %t46 = call i32 @"?c_p@@YAHXZ"()
  %t47 = add i32 %t45, %t46
  store i32 %t47, ptr %v148, align 4
  %t48 = load i32, ptr %v148, align 4
  %t49 = mul i32 %t48, 31
  %t50 = call i32 @"?c_q@@YAHXZ"()
  %t51 = add i32 %t49, %t50
  store i32 %t51, ptr %v148, align 4
  %t52 = load i32, ptr %v148, align 4
  %t53 = mul i32 %t52, 31
  %t54 = call i32 @"?c_r@@YAHXZ"()
  %t55 = add i32 %t53, %t54
  store i32 %t55, ptr %v148, align 4
  %t56 = load i32, ptr %v148, align 4
  %t57 = mul i32 %t56, 31
  %t58 = call i32 @"?c_s@@YAHXZ"()
  %t59 = add i32 %t57, %t58
  store i32 %t59, ptr %v148, align 4
  %t60 = load i32, ptr %v148, align 4
  %t61 = mul i32 %t60, 31
  %t62 = call i32 @"?c_t@@YAHXZ"()
  %t63 = add i32 %t61, %t62
  store i32 %t63, ptr %v148, align 4
  %t64 = load i32, ptr %v148, align 4
  %t65 = mul i32 %t64, 31
  %t66 = call i32 @"?c_u@@YAHXZ"()
  %t67 = add i32 %t65, %t66
  store i32 %t67, ptr %v148, align 4
  %t68 = load i32, ptr %v148, align 4
  %t69 = mul i32 %t68, 31
  %t70 = call i32 @"?c_v@@YAHXZ"()
  %t71 = add i32 %t69, %t70
  store i32 %t71, ptr %v148, align 4
  %t72 = load i32, ptr %v148, align 4
  %t73 = mul i32 %t72, 31
  %t74 = call i32 @"?c_w@@YAHXZ"()
  %t75 = add i32 %t73, %t74
  store i32 %t75, ptr %v148, align 4
  %t76 = load i32, ptr %v148, align 4
  %t77 = mul i32 %t76, 31
  %t78 = call i32 @"?c_x@@YAHXZ"()
  %t79 = add i32 %t77, %t78
  store i32 %t79, ptr %v148, align 4
  %t80 = load i32, ptr %v148, align 4
  %t81 = and i32 %t80, 2147483647
  ret i32 %t81
}

define linkonce_odr dso_local ptr @"??0C@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %m0 = alloca [12 x i8], align 4
  %this.addr = alloca ptr, align 8
  %v21 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v21, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 12, i1 false)
  %t1 = load i32, ptr %v21, align 4
  store i32 %t1, ptr %m0, align 4
  %t2 = getelementptr inbounds i8, ptr %m0, i64 4
  store i32 5, ptr %t2, align 4
  %t3 = call ptr @"??0A@@QEAA@AEAY02$$CBH@Z"(ptr %t0, ptr %m0)
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0C@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0A@@QEAA@AEAY02$$CBH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v14 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v14, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v14, align 8
  %t3 = sext i32 0 to i64
  %t4 = mul i64 %t3, 4
  %t5 = getelementptr inbounds i8, ptr %t2, i64 %t4
  %t6 = load i32, ptr %t5, align 4
  %t7 = mul nsw i32 %t6, 100
  %t8 = load ptr, ptr %v14, align 8
  %t9 = sext i32 1 to i64
  %t10 = mul i64 %t9, 4
  %t11 = getelementptr inbounds i8, ptr %t8, i64 %t10
  %t12 = load i32, ptr %t11, align 4
  %t13 = mul nsw i32 %t12, 10
  %t14 = add nsw i32 %t7, %t13
  %t15 = load ptr, ptr %v14, align 8
  %t16 = sext i32 2 to i64
  %t17 = mul i64 %t16, 4
  %t18 = getelementptr inbounds i8, ptr %t15, i64 %t17
  %t19 = load i32, ptr %t18, align 4
  %t20 = add nsw i32 %t14, %t19
  store i32 %t20, ptr %t1, align 4
  %t21 = load ptr, ptr %this.addr, align 8
  ret ptr %t21
}

$"??0A@@QEAA@AEAY02$$CBH@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

