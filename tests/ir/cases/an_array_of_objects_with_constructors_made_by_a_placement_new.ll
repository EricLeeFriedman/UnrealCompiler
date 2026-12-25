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
  %t1 = call ptr @"??_U@YAPEAX_KAEAUStack@@@Z"(i64 36, ptr %v33)
  store i64 0, ptr %m0, align 8
  br label %L1
L1:
  %t2 = load i64, ptr %m0, align 8
  %t3 = icmp ult i64 %t2, 3
  br i1 %t3, label %L2, label %L3
L2:
  %t4 = getelementptr inbounds [12 x i8], ptr %t1, i64 %t2
  %t5 = call ptr @"??0V@@QEAA@XZ"(ptr %t4)
  %t6 = add i64 %t2, 1
  store i64 %t6, ptr %m0, align 8
  br label %L1
L3:
  store ptr %t1, ptr %v34, align 8
  %t7 = sext i32 2 to i64
  %t8 = call ptr @"??_U@YAPEAX_KAEAUStack@@@Z"(i64 16, ptr %v33)
  store i64 0, ptr %m1, align 8
  br label %L4
L4:
  %t9 = load i64, ptr %m1, align 8
  %t10 = icmp ult i64 %t9, 2
  br i1 %t10, label %L5, label %L6
L5:
  %t11 = getelementptr inbounds [8 x i8], ptr %t8, i64 %t9
  store i32 7, ptr %t11, align 4
  %t12 = add i64 %t9, 1
  store i64 %t12, ptr %m1, align 8
  br label %L4
L6:
  store ptr %t8, ptr %v35, align 8
  %t13 = sext i32 2 to i64
  store i64 0, ptr %m2, align 8
  br label %L7
L7:
  %t14 = load i64, ptr %m2, align 8
  %t15 = icmp ult i64 %t14, 2
  br i1 %t15, label %L8, label %L9
L8:
  %t16 = getelementptr inbounds [8 x i8], ptr %v36, i64 %t14
  store i32 7, ptr %t16, align 4
  %t17 = add i64 %t14, 1
  store i64 %t17, ptr %m2, align 8
  br label %L7
L9:
  store ptr %v36, ptr %v37, align 8
  %t18 = load ptr, ptr %v34, align 8
  %t19 = sext i32 2 to i64
  %t20 = mul i64 %t19, 12
  %t21 = getelementptr inbounds i8, ptr %t18, i64 %t20
  %t22 = getelementptr inbounds i8, ptr %t21, i64 8
  %t23 = load float, ptr %t22, align 4
  %t24 = load ptr, ptr %v34, align 8
  %t25 = sext i32 0 to i64
  %t26 = mul i64 %t25, 12
  %t27 = getelementptr inbounds i8, ptr %t24, i64 %t26
  %t28 = load float, ptr %t27, align 4
  %t29 = fadd float %t23, %t28
  %t30 = fptosi float %t29 to i32
  %t31 = load ptr, ptr %v35, align 8
  %t32 = sext i32 1 to i64
  %t33 = mul i64 %t32, 8
  %t34 = getelementptr inbounds i8, ptr %t31, i64 %t33
  %t35 = load i32, ptr %t34, align 4
  %t36 = add nsw i32 %t30, %t35
  %t37 = load ptr, ptr %v37, align 8
  %t38 = sext i32 1 to i64
  %t39 = mul i64 %t38, 8
  %t40 = getelementptr inbounds i8, ptr %t37, i64 %t39
  %t41 = load i32, ptr %t40, align 4
  %t42 = add nsw i32 %t36, %t41
  %t43 = getelementptr inbounds i8, ptr %v33, i64 256
  %t44 = load i32, ptr %t43, align 4
  %t45 = add nsw i32 %t42, %t44
  ret i32 %t45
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

