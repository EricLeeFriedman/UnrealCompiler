target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local void @"?From@@YAXAEBUV@@00AEAU?$MCV@M$08@@@Z"(ptr %a0, ptr %a1, ptr %a2, ptr %a3) {
L0:
  %m0 = alloca [40 x i8], align 4
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [72 x i8], align 8
  %m3 = alloca [16 x i8], align 8
  %v43 = alloca ptr, align 8
  %v44 = alloca ptr, align 8
  %v45 = alloca ptr, align 8
  %v46 = alloca ptr, align 8
  store ptr %a0, ptr %v43, align 8
  store ptr %a1, ptr %v44, align 8
  store ptr %a2, ptr %v45, align 8
  store ptr %a3, ptr %v46, align 8
  %t0 = load ptr, ptr %v43, align 8
  %t1 = load double, ptr %t0, align 8
  store double %t1, ptr %m2, align 8
  %t2 = getelementptr inbounds i8, ptr %m2, i64 8
  %t3 = load ptr, ptr %v43, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 8
  %t5 = load double, ptr %t4, align 8
  store double %t5, ptr %t2, align 8
  %t6 = getelementptr inbounds i8, ptr %m2, i64 16
  %t7 = load ptr, ptr %v43, align 8
  %t8 = getelementptr inbounds i8, ptr %t7, i64 16
  %t9 = load double, ptr %t8, align 8
  store double %t9, ptr %t6, align 8
  %t10 = getelementptr inbounds i8, ptr %m2, i64 24
  %t11 = load ptr, ptr %v44, align 8
  %t12 = load double, ptr %t11, align 8
  store double %t12, ptr %t10, align 8
  %t13 = getelementptr inbounds i8, ptr %m2, i64 32
  %t14 = load ptr, ptr %v44, align 8
  %t15 = getelementptr inbounds i8, ptr %t14, i64 8
  %t16 = load double, ptr %t15, align 8
  store double %t16, ptr %t13, align 8
  %t17 = getelementptr inbounds i8, ptr %m2, i64 40
  %t18 = load ptr, ptr %v44, align 8
  %t19 = getelementptr inbounds i8, ptr %t18, i64 16
  %t20 = load double, ptr %t19, align 8
  store double %t20, ptr %t17, align 8
  %t21 = getelementptr inbounds i8, ptr %m2, i64 48
  %t22 = load ptr, ptr %v45, align 8
  %t23 = load double, ptr %t22, align 8
  store double %t23, ptr %t21, align 8
  %t24 = getelementptr inbounds i8, ptr %m2, i64 56
  %t25 = load ptr, ptr %v45, align 8
  %t26 = getelementptr inbounds i8, ptr %t25, i64 8
  %t27 = load double, ptr %t26, align 8
  store double %t27, ptr %t24, align 8
  %t28 = getelementptr inbounds i8, ptr %m2, i64 64
  %t29 = load ptr, ptr %v45, align 8
  %t30 = getelementptr inbounds i8, ptr %t29, i64 16
  %t31 = load double, ptr %t30, align 8
  store double %t31, ptr %t28, align 8
  store ptr %m2, ptr %m1, align 8
  %t32 = getelementptr inbounds i8, ptr %m1, i64 8
  store i64 9, ptr %t32, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m3, ptr align 8 %m1, i64 16, i1 false)
  %t33 = call ptr @"??$?0N@?$MCV@M$08@@QEAA@V?$initializer_list@N@std@@@Z"(ptr %m0, ptr %m3)
  %t34 = load ptr, ptr %v46, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t34, ptr align 4 %m0, i64 40, i1 false)
  ret void
}

