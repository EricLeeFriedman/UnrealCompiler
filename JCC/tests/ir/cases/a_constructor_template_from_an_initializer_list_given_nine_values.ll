target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local void @"?fill@@YAXAEBUV@@0AEAU?$Channels@M$08@@@Z"(ptr %a0, ptr %a1, ptr %a2) {
L0:
  %m0 = alloca [40 x i8], align 4
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [72 x i8], align 8
  %m3 = alloca [16 x i8], align 8
  %v44 = alloca ptr, align 8
  %v45 = alloca ptr, align 8
  %v46 = alloca ptr, align 8
  store ptr %a0, ptr %v44, align 8
  store ptr %a1, ptr %v45, align 8
  store ptr %a2, ptr %v46, align 8
  %t0 = load ptr, ptr %v44, align 8
  %t1 = load double, ptr %t0, align 8
  store double %t1, ptr %m2, align 8
  %t2 = getelementptr inbounds i8, ptr %m2, i64 8
  %t3 = load ptr, ptr %v44, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 8
  %t5 = load double, ptr %t4, align 8
  store double %t5, ptr %t2, align 8
  %t6 = getelementptr inbounds i8, ptr %m2, i64 16
  %t7 = load ptr, ptr %v44, align 8
  %t8 = getelementptr inbounds i8, ptr %t7, i64 16
  %t9 = load double, ptr %t8, align 8
  store double %t9, ptr %t6, align 8
  %t10 = getelementptr inbounds i8, ptr %m2, i64 24
  %t11 = load ptr, ptr %v45, align 8
  %t12 = load double, ptr %t11, align 8
  store double %t12, ptr %t10, align 8
  %t13 = getelementptr inbounds i8, ptr %m2, i64 32
  %t14 = load ptr, ptr %v45, align 8
  %t15 = getelementptr inbounds i8, ptr %t14, i64 8
  %t16 = load double, ptr %t15, align 8
  store double %t16, ptr %t13, align 8
  %t17 = getelementptr inbounds i8, ptr %m2, i64 40
  %t18 = load ptr, ptr %v45, align 8
  %t19 = getelementptr inbounds i8, ptr %t18, i64 16
  %t20 = load double, ptr %t19, align 8
  store double %t20, ptr %t17, align 8
  %t21 = getelementptr inbounds i8, ptr %m2, i64 48
  %t22 = load ptr, ptr %v44, align 8
  %t23 = load double, ptr %t22, align 8
  store double %t23, ptr %t21, align 8
  %t24 = getelementptr inbounds i8, ptr %m2, i64 56
  %t25 = load ptr, ptr %v45, align 8
  %t26 = getelementptr inbounds i8, ptr %t25, i64 8
  %t27 = load double, ptr %t26, align 8
  store double %t27, ptr %t24, align 8
  %t28 = getelementptr inbounds i8, ptr %m2, i64 64
  %t29 = load ptr, ptr %v44, align 8
  %t30 = getelementptr inbounds i8, ptr %t29, i64 16
  %t31 = load double, ptr %t30, align 8
  store double %t31, ptr %t28, align 8
  store ptr %m2, ptr %m1, align 8
  %t32 = getelementptr inbounds i8, ptr %m1, i64 8
  store i64 9, ptr %t32, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m3, ptr align 8 %m1, i64 16, i1 false)
  %t33 = call ptr @"??$?0N@?$Channels@M$08@@QEAA@V?$initializer_list@N@std@@@Z"(ptr %m0, ptr %m3)
  %t34 = load ptr, ptr %v46, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t34, ptr align 4 %m0, i64 40, i1 false)
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [24 x i8], align 8
  %m1 = alloca [24 x i8], align 8
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [40 x i8], align 4
  %m4 = alloca [16 x i8], align 8
  %v49 = alloca [40 x i8], align 4
  %v50 = alloca [44 x i8], align 4
  %t0 = call ptr @"??0?$Channels@M$08@@QEAA@XZ"(ptr %v49)
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 24, i1 false)
  %t1 = sitofp i32 4 to double
  store double %t1, ptr %m0, align 8
  %t2 = getelementptr inbounds i8, ptr %m0, i64 8
  %t3 = sitofp i32 5 to double
  store double %t3, ptr %t2, align 8
  %t4 = getelementptr inbounds i8, ptr %m0, i64 16
  %t5 = sitofp i32 6 to double
  store double %t5, ptr %t4, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %m1, i8 0, i64 24, i1 false)
  %t6 = sitofp i32 1 to double
  store double %t6, ptr %m1, align 8
  %t7 = getelementptr inbounds i8, ptr %m1, i64 8
  %t8 = sitofp i32 2 to double
  store double %t8, ptr %t7, align 8
  %t9 = getelementptr inbounds i8, ptr %m1, i64 16
  %t10 = sitofp i32 3 to double
  store double %t10, ptr %t9, align 8
  call void @"?fill@@YAXAEBUV@@0AEAU?$Channels@M$08@@@Z"(ptr %m1, ptr %m0, ptr %v49)
  store i32 1, ptr %m3, align 4
  %t11 = getelementptr inbounds i8, ptr %m3, i64 4
  store i32 2, ptr %t11, align 4
  %t12 = getelementptr inbounds i8, ptr %m3, i64 8
  store i32 3, ptr %t12, align 4
  %t13 = getelementptr inbounds i8, ptr %m3, i64 12
  store i32 4, ptr %t13, align 4
  %t14 = getelementptr inbounds i8, ptr %m3, i64 16
  store i32 5, ptr %t14, align 4
  %t15 = getelementptr inbounds i8, ptr %m3, i64 20
  store i32 6, ptr %t15, align 4
  %t16 = getelementptr inbounds i8, ptr %m3, i64 24
  store i32 7, ptr %t16, align 4
  %t17 = getelementptr inbounds i8, ptr %m3, i64 28
  store i32 8, ptr %t17, align 4
  %t18 = getelementptr inbounds i8, ptr %m3, i64 32
  store i32 9, ptr %t18, align 4
  %t19 = getelementptr inbounds i8, ptr %m3, i64 36
  store i32 10, ptr %t19, align 4
  store ptr %m3, ptr %m2, align 8
  %t20 = getelementptr inbounds i8, ptr %m2, i64 8
  store i64 10, ptr %t20, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m4, ptr align 8 %m2, i64 16, i1 false)
  %t21 = call ptr @"??$?0H@?$Channels@H$09@@QEAA@V?$initializer_list@H@std@@@Z"(ptr %v50, ptr %m4)
  %t22 = sext i32 4 to i64
  %t23 = mul i64 %t22, 4
  %t24 = getelementptr inbounds i8, ptr %v49, i64 %t23
  %t25 = load float, ptr %t24, align 4
  %t26 = sitofp i32 10 to float
  %t27 = fmul float %t25, %t26
  %t28 = sext i32 8 to i64
  %t29 = mul i64 %t28, 4
  %t30 = getelementptr inbounds i8, ptr %v49, i64 %t29
  %t31 = load float, ptr %t30, align 4
  %t32 = fadd float %t27, %t31
  %t33 = fptosi float %t32 to i32
  %t34 = getelementptr inbounds i8, ptr %v49, i64 36
  %t35 = load i32, ptr %t34, align 4
  %t36 = urem i32 %t35, 1000
  %t37 = mul nsw i32 %t36, 100
  %t38 = add nsw i32 %t33, %t37
  %t39 = sext i32 9 to i64
  %t40 = mul i64 %t39, 4
  %t41 = getelementptr inbounds i8, ptr %v50, i64 %t40
  %t42 = load i32, ptr %t41, align 4
  %t43 = mul nsw i32 %t42, 100000
  %t44 = add nsw i32 %t38, %t43
  ret i32 %t44
}

