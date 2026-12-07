target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [4 x i8], align 4
  %v36 = alloca [32 x i8], align 1
  %v37 = alloca ptr, align 8
  %v38 = alloca ptr, align 8
  %v39 = alloca ptr, align 8
  %v40 = alloca ptr, align 8
  %v41 = alloca [64 x i8], align 1
  %v42 = alloca ptr, align 8
  %v43 = alloca ptr, align 8
  store ptr %v36, ptr %m0, align 8
  %t0 = getelementptr inbounds i8, ptr %v36, i64 32
  store ptr %t0, ptr %m1, align 8
  br label %L1
L1:
  %t1 = load ptr, ptr %m0, align 8
  %t2 = load ptr, ptr %m1, align 8
  %t3 = icmp ne ptr %t1, %t2
  br i1 %t3, label %L2, label %L4
L2:
  %t4 = load ptr, ptr %m0, align 8
  store ptr %t4, ptr %v37, align 8
  %t5 = load ptr, ptr %v37, align 8
  %t6 = trunc i32 85 to i8
  store i8 %t6, ptr %t5, align 1
  br label %L3
L3:
  %t7 = load ptr, ptr %m0, align 8
  %t8 = getelementptr inbounds i8, ptr %t7, i64 1
  store ptr %t8, ptr %m0, align 8
  br label %L1
L4:
  store i32 9, ptr %m2, align 4
  %t9 = call ptr @"??$make_array@HH@@YAPEAHPEAXH$$QEAH@Z"(ptr %v36, i32 2, ptr %m2)
  store ptr %t9, ptr %v38, align 8
  %t10 = sext i32 8 to i64
  %t11 = getelementptr inbounds i8, ptr %v36, i64 %t10
  %t12 = call ptr @"??$make_array@_J$$V@@YAPEA_JPEAXH@Z"(ptr %t11, i32 2)
  store ptr %t12, ptr %v39, align 8
  %t13 = sext i32 24 to i64
  %t14 = getelementptr inbounds i8, ptr %v36, i64 %t13
  %t15 = call ptr @"??$make_array@N$$V@@YAPEANPEAXH@Z"(ptr %t14, i32 1)
  store ptr %t15, ptr %v40, align 8
  %t16 = call ptr @"??$make_array@UP@@$$V@@YAPEAUP@@PEAXH@Z"(ptr %v41, i32 3)
  store ptr %t16, ptr %v42, align 8
  %t17 = sext i32 32 to i64
  %t18 = getelementptr inbounds i8, ptr %v41, i64 %t17
  store i32 5, ptr %m3, align 4
  store i32 7, ptr %m4, align 4
  %t19 = call ptr @"??$make_array@UP@@HH@@YAPEAUP@@PEAXH$$QEAH1@Z"(ptr %t18, i32 2, ptr %m3, ptr %m4)
  store ptr %t19, ptr %v43, align 8
  %t20 = load ptr, ptr %v38, align 8
  %t21 = sext i32 1 to i64
  %t22 = mul i64 %t21, 4
  %t23 = getelementptr inbounds i8, ptr %t20, i64 %t22
  %t24 = load i32, ptr %t23, align 4
  %t25 = load ptr, ptr %v39, align 8
  %t26 = sext i32 1 to i64
  %t27 = mul i64 %t26, 8
  %t28 = getelementptr inbounds i8, ptr %t25, i64 %t27
  %t29 = load i64, ptr %t28, align 8
  %t30 = trunc i64 %t29 to i32
  %t31 = mul nsw i32 %t30, 3
  %t32 = add nsw i32 %t24, %t31
  %t33 = load ptr, ptr %v39, align 8
  %t34 = sext i32 0 to i64
  %t35 = mul i64 %t34, 8
  %t36 = getelementptr inbounds i8, ptr %t33, i64 %t35
  %t37 = load i64, ptr %t36, align 8
  %t38 = trunc i64 %t37 to i32
  %t39 = add nsw i32 %t32, %t38
  %t40 = load ptr, ptr %v40, align 8
  %t41 = sext i32 0 to i64
  %t42 = mul i64 %t41, 8
  %t43 = getelementptr inbounds i8, ptr %t40, i64 %t42
  %t44 = load double, ptr %t43, align 8
  %t45 = fcmp oeq double %t44, 0x0000000000000000
  br i1 %t45, label %L5, label %L6
L5:
  br label %L7
L6:
  br label %L7
L7:
  %t46 = phi i32 [ 40, %L5 ], [ 0, %L6 ]
  %t47 = add nsw i32 %t39, %t46
  %t48 = load ptr, ptr %v42, align 8
  %t49 = sext i32 2 to i64
  %t50 = mul i64 %t49, 8
  %t51 = getelementptr inbounds i8, ptr %t48, i64 %t50
  %t52 = load i32, ptr %t51, align 4
  %t53 = mul nsw i32 %t52, 100
  %t54 = add nsw i32 %t47, %t53
  %t55 = load ptr, ptr %v43, align 8
  %t56 = sext i32 1 to i64
  %t57 = mul i64 %t56, 8
  %t58 = getelementptr inbounds i8, ptr %t55, i64 %t57
  %t59 = getelementptr inbounds i8, ptr %t58, i64 4
  %t60 = load i32, ptr %t59, align 4
  %t61 = mul nsw i32 %t60, 1000
  %t62 = add nsw i32 %t54, %t61
  ret i32 %t62
}

