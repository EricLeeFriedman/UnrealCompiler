target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?sum@@YAHPEBHH@Z"(ptr %a0, i32 %a1) {
L0:
  %v11 = alloca ptr, align 8
  %v12 = alloca i32, align 4
  %v14 = alloca i32, align 4
  %v15 = alloca i32, align 4
  store ptr %a0, ptr %v11, align 8
  store i32 %a1, ptr %v12, align 4
  store i32 0, ptr %v14, align 4
  store i32 0, ptr %v15, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v15, align 4
  %t1 = load i32, ptr %v12, align 4
  %t2 = icmp slt i32 %t0, %t1
  br i1 %t2, label %L2, label %L4
L2:
  %t3 = load ptr, ptr %v11, align 8
  %t4 = load i32, ptr %v15, align 4
  %t5 = sext i32 %t4 to i64
  %t6 = mul i64 %t5, 4
  %t7 = getelementptr inbounds i8, ptr %t3, i64 %t6
  %t8 = load i32, ptr %t7, align 4
  %t9 = load i32, ptr %v14, align 4
  %t10 = add nsw i32 %t9, %t8
  store i32 %t10, ptr %v14, align 4
  br label %L3
L3:
  %t11 = load i32, ptr %v15, align 4
  %t12 = add nsw i32 %t11, 1
  store i32 %t12, ptr %v15, align 4
  br label %L1
L4:
  %t13 = load i32, ptr %v14, align 4
  ret i32 %t13
}

define dso_local void @"?fill@@YAXPEAHHH@Z"(ptr %a0, i32 %a1, i32 %a2) {
L0:
  %v16 = alloca ptr, align 8
  %v17 = alloca i32, align 4
  %v18 = alloca i32, align 4
  store ptr %a0, ptr %v16, align 8
  store i32 %a1, ptr %v17, align 4
  store i32 %a2, ptr %v18, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v17, align 4
  %t1 = add nsw i32 %t0, -1
  store i32 %t1, ptr %v17, align 4
  %t2 = icmp sgt i32 %t0, 0
  br i1 %t2, label %L2, label %L3
L2:
  %t3 = load i32, ptr %v18, align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr %v18, align 4
  %t5 = load ptr, ptr %v16, align 8
  %t6 = mul i64 1, 4
  %t7 = getelementptr inbounds i8, ptr %t5, i64 %t6
  store ptr %t7, ptr %v16, align 8
  store i32 %t3, ptr %t5, align 4
  br label %L1
L3:
  ret void
}