define linkonce_odr dso_local ptr @"??$?0N@?$Channels@M$08@@QEAA@V?$initializer_list@N@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v32 = alloca ptr, align 8
  %v37 = alloca ptr, align 8
  %v38 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v32, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 36
  %t3 = zext i8 9 to i32
  %t4 = shl i32 1, %t3
  %t5 = sub i32 %t4, 1
  store i32 %t5, ptr %t2, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  %t7 = sext i32 0 to i64
  %t8 = mul i64 %t7, 4
  %t9 = getelementptr inbounds i8, ptr %t6, i64 %t8
  store ptr %t9, ptr %v37, align 8
  %t10 = load ptr, ptr %v32, align 8
  %t11 = call ptr @"?begin@?$initializer_list@N@std@@QEBAPEBNXZ"(ptr %t10)
  store ptr %t11, ptr %v38, align 8
  br label %L1
L1:
  %t12 = load ptr, ptr %v38, align 8
  %t13 = load ptr, ptr %v32, align 8
  %t14 = call ptr @"?end@?$initializer_list@N@std@@QEBAPEBNXZ"(ptr %t13)
  %t15 = icmp ne ptr %t12, %t14
  br i1 %t15, label %L2, label %L4
L2:
  %t16 = load ptr, ptr %v38, align 8
  %t17 = load double, ptr %t16, align 8
  %t18 = load ptr, ptr %v37, align 8
  %t19 = mul i64 1, 4
  %t20 = getelementptr inbounds i8, ptr %t18, i64 %t19
  store ptr %t20, ptr %v37, align 8
  %t21 = fptrunc double %t17 to float
  store float %t21, ptr %t18, align 4
  br label %L3