define linkonce_odr dso_local ptr @"??$make_array@HH@@YAPEAHPEAXH$$QEAH@Z"(ptr %a0, i32 %a1, ptr %a2) comdat {
L0:
  %v28 = alloca ptr, align 8
  %v29 = alloca i32, align 4
  %v45 = alloca ptr, align 8
  %v33 = alloca ptr, align 8
  %v34 = alloca i32, align 4
  store ptr %a0, ptr %v28, align 8
  store i32 %a1, ptr %v29, align 4
  store ptr %a2, ptr %v45, align 8
  %t0 = load ptr, ptr %v28, align 8
  store ptr %t0, ptr %v33, align 8
  store i32 0, ptr %v34, align 4
  br label %L1
L1:
  %t1 = load i32, ptr %v34, align 4
  %t2 = load i32, ptr %v29, align 4
  %t3 = icmp slt i32 %t1, %t2
  br i1 %t3, label %L2, label %L4
L2:
  %t4 = load ptr, ptr %v33, align 8
  %t5 = load i32, ptr %v34, align 4
  %t6 = sext i32 %t5 to i64
  %t7 = mul i64 %t6, 4
  %t8 = getelementptr inbounds i8, ptr %t4, i64 %t7
  %t9 = load ptr, ptr %v45, align 8
  %t10 = call ptr @"??$fwd@H@@YA$$QEAHAEAH@Z"(ptr %t9)
  %t11 = load i32, ptr %t10, align 4
  store i32 %t11, ptr %t8, align 4
  br label %L3
L3:
  %t12 = load i32, ptr %v34, align 4
  %t13 = add nsw i32 %t12, 1
  store i32 %t13, ptr %v34, align 4
  br label %L1
L4:
  %t14 = load ptr, ptr %v33, align 8
  ret ptr %t14
}

$"??$make_array@HH@@YAPEAHPEAXH$$QEAH@Z" = comdat any

define linkonce_odr dso_local ptr @"??$make_array@_J$$V@@YAPEA_JPEAXH@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v28 = alloca ptr, align 8
  %v29 = alloca i32, align 4
  %v33 = alloca ptr, align 8
  %v34 = alloca i32, align 4
  store ptr %a0, ptr %v28, align 8
  store i32 %a1, ptr %v29, align 4
  %t0 = load ptr, ptr %v28, align 8
  store ptr %t0, ptr %v33, align 8
  store i32 0, ptr %v34, align 4
  br label %L1
L1:
  %t1 = load i32, ptr %v34, align 4
  %t2 = load i32, ptr %v29, align 4
  %t3 = icmp slt i32 %t1, %t2
  br i1 %t3, label %L2, label %L4
L2:
  %t4 = load ptr, ptr %v33, align 8
  %t5 = load i32, ptr %v34, align 4
  %t6 = sext i32 %t5 to i64
  %t7 = mul i64 %t6, 8
  %t8 = getelementptr inbounds i8, ptr %t4, i64 %t7
  store i64 0, ptr %t8, align 8
  br label %L3
L3:
  %t9 = load i32, ptr %v34, align 4
  %t10 = add nsw i32 %t9, 1
  store i32 %t10, ptr %v34, align 4
  br label %L1
L4:
  %t11 = load ptr, ptr %v33, align 8
  ret ptr %t11
}

$"??$make_array@_J$$V@@YAPEA_JPEAXH@Z" = comdat any

define linkonce_odr dso_local ptr @"??$make_array@N$$V@@YAPEANPEAXH@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v28 = alloca ptr, align 8
  %v29 = alloca i32, align 4
  %v33 = alloca ptr, align 8
  %v34 = alloca i32, align 4
  store ptr %a0, ptr %v28, align 8
  store i32 %a1, ptr %v29, align 4
  %t0 = load ptr, ptr %v28, align 8
  store ptr %t0, ptr %v33, align 8
  store i32 0, ptr %v34, align 4
  br label %L1
L1:
  %t1 = load i32, ptr %v34, align 4
  %t2 = load i32, ptr %v29, align 4
  %t3 = icmp slt i32 %t1, %t2
  br i1 %t3, label %L2, label %L4
L2:
  %t4 = load ptr, ptr %v33, align 8
  %t5 = load i32, ptr %v34, align 4
  %t6 = sext i32 %t5 to i64
  %t7 = mul i64 %t6, 8
  %t8 = getelementptr inbounds i8, ptr %t4, i64 %t7
  store double 0.0, ptr %t8, align 8
  br label %L3