define dso_local i32 @"?walk@@YAHH@Z"(i32 %a0) {
L0:
  %v20 = alloca i32, align 4
  %v22 = alloca [10 x i32], align 4
  %v23 = alloca i32, align 4
  %v24 = alloca ptr, align 8
  %v25 = alloca ptr, align 8
  store i32 %a0, ptr %v20, align 4
  store i32 0, ptr %v23, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v23, align 4
  %t1 = icmp slt i32 %t0, 10
  br i1 %t1, label %L2, label %L4
L2:
  %t2 = load i32, ptr %v23, align 4
  %t3 = load i32, ptr %v20, align 4
  %t4 = mul nsw i32 %t2, %t3
  %t5 = load i32, ptr %v23, align 4
  %t6 = sext i32 %t5 to i64
  %t7 = mul i64 %t6, 4
  %t8 = getelementptr inbounds i8, ptr %v22, i64 %t7
  store i32 %t4, ptr %t8, align 4
  br label %L3
L3:
  %t9 = load i32, ptr %v23, align 4
  %t10 = add nsw i32 %t9, 1
  store i32 %t10, ptr %v23, align 4
  br label %L1
L4:
  %t11 = sext i32 2 to i64
  %t12 = mul i64 %t11, 4
  %t13 = getelementptr inbounds i8, ptr %v22, i64 %t12
  store ptr %t13, ptr %v24, align 8
  %t14 = load ptr, ptr %v24, align 8
  %t15 = load i32, ptr %t14, align 4
  %t16 = load ptr, ptr %v24, align 8
  %t17 = sext i32 1 to i64
  %t18 = mul i64 %t17, 4
  %t19 = getelementptr inbounds i8, ptr %t16, i64 %t18
  %t20 = load i32, ptr %t19, align 4
  %t21 = add nsw i32 %t20, %t15
  store i32 %t21, ptr %t19, align 4
  %t22 = load ptr, ptr %v24, align 8
  %t23 = mul i64 1, 4
  %t24 = getelementptr inbounds i8, ptr %t22, i64 %t23
  store ptr %t24, ptr %v24, align 8
  %t25 = sext i32 9 to i64
  %t26 = mul i64 %t25, 4
  %t27 = getelementptr inbounds i8, ptr %v22, i64 %t26
  store ptr %t27, ptr %v25, align 8
  %t28 = load ptr, ptr %v24, align 8
  %t29 = sext i32 0 to i64
  %t30 = mul i64 %t29, 4
  %t31 = getelementptr inbounds i8, ptr %t28, i64 %t30
  %t32 = load i32, ptr %t31, align 4
  %t33 = sext i32 9 to i64
  %t34 = mul i64 %t33, 4
  %t35 = getelementptr inbounds i8, ptr %v22, i64 %t34
  %t36 = load i32, ptr %t35, align 4
  %t37 = add nsw i32 %t32, %t36
  %t38 = load ptr, ptr %v25, align 8
  %t39 = load ptr, ptr %v24, align 8
  %t40 = ptrtoint ptr %t38 to i64
  %t41 = ptrtoint ptr %t39 to i64
  %t42 = sub i64 %t40, %t41
  %t43 = sdiv exact i64 %t42, 4
  %t44 = trunc i64 %t43 to i32
  %t45 = add nsw i32 %t37, %t44
  %t46 = trunc i64 40 to i32
  %t47 = add nsw i32 %t45, %t46
  %t48 = load ptr, ptr %v24, align 8
  %t49 = load ptr, ptr %v25, align 8
  %t50 = icmp ult ptr %t48, %t49
  %t51 = zext i1 %t50 to i32
  %t52 = add nsw i32 %t47, %t51
  %t53 = load ptr, ptr %v24, align 8
  %t54 = sext i32 3 to i64
  %t55 = mul i64 %t54, 4
  %t56 = getelementptr inbounds i8, ptr %v22, i64 %t55
  %t57 = icmp eq ptr %t53, %t56
  %t58 = zext i1 %t57 to i32
  %t59 = add nsw i32 %t52, %t58
  %t60 = sext i32 2 to i64
  %t61 = mul i64 %t60, 4
  %t62 = getelementptr inbounds i8, ptr %v22, i64 %t61
  %t63 = load i32, ptr %t62, align 4
  %t64 = add nsw i32 %t59, %t63
  ret i32 %t64
}