define dso_local void @"?From3@@YAXAEBUV@@AEAU?$MCV@M$02@@@Z"(ptr %a0, ptr %a1) {
L0:
  %m0 = alloca [16 x i8], align 4
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [24 x i8], align 8
  %m3 = alloca [16 x i8], align 8
  %v48 = alloca ptr, align 8
  %v49 = alloca ptr, align 8
  store ptr %a0, ptr %v48, align 8
  store ptr %a1, ptr %v49, align 8
  %t0 = load ptr, ptr %v48, align 8
  %t1 = load double, ptr %t0, align 8
  store double %t1, ptr %m2, align 8
  %t2 = getelementptr inbounds i8, ptr %m2, i64 8
  %t3 = load ptr, ptr %v48, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 8
  %t5 = load double, ptr %t4, align 8
  store double %t5, ptr %t2, align 8
  %t6 = getelementptr inbounds i8, ptr %m2, i64 16
  %t7 = load ptr, ptr %v48, align 8
  %t8 = getelementptr inbounds i8, ptr %t7, i64 16
  %t9 = load double, ptr %t8, align 8
  store double %t9, ptr %t6, align 8
  store ptr %m2, ptr %m1, align 8
  %t10 = getelementptr inbounds i8, ptr %m1, i64 8
  store i64 3, ptr %t10, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m3, ptr align 8 %m1, i64 16, i1 false)
  %t11 = call ptr @"??$?0N@?$MCV@M$02@@QEAA@V?$initializer_list@N@std@@@Z"(ptr %m0, ptr %m3)
  %t12 = load ptr, ptr %v49, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t12, ptr align 4 %m0, i64 16, i1 false)
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v52 = alloca [24 x i8], align 8
  %v53 = alloca [24 x i8], align 8
  %v54 = alloca [24 x i8], align 8
  %v55 = alloca [40 x i8], align 4
  %v56 = alloca [16 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v52, i8 0, i64 24, i1 false)
  %t0 = sitofp i32 1 to double
  store double %t0, ptr %v52, align 8
  %t1 = getelementptr inbounds i8, ptr %v52, i64 8
  %t2 = sitofp i32 2 to double
  store double %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %v52, i64 16
  %t4 = sitofp i32 3 to double
  store double %t4, ptr %t3, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v53, i8 0, i64 24, i1 false)
  %t5 = sitofp i32 4 to double
  store double %t5, ptr %v53, align 8
  %t6 = getelementptr inbounds i8, ptr %v53, i64 8
  %t7 = sitofp i32 5 to double
  store double %t7, ptr %t6, align 8
  %t8 = getelementptr inbounds i8, ptr %v53, i64 16
  %t9 = sitofp i32 6 to double
  store double %t9, ptr %t8, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v54, i8 0, i64 24, i1 false)
  %t10 = sitofp i32 7 to double
  store double %t10, ptr %v54, align 8
  %t11 = getelementptr inbounds i8, ptr %v54, i64 8
  %t12 = sitofp i32 8 to double
  store double %t12, ptr %t11, align 8
  %t13 = getelementptr inbounds i8, ptr %v54, i64 16
  %t14 = sitofp i32 9 to double
  store double %t14, ptr %t13, align 8
  %t15 = call ptr @"??0?$MCV@M$08@@QEAA@XZ"(ptr %v55)
  call void @"?From@@YAXAEBUV@@00AEAU?$MCV@M$08@@@Z"(ptr %v52, ptr %v53, ptr %v54, ptr %v55)
  %t16 = call ptr @"??0?$MCV@M$02@@QEAA@XZ"(ptr %v56)
  call void @"?From3@@YAXAEBUV@@AEAU?$MCV@M$02@@@Z"(ptr %v52, ptr %v56)
  %t17 = trunc i32 0 to i8
  %t18 = call float @"??A?$MCV@M$08@@QEBAME@Z"(ptr %v55, i8 %t17)
  %t19 = trunc i32 4 to i8
  %t20 = call float @"??A?$MCV@M$08@@QEBAME@Z"(ptr %v55, i8 %t19)
  %t21 = sitofp i32 10 to float
  %t22 = fmul float %t20, %t21
  %t23 = fadd float %t18, %t22
  %t24 = trunc i32 8 to i8
  %t25 = call float @"??A?$MCV@M$08@@QEBAME@Z"(ptr %v55, i8 %t24)
  %t26 = sitofp i32 100 to float
  %t27 = fmul float %t25, %t26
  %t28 = fadd float %t23, %t27
  %t29 = trunc i32 2 to i8
  %t30 = call float @"??A?$MCV@M$02@@QEBAME@Z"(ptr %v56, i8 %t29)
  %t31 = sitofp i32 1000 to float
  %t32 = fmul float %t30, %t31
  %t33 = fadd float %t28, %t32
  %t34 = fptosi float %t33 to i32
  ret i32 %t34
}

define linkonce_odr dso_local ptr @"??$?0N@?$MCV@M$08@@QEAA@V?$initializer_list@N@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v29 = alloca ptr, align 8
  %v36 = alloca ptr, align 8
  %v37 = alloca double, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v29, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 36
  %t3 = shl i32 1, 9
  %t4 = sub nsw i32 %t3, 1
  store i32 %t4, ptr %t2, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = sext i32 0 to i64
  %t7 = mul i64 %t6, 4
  %t8 = getelementptr inbounds i8, ptr %t5, i64 %t7
  store ptr %t8, ptr %v36, align 8
  %t9 = load ptr, ptr %v29, align 8
  %t10 = call ptr @"?begin@?$initializer_list@N@std@@QEBAPEBNXZ"(ptr %t9)
  store ptr %t10, ptr %m0, align 8
  %t11 = call ptr @"?end@?$initializer_list@N@std@@QEBAPEBNXZ"(ptr %t9)
  store ptr %t11, ptr %m1, align 8
  br label %L1
L1:
  %t12 = load ptr, ptr %m0, align 8
  %t13 = load ptr, ptr %m1, align 8
  %t14 = icmp ne ptr %t12, %t13
  br i1 %t14, label %L2, label %L4
