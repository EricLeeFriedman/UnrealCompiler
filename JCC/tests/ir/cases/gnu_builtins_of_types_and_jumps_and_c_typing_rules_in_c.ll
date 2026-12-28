target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"unset" = dso_local constant i32 0, align 4

@"jump_buffer" = internal global [5 x ptr] zeroinitializer, align 16

@"levels" = internal global i32 0, align 4

define dso_local i32 @"run"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %v41 = alloca i32, align 4
  %v42 = alloca <4 x float>, align 16
  %v45 = alloca i32, align 4
  %v46 = alloca i32, align 4
  %v47 = alloca ptr, align 8
  %v48 = alloca ptr, align 8
  %t0 = call i32 @"classify"()
  %t1 = icmp eq i32 %t0, 31
  %t2 = zext i1 %t1 to i32
  store i32 %t2, ptr %v41, align 4
  %t3 = call i32 @"compatible"()
  %t4 = icmp eq i32 %t3, 31
  %t5 = zext i1 %t4 to i32
  %t6 = mul nsw i32 %t5, 2
  %t7 = load i32, ptr %v41, align 4
  %t8 = add nsw i32 %t7, %t6
  store i32 %t8, ptr %v41, align 4
  store <4 x float> zeroinitializer, ptr %v42, align 1
  %t9 = sitofp i32 1 to float
  store float %t9, ptr %v42, align 4
  %t10 = sitofp i32 2 to float
  %t11 = getelementptr inbounds i8, ptr %v42, i64 4
  store float %t10, ptr %t11, align 4
  %t12 = sitofp i32 3 to float
  %t13 = getelementptr inbounds i8, ptr %v42, i64 8
  store float %t12, ptr %t13, align 4
  %t14 = sitofp i32 4 to float
  %t15 = getelementptr inbounds i8, ptr %v42, i64 12
  store float %t14, ptr %t15, align 4
  %t16 = load <4 x float>, ptr %v42, align 1
  %t17 = load <4 x float>, ptr %v42, align 1
  %t18 = fadd <4 x float> %t17, %t16
  store <4 x float> %t18, ptr %v42, align 1
  %t19 = sitofp i32 2 to float
  %t20 = insertelement <4 x float> zeroinitializer, float %t19, i32 0
  %t21 = sitofp i32 2 to float
  %t22 = insertelement <4 x float> %t20, float %t21, i32 1
  %t23 = sitofp i32 2 to float
  %t24 = insertelement <4 x float> %t22, float %t23, i32 2
  %t25 = sitofp i32 2 to float
  %t26 = insertelement <4 x float> %t24, float %t25, i32 3
  %t27 = load <4 x float>, ptr %v42, align 1
  %t28 = fmul <4 x float> %t27, %t26
  store <4 x float> %t28, ptr %v42, align 1
  %t29 = sext i32 3 to i64
  %t30 = mul i64 %t29, 4
  %t31 = getelementptr inbounds i8, ptr %v42, i64 %t30
  %t32 = load float, ptr %t31, align 4
  %t33 = fcmp oeq float %t32, 0x4030000000000000
  %t34 = zext i1 %t33 to i32
  %t35 = mul nsw i32 %t34, 4
  %t36 = load i32, ptr %v41, align 4
  %t37 = add nsw i32 %t36, %t35
  store i32 %t37, ptr %v41, align 4
  store i32 4294967291, ptr %v45, align 4
  store i32 3, ptr %v46, align 4
  store ptr %v46, ptr %v47, align 8
  store ptr %v45, ptr %v48, align 8
  %t38 = icmp ne i32 1, 0
  br i1 %t38, label %L1, label %L2
L1:
  %t39 = load ptr, ptr %v48, align 8
  br label %L3
L2:
  %t40 = load ptr, ptr %v47, align 8
  br label %L3
L3:
  %t41 = phi ptr [ %t39, %L1 ], [ %t40, %L2 ]
  %t42 = load i32, ptr %t41, align 4
  %t43 = icmp slt i32 %t42, 0
  %t44 = zext i1 %t43 to i32
  %t45 = mul nsw i32 %t44, 8
  %t46 = load i32, ptr %v41, align 4
  %t47 = add nsw i32 %t46, %t45
  store i32 %t47, ptr %v41, align 4
  %t48 = load i32, ptr %v46, align 4
  %t49 = icmp ne i32 %t48, 0
  br i1 %t49, label %L4, label %L5
L4:
  br label %L6
L5:
  call void @"abort"()
  br label %L6
L6:
  %t50 = sext i32 1 to i64
  %t51 = icmp eq i64 1, %t50
  br i1 %t51, label %L7, label %L8
L7:
  %t52 = sext i32 1 to i64
  %t53 = icmp eq i64 1, %t52
  br label %L8
L8:
  %t54 = phi i1 [ false, %L6 ], [ %t53, %L7 ]
  %t55 = zext i1 %t54 to i32
  %t56 = mul nsw i32 %t55, 16
  %t57 = load i32, ptr %v41, align 4
  %t58 = add nsw i32 %t57, %t56
  store i32 %t58, ptr %v41, align 4
  %t59 = load i32, ptr @"unset", align 4
  %t60 = icmp eq i32 %t59, 0
  %t61 = zext i1 %t60 to i32
  %t62 = mul nsw i32 %t61, 32
  %t63 = load i32, ptr %v41, align 4
  %t64 = add nsw i32 %t63, %t62
  store i32 %t64, ptr %v41, align 4
  %t65 = call ptr @llvm.frameaddress.p0(i32 0)
  store ptr %t65, ptr @"jump_buffer", align 8
  %t66 = call ptr @llvm.stacksave.p0()
  %t67 = getelementptr inbounds ptr, ptr @"jump_buffer", i32 2
  store ptr %t66, ptr %t67, align 8
  %t68 = call i32 @llvm.eh.sjlj.setjmp(ptr @"jump_buffer")
  %t69 = icmp eq i32 %t68, 0
  br i1 %t69, label %L9, label %L10
