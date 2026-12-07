target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v58 = alloca [56 x i8], align 8
  %v59 = alloca [56 x i8], align 8
  %v60 = alloca [32 x i8], align 8
  %v61 = alloca [32 x i8], align 8
  %v62 = alloca [24 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v58, i8 0, i64 56, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v58, i8 0, i64 32, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v58, i8 0, i64 32, i1 false)
  %t0 = sitofp i32 1 to double
  store double %t0, ptr %v58, align 8
  %t1 = getelementptr inbounds i8, ptr %v58, i64 8
  %t2 = sitofp i32 2 to double
  store double %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %v58, i64 16
  %t4 = sitofp i32 3 to double
  store double %t4, ptr %t3, align 8
  %t5 = getelementptr inbounds i8, ptr %v58, i64 24
  %t6 = sitofp i32 4 to double
  store double %t6, ptr %t5, align 8
  %t7 = getelementptr inbounds i8, ptr %v58, i64 32
  call void @llvm.memset.p0.i64(ptr align 8 %t7, i8 0, i64 24, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %t7, i8 0, i64 24, i1 false)
  %t8 = sitofp i32 5 to double
  store double %t8, ptr %t7, align 8
  %t9 = getelementptr inbounds i8, ptr %t7, i64 8
  %t10 = sitofp i32 6 to double
  store double %t10, ptr %t9, align 8
  %t11 = getelementptr inbounds i8, ptr %t7, i64 16
  %t12 = sitofp i32 7 to double
  store double %t12, ptr %t11, align 8
  call void @"??BPose@@QEBA?AUTransform@@XZ"(ptr %v58, ptr sret([56 x i8]) align 8 %v59)
  call void @"??BQuaternion@@QEBA?AUQuat@@XZ"(ptr %v58, ptr sret([32 x i8]) align 8 %v60)
  call void @llvm.memset.p0.i64(ptr align 8 %v61, i8 0, i64 32, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v61, i8 0, i64 32, i1 false)
  %t13 = sext i32 0 to i64
  %t14 = mul i64 %t13, 8
  %t15 = getelementptr inbounds i8, ptr %v61, i64 %t14
  %t16 = sitofp i32 9 to double
  store double %t16, ptr %t15, align 8
  call void @"??BBase3@@QEBA?AUVec@@XZ"(ptr %v61, ptr sret([24 x i8]) align 8 %v62)
  %t17 = load double, ptr %v59, align 8
  %t18 = getelementptr inbounds i8, ptr %v59, i64 24
  %t19 = load double, ptr %t18, align 8
  %t20 = sitofp i32 10 to double
  %t21 = fmul double %t19, %t20
  %t22 = fadd double %t17, %t21
  %t23 = getelementptr inbounds i8, ptr %v59, i64 32
  %t24 = getelementptr inbounds i8, ptr %t23, i64 16
  %t25 = load double, ptr %t24, align 8
  %t26 = sitofp i32 100 to double
  %t27 = fmul double %t25, %t26
  %t28 = fadd double %t22, %t27
  %t29 = getelementptr inbounds i8, ptr %v60, i64 8
  %t30 = load double, ptr %t29, align 8
  %t31 = sitofp i32 1000 to double
  %t32 = fmul double %t30, %t31
  %t33 = fadd double %t28, %t32
  %t34 = load double, ptr %v62, align 8
  %t35 = sitofp i32 10000 to double
  %t36 = fmul double %t34, %t35
  %t37 = fadd double %t33, %t36
  %t38 = fptosi double %t37 to i32
  ret i32 %t38
}

define linkonce_odr dso_local void @"??BPose@@QEBA?AUTransform@@XZ"(ptr %this, ptr sret([56 x i8]) align 8 %ret) comdat {
L0:
  %m0 = alloca [32 x i8], align 8
  %m1 = alloca [24 x i8], align 8
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  call void @"??BQuaternion@@QEBA?AUQuat@@XZ"(ptr %t0, ptr sret([32 x i8]) align 8 %m0)
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 32
  call void @"??BTranslation@@QEBA?AUVec@@XZ"(ptr %t2, ptr sret([24 x i8]) align 8 %m1)
  %t3 = call ptr @"??0Transform@@QEAA@AEBUQuat@@AEBUVec@@@Z"(ptr %ret, ptr %m0, ptr %m1)
  ret void
}

$"??BPose@@QEBA?AUTransform@@XZ" = comdat any