L3:
  %t9 = load i32, ptr %v34, align 4
  %t10 = add nsw i32 %t9, 1
  store i32 %t10, ptr %v34, align 4
  br label %L1
L4:
  %t11 = load ptr, ptr %v33, align 8
  ret ptr %t11
}

$"??$make_array@N$$V@@YAPEANPEAXH@Z" = comdat any

define linkonce_odr dso_local ptr @"??$make_array@UP@@$$V@@YAPEAUP@@PEAXH@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v28 = alloca ptr, align 8
  %v29 = alloca i32, align 4
  %v33 = alloca ptr, align 8
  %v34 = alloca i32, align 4
  store ptr %a0, ptr %v28, align 8
  store i32 %a1, ptr %v29, align 4
  %t0 = load ptr, ptr %v28, align 8
  store ptr %t0, ptr %v33, align 8
  store i32 0, ptr %v34, align 4
  br label %L1
L1:
  %t1 = load i32, ptr %v34, align 4
  %t2 = load i32, ptr %v29, align 4
  %t3 = icmp slt i32 %t1, %t2
  br i1 %t3, label %L2, label %L4
L2:
  %t4 = load ptr, ptr %v33, align 8
  %t5 = load i32, ptr %v34, align 4
  %t6 = sext i32 %t5 to i64
  %t7 = mul i64 %t6, 8
  %t8 = getelementptr inbounds i8, ptr %t4, i64 %t7
  %t9 = call ptr @"??0P@@QEAA@XZ"(ptr %t8)
  br label %L3
L3:
  %t10 = load i32, ptr %v34, align 4
  %t11 = add nsw i32 %t10, 1
  store i32 %t11, ptr %v34, align 4
  br label %L1
L4:
  %t12 = load ptr, ptr %v33, align 8
  ret ptr %t12
}

$"??$make_array@UP@@$$V@@YAPEAUP@@PEAXH@Z" = comdat any

define linkonce_odr dso_local ptr @"??$make_array@UP@@HH@@YAPEAUP@@PEAXH$$QEAH1@Z"(ptr %a0, i32 %a1, ptr %a2, ptr %a3) comdat {
L0:
  %v28 = alloca ptr, align 8
  %v29 = alloca i32, align 4
  %v45 = alloca ptr, align 8
  %v46 = alloca ptr, align 8
  %v33 = alloca ptr, align 8
  %v34 = alloca i32, align 4
  store ptr %a0, ptr %v28, align 8
  store i32 %a1, ptr %v29, align 4
  store ptr %a2, ptr %v45, align 8
  store ptr %a3, ptr %v46, align 8
  %t0 = load ptr, ptr %v28, align 8
  store ptr %t0, ptr %v33, align 8
  store i32 0, ptr %v34, align 4
  br label %L1
L1:
  %t1 = load i32, ptr %v34, align 4
  %t2 = load i32, ptr %v29, align 4
  %t3 = icmp slt i32 %t1, %t2
  br i1 %t3, label %L2, label %L4
L2:
  %t4 = load ptr, ptr %v33, align 8
  %t5 = load i32, ptr %v34, align 4
  %t6 = sext i32 %t5 to i64
  %t7 = mul i64 %t6, 8
  %t8 = getelementptr inbounds i8, ptr %t4, i64 %t7
  %t9 = load ptr, ptr %v45, align 8
  %t10 = call ptr @"??$fwd@H@@YA$$QEAHAEAH@Z"(ptr %t9)
  %t11 = load i32, ptr %t10, align 4
  %t12 = load ptr, ptr %v46, align 8
  %t13 = call ptr @"??$fwd@H@@YA$$QEAHAEAH@Z"(ptr %t12)
  %t14 = load i32, ptr %t13, align 4
  %t15 = call ptr @"??0P@@QEAA@HH@Z"(ptr %t8, i32 %t11, i32 %t14)
  br label %L3
L3:
  %t16 = load i32, ptr %v34, align 4
  %t17 = add nsw i32 %t16, 1
  store i32 %t17, ptr %v34, align 4
  br label %L1
L4:
  %t18 = load ptr, ptr %v33, align 8
  ret ptr %t18
}

$"??$make_array@UP@@HH@@YAPEAUP@@PEAXH$$QEAH1@Z" = comdat any

define linkonce_odr dso_local ptr @"??$fwd@H@@YA$$QEAHAEAH@Z"(ptr %a0) comdat {
L0:
  %v15 = alloca ptr, align 8
  store ptr %a0, ptr %v15, align 8
  %t0 = load ptr, ptr %v15, align 8
  ret ptr %t0
}

$"??$fwd@H@@YA$$QEAHAEAH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0P@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 2, ptr %t2, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0P@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0P@@QEAA@HH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v23 = alloca i32, align 4
  %v24 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v23, align 4
  store i32 %a1, ptr %v24, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v23, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  %t4 = load i32, ptr %v24, align 4
  store i32 %t4, ptr %t3, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0P@@QEAA@HH@Z" = comdat any