L9:
  %t70 = load i32, ptr @"levels", align 4
  %t71 = add nsw i32 %t70, 1
  store i32 %t71, ptr @"levels", align 4
  call void @"jump_back"()
  br label %L10
L10:
  %t72 = load i32, ptr @"levels", align 4
  %t73 = icmp eq i32 %t72, 1
  %t74 = zext i1 %t73 to i32
  %t75 = mul nsw i32 %t74, 64
  %t76 = load i32, ptr %v41, align 4
  %t77 = add nsw i32 %t76, %t75
  store i32 %t77, ptr %v41, align 4
  %t78 = insertvalue { double, double } poison, double 0x3FF8000000000000, 0
  %t79 = insertvalue { double, double } %t78, double 0.0, 1
  store { double, double } %t79, ptr %m0, align 8
  call void @"twice"(ptr sret([16 x i8]) align 8 %m1, ptr %m0)
  %t80 = getelementptr inbounds { double, double }, ptr %m1, i32 0, i32 0
  %t81 = load double, ptr %t80, align 8
  %t82 = fcmp oeq double %t81, 0x4008000000000000
  %t83 = zext i1 %t82 to i32
  %t84 = mul nsw i32 %t83, 128
  %t85 = load i32, ptr %v41, align 4
  %t86 = add nsw i32 %t85, %t84
  store i32 %t86, ptr %v41, align 4
  %t87 = load i32, ptr %v41, align 4
  ret i32 %t87
}

define internal i32 @"classify"() {
L0:
  %v33 = alloca [4 x i8], align 4
  %v34 = alloca [8 x i8], align 4
  %v35 = alloca ptr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v33, i8 0, i64 4, i1 false)
  store i32 0, ptr %v33, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v34, i8 0, i64 8, i1 false)
  store i32 0, ptr %v34, align 4
  store ptr null, ptr %v35, align 8
  %t0 = icmp eq i32 1, 1
  %t1 = icmp eq i32 8, 8
  %t2 = zext i1 %t1 to i32
  %t3 = mul nsw i32 %t2, 2
  %t4 = zext i1 %t0 to i32
  %t5 = add nsw i32 %t4, %t3
  %t6 = icmp eq i32 5, 5
  %t7 = zext i1 %t6 to i32
  %t8 = mul nsw i32 %t7, 4
  %t9 = add nsw i32 %t5, %t8
  %t10 = icmp eq i32 12, 12
  %t11 = zext i1 %t10 to i32
  %t12 = mul nsw i32 %t11, 8
  %t13 = add nsw i32 %t9, %t12
  %t14 = icmp eq i32 13, 13
  %t15 = zext i1 %t14 to i32
  %t16 = mul nsw i32 %t15, 16
  %t17 = add nsw i32 %t13, %t16
  ret i32 %t17
}

define internal i32 @"compatible"() {
L0:
  %t0 = mul nsw i32 1, 2
  %t1 = add nsw i32 1, %t0
  %t2 = mul nsw i32 1, 4
  %t3 = add nsw i32 %t1, %t2
  %t4 = icmp ne i32 0, 0
  %t5 = xor i1 %t4, true
  %t6 = zext i1 %t5 to i32
  %t7 = mul nsw i32 %t6, 8
  %t8 = add nsw i32 %t3, %t7
  %t9 = icmp ne i32 0, 0
  %t10 = xor i1 %t9, true
  %t11 = zext i1 %t10 to i32
  %t12 = mul nsw i32 %t11, 16
  %t13 = add nsw i32 %t8, %t12
  ret i32 %t13
}

define internal void @"jump_back"() {
L0:
  call void @llvm.eh.sjlj.longjmp(ptr @"jump_buffer")
  unreachable
}

define internal void @"twice"(ptr sret([16 x i8]) align 8 %ret, ptr %a0) {
L0:
  %v37 = alloca ptr, align 8
  store ptr %a0, ptr %v37, align 8
  %t0 = load ptr, ptr %v37, align 8
  %t1 = load { double, double }, ptr %t0, align 8
  %t2 = load ptr, ptr %v37, align 8
  %t3 = load { double, double }, ptr %t2, align 8
  %t4 = extractvalue { double, double } %t1, 0
  %t5 = extractvalue { double, double } %t1, 1
  %t6 = extractvalue { double, double } %t3, 0
  %t7 = extractvalue { double, double } %t3, 1
  %t8 = fadd double %t4, %t6
  %t9 = fadd double %t5, %t7
  %t10 = insertvalue { double, double } poison, double %t8, 0
  %t11 = insertvalue { double, double } %t10, double %t9, 1
  store { double, double } %t11, ptr %ret, align 8
  ret void
}

declare ptr @llvm.frameaddress.p0(i32)

declare i32 @llvm.eh.sjlj.setjmp(ptr)

declare void @llvm.eh.sjlj.longjmp(ptr)

declare ptr @llvm.stacksave.p0()

declare void @llvm.stackrestore.p0(ptr)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

declare dso_local void @"abort"()