define linkonce_odr dso_local void @"??BQuaternion@@QEBA?AUQuat@@XZ"(ptr %this, ptr sret([32 x i8]) align 8 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = sext i32 0 to i64
  %t2 = mul i64 %t1, 8
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load double, ptr %t3, align 8
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = sext i32 1 to i64
  %t7 = mul i64 %t6, 8
  %t8 = getelementptr inbounds i8, ptr %t5, i64 %t7
  %t9 = load double, ptr %t8, align 8
  %t10 = load ptr, ptr %this.addr, align 8
  %t11 = sext i32 2 to i64
  %t12 = mul i64 %t11, 8
  %t13 = getelementptr inbounds i8, ptr %t10, i64 %t12
  %t14 = load double, ptr %t13, align 8
  %t15 = load ptr, ptr %this.addr, align 8
  %t16 = sext i32 3 to i64
  %t17 = mul i64 %t16, 8
  %t18 = getelementptr inbounds i8, ptr %t15, i64 %t17
  %t19 = load double, ptr %t18, align 8
  %t20 = call ptr @"??0Quat@@QEAA@NNNN@Z"(ptr %ret, double %t4, double %t9, double %t14, double %t19)
  ret void
}

$"??BQuaternion@@QEBA?AUQuat@@XZ" = comdat any

define linkonce_odr dso_local void @"??BBase3@@QEBA?AUVec@@XZ"(ptr %this, ptr sret([24 x i8]) align 8 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = sext i32 0 to i64
  %t2 = mul i64 %t1, 8
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load double, ptr %t3, align 8
  %t5 = sitofp i32 0 to double
  %t6 = sitofp i32 0 to double
  %t7 = call ptr @"??0Vec@@QEAA@NNN@Z"(ptr %ret, double %t4, double %t5, double %t6)
  ret void
}

$"??BBase3@@QEBA?AUVec@@XZ" = comdat any

define linkonce_odr dso_local void @"??BTranslation@@QEBA?AUVec@@XZ"(ptr %this, ptr sret([24 x i8]) align 8 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = sext i32 0 to i64
  %t2 = mul i64 %t1, 8
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load double, ptr %t3, align 8
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = sext i32 1 to i64
  %t7 = mul i64 %t6, 8
  %t8 = getelementptr inbounds i8, ptr %t5, i64 %t7
  %t9 = load double, ptr %t8, align 8
  %t10 = load ptr, ptr %this.addr, align 8
  %t11 = sext i32 2 to i64
  %t12 = mul i64 %t11, 8
  %t13 = getelementptr inbounds i8, ptr %t10, i64 %t12
  %t14 = load double, ptr %t13, align 8
  %t15 = call ptr @"??0Vec@@QEAA@NNN@Z"(ptr %ret, double %t4, double %t9, double %t14)
  ret void
}

$"??BTranslation@@QEBA?AUVec@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Transform@@QEAA@AEBUQuat@@AEBUVec@@@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v35 = alloca ptr, align 8
  %v36 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v35, align 8
  store ptr %a1, ptr %v36, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v35, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %t1, ptr align 8 %t2, i64 32, i1 false)
  %t3 = getelementptr inbounds i8, ptr %t1, i64 32
  %t4 = load ptr, ptr %v36, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %t3, ptr align 8 %t4, i64 24, i1 false)
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Transform@@QEAA@AEBUQuat@@AEBUVec@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Quat@@QEAA@NNNN@Z"(ptr %this, double %a0, double %a1, double %a2, double %a3) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca double, align 8
  %v18 = alloca double, align 8
  %v19 = alloca double, align 8
  %v20 = alloca double, align 8
  store ptr %this, ptr %this.addr, align 8
  store double %a0, ptr %v17, align 8
  store double %a1, ptr %v18, align 8
  store double %a2, ptr %v19, align 8
  store double %a3, ptr %v20, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load double, ptr %v17, align 8
  store double %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = load double, ptr %v18, align 8
  store double %t4, ptr %t3, align 8
  %t5 = getelementptr inbounds i8, ptr %t1, i64 16
  %t6 = load double, ptr %v19, align 8
  store double %t6, ptr %t5, align 8
  %t7 = getelementptr inbounds i8, ptr %t1, i64 24
  %t8 = load double, ptr %v20, align 8
  store double %t8, ptr %t7, align 8
  %t9 = load ptr, ptr %this.addr, align 8
  ret ptr %t9
}

$"??0Quat@@QEAA@NNNN@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Vec@@QEAA@NNN@Z"(ptr %this, double %a0, double %a1, double %a2) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v27 = alloca double, align 8
  %v28 = alloca double, align 8
  %v29 = alloca double, align 8
  store ptr %this, ptr %this.addr, align 8
  store double %a0, ptr %v27, align 8
  store double %a1, ptr %v28, align 8
  store double %a2, ptr %v29, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load double, ptr %v27, align 8
  store double %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = load double, ptr %v28, align 8
  store double %t4, ptr %t3, align 8
  %t5 = getelementptr inbounds i8, ptr %t1, i64 16
  %t6 = load double, ptr %v29, align 8
  store double %t6, ptr %t5, align 8
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0Vec@@QEAA@NNN@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