define dso_local i32 @"?grid@@YAHXZ"() {
L0:
  %v27 = alloca [3 x [4 x i32]], align 4
  %v28 = alloca i32, align 4
  %v29 = alloca i32, align 4
  %v30 = alloca ptr, align 8
  store i32 0, ptr %v28, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v28, align 4
  %t1 = icmp slt i32 %t0, 3
  br i1 %t1, label %L2, label %L4
L2:
  store i32 0, ptr %v29, align 4
  br label %L5
L5:
  %t2 = load i32, ptr %v29, align 4
  %t3 = icmp slt i32 %t2, 4
  br i1 %t3, label %L6, label %L8
L6:
  %t4 = load i32, ptr %v28, align 4
  %t5 = mul nsw i32 %t4, 10
  %t6 = load i32, ptr %v29, align 4
  %t7 = add nsw i32 %t5, %t6
  %t8 = load i32, ptr %v28, align 4
  %t9 = sext i32 %t8 to i64
  %t10 = mul i64 %t9, 16
  %t11 = getelementptr inbounds i8, ptr %v27, i64 %t10
  %t12 = load i32, ptr %v29, align 4
  %t13 = sext i32 %t12 to i64
  %t14 = mul i64 %t13, 4
  %t15 = getelementptr inbounds i8, ptr %t11, i64 %t14
  store i32 %t7, ptr %t15, align 4
  br label %L7
L7:
  %t16 = load i32, ptr %v29, align 4
  %t17 = add nsw i32 %t16, 1
  store i32 %t17, ptr %v29, align 4
  br label %L5
L8:
  br label %L3
L3:
  %t18 = load i32, ptr %v28, align 4
  %t19 = add nsw i32 %t18, 1
  store i32 %t19, ptr %v28, align 4
  br label %L1
L4:
  %t20 = sext i32 2 to i64
  %t21 = mul i64 %t20, 16
  %t22 = getelementptr inbounds i8, ptr %v27, i64 %t21
  store ptr %t22, ptr %v30, align 8
  %t23 = sext i32 1 to i64
  %t24 = mul i64 %t23, 16
  %t25 = getelementptr inbounds i8, ptr %v27, i64 %t24
  %t26 = sext i32 2 to i64
  %t27 = mul i64 %t26, 4
  %t28 = getelementptr inbounds i8, ptr %t25, i64 %t27
  %t29 = load i32, ptr %t28, align 4
  %t30 = load ptr, ptr %v30, align 8
  %t31 = sext i32 3 to i64
  %t32 = mul i64 %t31, 4
  %t33 = getelementptr inbounds i8, ptr %t30, i64 %t32
  %t34 = load i32, ptr %t33, align 4
  %t35 = add nsw i32 %t29, %t34
  %t36 = sext i32 1 to i64
  %t37 = mul i64 %t36, 16
  %t38 = getelementptr inbounds i8, ptr %v27, i64 %t37
  %t39 = sext i32 1 to i64
  %t40 = mul i64 %t39, 4
  %t41 = getelementptr inbounds i8, ptr %t38, i64 %t40
  %t42 = load i32, ptr %t41, align 4
  %t43 = add nsw i32 %t35, %t42
  ret i32 %t43
}

define dso_local i64 @"?bytes@@YA_JXZ"() {
L0:
  %v32 = alloca [5 x i8], align 1
  %v33 = alloca [2 x i64], align 8
  %v34 = alloca ptr, align 8
  %t0 = sext i32 0 to i64
  %t1 = getelementptr inbounds i8, ptr %v32, i64 %t0
  store i8 97, ptr %t1, align 1
  %t2 = sext i32 4 to i64
  %t3 = getelementptr inbounds i8, ptr %v32, i64 %t2
  store i8 101, ptr %t3, align 1
  %t4 = sext i32 1 to i64
  %t5 = mul i64 %t4, 8
  %t6 = getelementptr inbounds i8, ptr %v33, i64 %t5
  %t7 = sext i32 7 to i64
  store i64 %t7, ptr %t6, align 8
  %t8 = sext i32 4 to i64
  %t9 = getelementptr inbounds i8, ptr %v32, i64 %t8
  store ptr %t9, ptr %v34, align 8
  %t10 = load ptr, ptr %v34, align 8
  %t11 = load i8, ptr %t10, align 1
  %t12 = sext i32 0 to i64
  %t13 = getelementptr inbounds i8, ptr %v32, i64 %t12
  %t14 = load i8, ptr %t13, align 1
  %t15 = sext i8 %t11 to i32
  %t16 = sext i8 %t14 to i32
  %t17 = sub nsw i32 %t15, %t16
  %t18 = sext i32 1 to i64
  %t19 = mul i64 %t18, 8
  %t20 = getelementptr inbounds i8, ptr %v33, i64 %t19
  %t21 = load i64, ptr %t20, align 8
  %t22 = sext i32 %t17 to i64
  %t23 = add nsw i64 %t22, %t21
  %t24 = load ptr, ptr %v34, align 8
  %t25 = ptrtoint ptr %t24 to i64
  %t26 = ptrtoint ptr %v32 to i64
  %t27 = sub i64 %t25, %t26
  %t28 = add nsw i64 %t23, %t27
  ret i64 %t28
}

