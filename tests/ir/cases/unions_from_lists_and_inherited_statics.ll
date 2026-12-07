target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local float @"?logf_@@YAMM@Z"(float %a0) {
L0:
  %v11 = alloca float, align 4
  store float %a0, ptr %v11, align 4
  %t0 = load float, ptr %v11, align 4
  %t1 = fmul float %t0, 0x3FE0000000000000
  ret float %t1
}

define dso_local double @"?log_@@YANN@Z"(double %a0) {
L0:
  %v13 = alloca double, align 8
  store double %a0, ptr %v13, align 8
  %t0 = load double, ptr %v13, align 8
  %t1 = fmul double %t0, 0x3FD0000000000000
  ret double %t1
}

define dso_local i32 @"?bits_of@@YAIM@Z"(float %a0) {
L0:
  %v61 = alloca float, align 4
  %v63 = alloca [4 x i8], align 4
  store float %a0, ptr %v61, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v63, i8 0, i64 4, i1 false)
  %t0 = load float, ptr %v61, align 4
  store float %t0, ptr %v63, align 4
  %t1 = load i32, ptr %v63, align 4
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v65 = alloca [3 x i16], align 2
  %v66 = alloca [1 x i8], align 1
  call void @llvm.memset.p0.i64(ptr align 2 %v65, i8 0, i64 6, i1 false)
  %t0 = trunc i32 15360 to i16
  store i16 %t0, ptr %v65, align 2
  %t1 = getelementptr inbounds i8, ptr %v65, i64 2
  %t2 = trunc i32 49152 to i16
  store i16 %t2, ptr %t1, align 2
  %t3 = getelementptr inbounds i8, ptr %v65, i64 4
  %t4 = trunc i32 1 to i16
  store i16 %t4, ptr %t3, align 2
  %t5 = call float @"?Log2@Math@@SAMM@Z"(float 0x4059000000000000)
  %t6 = fptosi float %t5 to i32
  %t7 = call double @"?Log2@Math@@SANN@Z"(double 0x408F400000000000)
  %t8 = sitofp i32 10 to double
  %t9 = fmul double %t7, %t8
  %t10 = fptosi double %t9 to i32
  %t11 = add nsw i32 %t6, %t10
  %t12 = call i32 @"?Both@Math@@SAHH@Z"(i32 5)
  %t13 = add nsw i32 %t11, %t12
  %t14 = call i32 @"?member@Math@@QEBAHH@Z"(ptr %v66, i32 3)
  %t15 = add nsw i32 %t13, %t14
  %t16 = sext i32 0 to i64
  %t17 = mul i64 %t16, 2
  %t18 = getelementptr inbounds i8, ptr %v65, i64 %t17
  %t19 = call float @"?LoadHalf@Generic@@SAMPEBG@Z"(ptr %t18)
  %t20 = sitofp i32 100 to float
  %t21 = fmul float %t19, %t20
  %t22 = fptosi float %t21 to i32
  %t23 = add nsw i32 %t15, %t22
  %t24 = sext i32 1 to i64
  %t25 = mul i64 %t24, 2
  %t26 = getelementptr inbounds i8, ptr %v65, i64 %t25
  %t27 = call float @"?LoadHalf@Generic@@SAMPEBG@Z"(ptr %t26)
  %t28 = sitofp i32 10 to float
  %t29 = fmul float %t27, %t28
  %t30 = fptosi float %t29 to i32
  %t31 = add nsw i32 %t23, %t30
  %t32 = call i32 @"?bits_of@@YAIM@Z"(float 0x3FF0000000000000)
  %t33 = lshr i32 %t32, 20
  %t34 = add nsw i32 %t31, %t33
  %t35 = sext i32 2 to i64
  %t36 = mul i64 %t35, 2
  %t37 = getelementptr inbounds i8, ptr %v65, i64 %t36
  %t38 = call float @"?LoadHalf@Generic@@SAMPEBG@Z"(ptr %t37)
  %t39 = sitofp i32 0 to float
  %t40 = fcmp ogt float %t38, %t39
  br i1 %t40, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t41 = phi i32 [ 1000, %L1 ], [ 0, %L2 ]
  %t42 = add nsw i32 %t34, %t41
  ret i32 %t42
}

define linkonce_odr dso_local float @"?Log2@Math@@SAMM@Z"(float %a0) comdat {
L0:
  %v47 = alloca float, align 4
  %v55 = alloca float, align 4
  store float %a0, ptr %v47, align 4
  store float 0x3FF7154760000000, ptr %v55, align 4
  %t0 = load float, ptr %v47, align 4
  %t1 = call float @"?Loge@Generic@@SAMM@Z"(float %t0)
  %t2 = load float, ptr %v55, align 4
  %t3 = fmul float %t1, %t2
  ret float %t3
}

$"?Log2@Math@@SAMM@Z" = comdat any

define linkonce_odr dso_local double @"?Log2@Math@@SANN@Z"(double %a0) comdat {
L0:
  %v49 = alloca double, align 8
  %v56 = alloca double, align 8
  store double %a0, ptr %v49, align 8
  store double 0x3FF71547652B82FE, ptr %v56, align 8
  %t0 = load double, ptr %v49, align 8
  %t1 = call double @"?Loge@Generic@@SANN@Z"(double %t0)
  %t2 = load double, ptr %v56, align 8
  %t3 = fmul double %t1, %t2
  ret double %t3
}

$"?Log2@Math@@SANN@Z" = comdat any