L2:
  %t15 = load ptr, ptr %m0, align 8
  %t16 = load double, ptr %t15, align 8
  store double %t16, ptr %v37, align 8
  %t17 = load double, ptr %v37, align 8
  %t18 = load ptr, ptr %v36, align 8
  %t19 = mul i64 1, 4
  %t20 = getelementptr inbounds i8, ptr %t18, i64 %t19
  store ptr %t20, ptr %v36, align 8
  %t21 = fptrunc double %t17 to float
  store float %t21, ptr %t18, align 4
  br label %L3
L3:
  %t22 = load ptr, ptr %m0, align 8
  %t23 = getelementptr inbounds i8, ptr %t22, i64 8
  store ptr %t23, ptr %m0, align 8
  br label %L1
L4:
  %t24 = load ptr, ptr %this.addr, align 8
  ret ptr %t24
}

$"??$?0N@?$MCV@M$08@@QEAA@V?$initializer_list@N@std@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0N@?$MCV@M$02@@QEAA@V?$initializer_list@N@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v29 = alloca ptr, align 8
  %v36 = alloca ptr, align 8
  %v37 = alloca double, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v29, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 12
  %t3 = shl i32 1, 3
  %t4 = sub nsw i32 %t3, 1
  store i32 %t4, ptr %t2, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = sext i32 0 to i64
  %t7 = mul i64 %t6, 4
  %t8 = getelementptr inbounds i8, ptr %t5, i64 %t7
  store ptr %t8, ptr %v36, align 8
  %t9 = load ptr, ptr %v29, align 8
  %t10 = call ptr @"?begin@?$initializer_list@N@std@@QEBAPEBNXZ"(ptr %t9)
  store ptr %t10, ptr %m0, align 8
  %t11 = call ptr @"?end@?$initializer_list@N@std@@QEBAPEBNXZ"(ptr %t9)
  store ptr %t11, ptr %m1, align 8
  br label %L1
L1:
  %t12 = load ptr, ptr %m0, align 8
  %t13 = load ptr, ptr %m1, align 8
  %t14 = icmp ne ptr %t12, %t13
  br i1 %t14, label %L2, label %L4
L2:
  %t15 = load ptr, ptr %m0, align 8
  %t16 = load double, ptr %t15, align 8
  store double %t16, ptr %v37, align 8
  %t17 = load double, ptr %v37, align 8
  %t18 = load ptr, ptr %v36, align 8
  %t19 = mul i64 1, 4
  %t20 = getelementptr inbounds i8, ptr %t18, i64 %t19
  store ptr %t20, ptr %v36, align 8
  %t21 = fptrunc double %t17 to float
  store float %t21, ptr %t18, align 4
  br label %L3
L3:
  %t22 = load ptr, ptr %m0, align 8
  %t23 = getelementptr inbounds i8, ptr %t22, i64 8
  store ptr %t23, ptr %m0, align 8
  br label %L1
L4:
  %t24 = load ptr, ptr %this.addr, align 8
  ret ptr %t24
}

$"??$?0N@?$MCV@M$02@@QEAA@V?$initializer_list@N@std@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$MCV@M$08@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 36
  store i32 0, ptr %t2, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$MCV@M$08@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$MCV@M$02@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 12
  store i32 0, ptr %t2, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$MCV@M$02@@QEAA@XZ" = comdat any

define linkonce_odr dso_local float @"??A?$MCV@M$08@@QEBAME@Z"(ptr %this, i8 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v32 = alloca i8, align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v32, align 1
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i8, ptr %v32, align 1
  %t2 = zext i8 %t1 to i64
  %t3 = mul i64 %t2, 4
  %t4 = getelementptr inbounds i8, ptr %t0, i64 %t3
  %t5 = load float, ptr %t4, align 4
  ret float %t5
}

$"??A?$MCV@M$08@@QEBAME@Z" = comdat any

define linkonce_odr dso_local float @"??A?$MCV@M$02@@QEBAME@Z"(ptr %this, i8 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v32 = alloca i8, align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v32, align 1
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i8, ptr %v32, align 1
  %t2 = zext i8 %t1 to i64
  %t3 = mul i64 %t2, 4
  %t4 = getelementptr inbounds i8, ptr %t0, i64 %t3
  %t5 = load float, ptr %t4, align 4
  ret float %t5
}

$"??A?$MCV@M$02@@QEBAME@Z" = comdat any

define linkonce_odr dso_local ptr @"?begin@?$initializer_list@N@std@@QEBAPEBNXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?begin@?$initializer_list@N@std@@QEBAPEBNXZ" = comdat any

define linkonce_odr dso_local ptr @"?end@?$initializer_list@N@std@@QEBAPEBNXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  %t4 = load i64, ptr %t3, align 8
  %t5 = mul i64 %t4, 8
  %t6 = getelementptr inbounds i8, ptr %t1, i64 %t5
  ret ptr %t6
}

$"?end@?$initializer_list@N@std@@QEBAPEBNXZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