define dso_local void @"?swap@@YAXPEAH0@Z"(ptr %a0, ptr %a1) {
L0:
  %v35 = alloca ptr, align 8
  %v36 = alloca ptr, align 8
  %v38 = alloca i32, align 4
  store ptr %a0, ptr %v35, align 8
  store ptr %a1, ptr %v36, align 8
  %t0 = load ptr, ptr %v35, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %v38, align 4
  %t2 = load ptr, ptr %v36, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = load ptr, ptr %v35, align 8
  store i32 %t3, ptr %t4, align 4
  %t5 = load i32, ptr %v38, align 4
  %t6 = load ptr, ptr %v36, align 8
  store i32 %t5, ptr %t6, align 4
  ret void
}

define dso_local i32 @"?pp@@YAHPEAPEAH@Z"(ptr %a0) {
L0:
  %v39 = alloca ptr, align 8
  store ptr %a0, ptr %v39, align 8
  %t0 = load ptr, ptr %v39, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t2, 5
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %v39, align 8
  %t5 = load ptr, ptr %t4, align 8
  %t6 = load i32, ptr %t5, align 4
  ret i32 %t6
}

define dso_local i32 @"?lists@@YAHXZ"() {
L0:
  %v42 = alloca [5 x i32], align 4
  %v43 = alloca [2 x [3 x i32]], align 4
  %v44 = alloca [4 x i8], align 1
  %v45 = alloca [2 x double], align 8
  %v46 = alloca [3 x i32], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v42, i8 0, i64 20, i1 false)
  store i32 1, ptr %v42, align 4
  %t0 = getelementptr inbounds i8, ptr %v42, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v42, i64 8
  store i32 3, ptr %t1, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v43, i8 0, i64 24, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v43, i8 0, i64 12, i1 false)
  store i32 1, ptr %v43, align 4
  %t2 = getelementptr inbounds i8, ptr %v43, i64 4
  store i32 2, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %v43, i64 8
  store i32 3, ptr %t3, align 4
  %t4 = getelementptr inbounds i8, ptr %v43, i64 12
  call void @llvm.memset.p0.i64(ptr align 4 %t4, i8 0, i64 12, i1 false)
  store i32 4, ptr %t4, align 4
  call void @llvm.memset.p0.i64(ptr align 1 %v44, i8 0, i64 4, i1 false)
  store i8 120, ptr %v44, align 1
  call void @llvm.memset.p0.i64(ptr align 8 %v45, i8 0, i64 16, i1 false)
  store double 0x3FF8000000000000, ptr %v45, align 8
  %t5 = getelementptr inbounds i8, ptr %v45, i64 8
  %t6 = sitofp i32 2 to double
  store double %t6, ptr %t5, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v46, i8 0, i64 12, i1 false)
  %t7 = sext i32 2 to i64
  %t8 = mul i64 %t7, 4
  %t9 = getelementptr inbounds i8, ptr %v42, i64 %t8
  %t10 = load i32, ptr %t9, align 4
  %t11 = sext i32 4 to i64
  %t12 = mul i64 %t11, 4
  %t13 = getelementptr inbounds i8, ptr %v42, i64 %t12
  %t14 = load i32, ptr %t13, align 4
  %t15 = add nsw i32 %t10, %t14
  %t16 = sext i32 0 to i64
  %t17 = mul i64 %t16, 12
  %t18 = getelementptr inbounds i8, ptr %v43, i64 %t17
  %t19 = sext i32 2 to i64
  %t20 = mul i64 %t19, 4
  %t21 = getelementptr inbounds i8, ptr %t18, i64 %t20
  %t22 = load i32, ptr %t21, align 4
  %t23 = add nsw i32 %t15, %t22
  %t24 = sext i32 1 to i64
  %t25 = mul i64 %t24, 12
  %t26 = getelementptr inbounds i8, ptr %v43, i64 %t25
  %t27 = sext i32 0 to i64
  %t28 = mul i64 %t27, 4
  %t29 = getelementptr inbounds i8, ptr %t26, i64 %t28
  %t30 = load i32, ptr %t29, align 4
  %t31 = add nsw i32 %t23, %t30
  %t32 = sext i32 1 to i64
  %t33 = mul i64 %t32, 12
  %t34 = getelementptr inbounds i8, ptr %v43, i64 %t33
  %t35 = sext i32 2 to i64
  %t36 = mul i64 %t35, 4
  %t37 = getelementptr inbounds i8, ptr %t34, i64 %t36
  %t38 = load i32, ptr %t37, align 4
  %t39 = add nsw i32 %t31, %t38
  %t40 = sext i32 0 to i64
  %t41 = getelementptr inbounds i8, ptr %v44, i64 %t40
  %t42 = load i8, ptr %t41, align 1
  %t43 = sext i8 %t42 to i32
  %t44 = add nsw i32 %t39, %t43
  %t45 = sext i32 3 to i64
  %t46 = getelementptr inbounds i8, ptr %v44, i64 %t45
  %t47 = load i8, ptr %t46, align 1
  %t48 = sext i8 %t47 to i32
  %t49 = add nsw i32 %t44, %t48
  %t50 = sext i32 0 to i64
  %t51 = mul i64 %t50, 8
  %t52 = getelementptr inbounds i8, ptr %v45, i64 %t51
  %t53 = load double, ptr %t52, align 8
  %t54 = sext i32 1 to i64
  %t55 = mul i64 %t54, 8
  %t56 = getelementptr inbounds i8, ptr %v45, i64 %t55
  %t57 = load double, ptr %t56, align 8
  %t58 = fadd double %t53, %t57
  %t59 = fptosi double %t58 to i32
  %t60 = add nsw i32 %t49, %t59
  %t61 = sext i32 1 to i64
  %t62 = mul i64 %t61, 4
  %t63 = getelementptr inbounds i8, ptr %v46, i64 %t62
  %t64 = load i32, ptr %t63, align 4
  %t65 = add nsw i32 %t60, %t64
  ret i32 %t65
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v48 = alloca [6 x i32], align 4
  %v49 = alloca i32, align 4
  %v50 = alloca i32, align 4
  %v51 = alloca ptr, align 8
  call void @"?fill@@YAXPEAHHH@Z"(ptr %v48, i32 6, i32 10)
  store i32 1, ptr %v49, align 4
  store i32 2, ptr %v50, align 4
  call void @"?swap@@YAXPEAH0@Z"(ptr %v49, ptr %v50)
  store ptr %v49, ptr %v51, align 8
  %t0 = call i32 @"?sum@@YAHPEBHH@Z"(ptr %v48, i32 6)
  %t1 = call i32 @"?walk@@YAHH@Z"(i32 3)
  %t2 = add nsw i32 %t0, %t1
  %t3 = call i32 @"?grid@@YAHXZ"()
  %t4 = add nsw i32 %t2, %t3
  %t5 = call i64 @"?bytes@@YA_JXZ"()
  %t6 = trunc i64 %t5 to i32
  %t7 = add nsw i32 %t4, %t6
  %t8 = load i32, ptr %v49, align 4
  %t9 = mul nsw i32 %t8, 10
  %t10 = add nsw i32 %t7, %t9
  %t11 = load i32, ptr %v50, align 4
  %t12 = add nsw i32 %t10, %t11
  %t13 = call i32 @"?pp@@YAHPEAPEAH@Z"(ptr %v51)
  %t14 = add nsw i32 %t12, %t13
  %t15 = call i32 @"?lists@@YAHXZ"()
  %t16 = add nsw i32 %t14, %t15
  ret i32 %t16
}

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