define linkonce_odr dso_local i32 @"?Both@Math@@SAHH@Z"(i32 %a0) comdat {
L0:
  %v51 = alloca i32, align 4
  store i32 %a0, ptr %v51, align 4
  %t0 = load i32, ptr %v51, align 4
  %t1 = call i32 @"?More@?$TSSE@UMicrosoft@@@@SAHH@Z"(i32 %t0)
  %t2 = load i32, ptr %v51, align 4
  %t3 = call i32 @"?Other@Microsoft@@SAHH@Z"(i32 %t2)
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

$"?Both@Math@@SAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?member@Math@@QEBAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v53 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v53, align 4
  %t0 = load i32, ptr %v53, align 4
  %t1 = call i32 @"?More@?$TSSE@UMicrosoft@@@@SAHH@Z"(i32 %t0)
  %t2 = mul nsw i32 %t1, 2
  ret i32 %t2
}

$"?member@Math@@QEBAHH@Z" = comdat any

define linkonce_odr dso_local float @"?LoadHalf@Generic@@SAMPEBG@Z"(ptr %a0) comdat {
L0:
  %v21 = alloca ptr, align 8
  %v23 = alloca i16, align 2
  %v24 = alloca i32, align 4
  %v29 = alloca [4 x i8], align 4
  %v30 = alloca [4 x i8], align 4
  %v31 = alloca i32, align 4
  store ptr %a0, ptr %v21, align 8
  %t0 = load ptr, ptr %v21, align 8
  %t1 = load i16, ptr %t0, align 2
  store i16 %t1, ptr %v23, align 2
  %t2 = shl i32 31744, 13
  store i32 %t2, ptr %v24, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v29, i8 0, i64 4, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v30, i8 0, i64 4, i1 false)
  %t3 = shl i32 113, 23
  store i32 %t3, ptr %v30, align 4
  %t4 = load i16, ptr %v23, align 2
  %t5 = zext i16 %t4 to i32
  %t6 = and i32 %t5, 32767
  %t7 = shl i32 %t6, 13
  store i32 %t7, ptr %v29, align 4
  %t8 = load i32, ptr %v24, align 4
  %t9 = load i32, ptr %v29, align 4
  %t10 = and i32 %t8, %t9
  store i32 %t10, ptr %v31, align 4
  %t11 = sub nsw i32 127, 15
  %t12 = shl i32 %t11, 23
  %t13 = load i32, ptr %v29, align 4
  %t14 = add i32 %t13, %t12
  store i32 %t14, ptr %v29, align 4
  %t15 = load i32, ptr %v31, align 4
  %t16 = load i32, ptr %v24, align 4
  %t17 = icmp eq i32 %t15, %t16
  br i1 %t17, label %L1, label %L2
L1:
  %t18 = sub nsw i32 128, 16
  %t19 = shl i32 %t18, 23
  %t20 = load i32, ptr %v29, align 4
  %t21 = add i32 %t20, %t19
  store i32 %t21, ptr %v29, align 4
  br label %L3
L2:
  %t22 = load i32, ptr %v31, align 4
  %t23 = icmp eq i32 %t22, 0
  br i1 %t23, label %L4, label %L5
L4:
  %t24 = shl i32 1, 23
  %t25 = load i32, ptr %v29, align 4
  %t26 = add i32 %t25, %t24
  store i32 %t26, ptr %v29, align 4
  %t27 = load float, ptr %v30, align 4
  %t28 = load float, ptr %v29, align 4
  %t29 = fsub float %t28, %t27
  store float %t29, ptr %v29, align 4
  br label %L5
L5:
  br label %L3
L3:
  %t30 = load i16, ptr %v23, align 2
  %t31 = zext i16 %t30 to i32
  %t32 = and i32 %t31, 32768
  %t33 = shl i32 %t32, 16
  %t34 = load i32, ptr %v29, align 4
  %t35 = or i32 %t34, %t33
  store i32 %t35, ptr %v29, align 4
  %t36 = load float, ptr %v29, align 4
  ret float %t36
}

$"?LoadHalf@Generic@@SAMPEBG@Z" = comdat any

define linkonce_odr dso_local float @"?Loge@Generic@@SAMM@Z"(float %a0) comdat {
L0:
  %v17 = alloca float, align 4
  store float %a0, ptr %v17, align 4
  %t0 = load float, ptr %v17, align 4
  %t1 = call float @"?logf_@@YAMM@Z"(float %t0)
  ret float %t1
}

$"?Loge@Generic@@SAMM@Z" = comdat any

define linkonce_odr dso_local double @"?Loge@Generic@@SANN@Z"(double %a0) comdat {
L0:
  %v19 = alloca double, align 8
  store double %a0, ptr %v19, align 8
  %t0 = load double, ptr %v19, align 8
  %t1 = call double @"?log_@@YANN@Z"(double %t0)
  ret double %t1
}

$"?Loge@Generic@@SANN@Z" = comdat any

define linkonce_odr dso_local i32 @"?More@?$TSSE@UMicrosoft@@@@SAHH@Z"(i32 %a0) comdat {
L0:
  %v40 = alloca i32, align 4
  store i32 %a0, ptr %v40, align 4
  %t0 = load i32, ptr %v40, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

$"?More@?$TSSE@UMicrosoft@@@@SAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?Other@Microsoft@@SAHH@Z"(i32 %a0) comdat {
L0:
  %v34 = alloca i32, align 4
  store i32 %a0, ptr %v34, align 4
  %t0 = load i32, ptr %v34, align 4
  ret i32 %t0
}

$"?Other@Microsoft@@SAHH@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