L3:
  %t22 = load ptr, ptr %v38, align 8
  %t23 = mul i64 1, 8
  %t24 = getelementptr inbounds i8, ptr %t22, i64 %t23
  store ptr %t24, ptr %v38, align 8
  br label %L1
L4:
  %t25 = load ptr, ptr %this.addr, align 8
  ret ptr %t25
}

$"??$?0N@?$Channels@M$08@@QEAA@V?$initializer_list@N@std@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Channels@M$08@@QEAA@XZ"(ptr %this) comdat {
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

$"??0?$Channels@M$08@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$?0H@?$Channels@H$09@@QEAA@V?$initializer_list@H@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v32 = alloca ptr, align 8
  %v37 = alloca ptr, align 8
  %v38 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v32, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 40
  %t3 = zext i8 10 to i32
  %t4 = shl i32 1, %t3
  %t5 = sub i32 %t4, 1
  store i32 %t5, ptr %t2, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  %t7 = sext i32 0 to i64
  %t8 = mul i64 %t7, 4
  %t9 = getelementptr inbounds i8, ptr %t6, i64 %t8
  store ptr %t9, ptr %v37, align 8
  %t10 = load ptr, ptr %v32, align 8
  %t11 = call ptr @"?begin@?$initializer_list@H@std@@QEBAPEBHXZ"(ptr %t10)
  store ptr %t11, ptr %v38, align 8
  br label %L1
L1:
  %t12 = load ptr, ptr %v38, align 8
  %t13 = load ptr, ptr %v32, align 8
  %t14 = call ptr @"?end@?$initializer_list@H@std@@QEBAPEBHXZ"(ptr %t13)
  %t15 = icmp ne ptr %t12, %t14
  br i1 %t15, label %L2, label %L4
L2:
  %t16 = load ptr, ptr %v38, align 8
  %t17 = load i32, ptr %t16, align 4
  %t18 = load ptr, ptr %v37, align 8
  %t19 = mul i64 1, 4
  %t20 = getelementptr inbounds i8, ptr %t18, i64 %t19
  store ptr %t20, ptr %v37, align 8
  store i32 %t17, ptr %t18, align 4
  br label %L3
L3:
  %t21 = load ptr, ptr %v38, align 8
  %t22 = mul i64 1, 4
  %t23 = getelementptr inbounds i8, ptr %t21, i64 %t22
  store ptr %t23, ptr %v38, align 8
  br label %L1
L4:
  %t24 = load ptr, ptr %this.addr, align 8
  ret ptr %t24
}

$"??$?0H@?$Channels@H$09@@QEAA@V?$initializer_list@H@std@@@Z" = comdat any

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

define linkonce_odr dso_local ptr @"?begin@?$initializer_list@H@std@@QEBAPEBHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?begin@?$initializer_list@H@std@@QEBAPEBHXZ" = comdat any

define linkonce_odr dso_local ptr @"?end@?$initializer_list@H@std@@QEBAPEBHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  %t4 = load i64, ptr %t3, align 8
  %t5 = mul i64 %t4, 4
  %t6 = getelementptr inbounds i8, ptr %t1, i64 %t5
  ret ptr %t6
}

$"?end@?$initializer_list@H@std@@QEBAPEBHXZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

