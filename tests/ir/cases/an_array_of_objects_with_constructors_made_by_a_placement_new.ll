target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local ptr @"??_U@YAPEAX_KAEAUStack@@@Z"(i64 %a0, ptr %a1) {
L0:
  %v15 = alloca i64, align 8
  %v16 = alloca ptr, align 8
  %v18 = alloca ptr, align 8
  store i64 %a0, ptr %v15, align 8
  store ptr %a1, ptr %v16, align 8
  %t0 = load ptr, ptr %v16, align 8
  %t1 = load ptr, ptr %v16, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 256
  %t3 = load i32, ptr %t2, align 4
  %t4 = sext i32 %t3 to i64
  %t5 = getelementptr inbounds i8, ptr %t0, i64 %t4
  store ptr %t5, ptr %v18, align 8
  %t6 = load i64, ptr %v15, align 8
  %t7 = trunc i64 %t6 to i32
  %t8 = load ptr, ptr %v16, align 8
  %t9 = getelementptr inbounds i8, ptr %t8, i64 256
  %t10 = load i32, ptr %t9, align 4
  %t11 = add nsw i32 %t10, %t7
  store i32 %t11, ptr %t9, align 4
  %t12 = load ptr, ptr %v18, align 8
  ret ptr %t12
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %v33 = alloca [260 x i8], align 4
  %v34 = alloca ptr, align 8
  %v35 = alloca ptr, align 8
  %v36 = alloca [64 x i8], align 8
  %v37 = alloca ptr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v33, i8 0, i64 260, i1 false)
  %t0 = sext i32 3 to i64
  %t1 = mul i64 %t0, 12
  %t2 = call ptr @"??_U@YAPEAX_KAEAUStack@@@Z"(i64 %t1, ptr %v33)
  store i64 0, ptr %m0, align 8
  br label %L1
L1:
  %t3 = load i64, ptr %m0, align 8
  %t4 = icmp ult i64 %t3, %t0
  br i1 %t4, label %L2, label %L3
L2:
  %t5 = getelementptr inbounds [12 x i8], ptr %t2, i64 %t3
  %t6 = call ptr @"??0V@@QEAA@XZ"(ptr %t5)
  %t7 = add i64 %t3, 1
  store i64 %t7, ptr %m0, align 8
  br label %L1
L3:
  store ptr %t2, ptr %v34, align 8
  %t8 = sext i32 2 to i64
  %t9 = mul i64 %t8, 8
  %t10 = call ptr @"??_U@YAPEAX_KAEAUStack@@@Z"(i64 %t9, ptr %v33)
  store i64 0, ptr %m1, align 8
  br label %L4
L4:
  %t11 = load i64, ptr %m1, align 8
  %t12 = icmp ult i64 %t11, %t8
  br i1 %t12, label %L5, label %L6
L5:
  %t13 = getelementptr inbounds [8 x i8], ptr %t10, i64 %t11
  store i32 7, ptr %t13, align 4
  %t14 = add i64 %t11, 1
  store i64 %t14, ptr %m1, align 8
  br label %L4
L6:
  store ptr %t10, ptr %v35, align 8
  %t15 = sext i32 2 to i64
  store i64 0, ptr %m2, align 8
  br label %L7
L7:
  %t16 = load i64, ptr %m2, align 8
  %t17 = icmp ult i64 %t16, %t15
  br i1 %t17, label %L8, label %L9
L8:
  %t18 = getelementptr inbounds [8 x i8], ptr %v36, i64 %t16
  store i32 7, ptr %t18, align 4
  %t19 = add i64 %t16, 1
  store i64 %t19, ptr %m2, align 8
  br label %L7
L9:
  store ptr %v36, ptr %v37, align 8
  %t20 = load ptr, ptr %v34, align 8
  %t21 = sext i32 2 to i64
  %t22 = mul i64 %t21, 12
  %t23 = getelementptr inbounds i8, ptr %t20, i64 %t22
  %t24 = getelementptr inbounds i8, ptr %t23, i64 8
  %t25 = load float, ptr %t24, align 4
  %t26 = load ptr, ptr %v34, align 8
  %t27 = sext i32 0 to i64
  %t28 = mul i64 %t27, 12
  %t29 = getelementptr inbounds i8, ptr %t26, i64 %t28
  %t30 = load float, ptr %t29, align 4
  %t31 = fadd float %t25, %t30
  %t32 = fptosi float %t31 to i32
  %t33 = load ptr, ptr %v35, align 8
  %t34 = sext i32 1 to i64
  %t35 = mul i64 %t34, 8
  %t36 = getelementptr inbounds i8, ptr %t33, i64 %t35
  %t37 = load i32, ptr %t36, align 4
  %t38 = add nsw i32 %t32, %t37
  %t39 = load ptr, ptr %v37, align 8
  %t40 = sext i32 1 to i64
  %t41 = mul i64 %t40, 8
  %t42 = getelementptr inbounds i8, ptr %t39, i64 %t41
  %t43 = load i32, ptr %t42, align 4
  %t44 = add nsw i32 %t38, %t43
  %t45 = getelementptr inbounds i8, ptr %v33, i64 256
  %t46 = load i32, ptr %t45, align 4
  %t47 = add nsw i32 %t44, %t46
  ret i32 %t47
}

define linkonce_odr dso_local ptr @"??0V@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = sitofp i32 1 to float
  store float %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  %t4 = sitofp i32 2 to float
  store float %t4, ptr %t3, align 4
  %t5 = getelementptr inbounds i8, ptr %t1, i64 8
  %t6 = sitofp i32 3 to float
  store float %t6, ptr %t5, align 4
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0V@@QEAA@XZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

