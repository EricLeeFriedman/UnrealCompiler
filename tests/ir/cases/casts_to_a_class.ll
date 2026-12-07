target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local void @"?make@@YA?AUW@@H@Z"(ptr sret([4 x i8]) align 4 %ret, i32 %a0) {
L0:
  %v39 = alloca i32, align 4
  store i32 %a0, ptr %v39, align 4
  %t0 = load i32, ptr %v39, align 4
  %t1 = call ptr @"??0W@@QEAA@H@Z"(ptr %ret, i32 %t0)
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v42 = alloca [24 x i8], align 8
  %v43 = alloca [12 x i8], align 4
  %v44 = alloca [12 x i8], align 4
  %v45 = alloca [12 x i8], align 4
  %v46 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0?$V3@N@@QEAA@NNN@Z"(ptr %v42, double 0x3FF8000000000000, double 0x4004000000000000, double 0x400C000000000000)
  %t1 = call ptr @"??0F3@@QEAA@AEBU?$V3@N@@@Z"(ptr %v43, ptr %v42)
  %t2 = sitofp i32 4 to float
  %t3 = sitofp i32 5 to float
  %t4 = sitofp i32 6 to float
  %t5 = call ptr @"??0?$V3@M@@QEAA@MMM@Z"(ptr %v44, float %t2, float %t3, float %t4)
  %t6 = call ptr @"??0F3@@QEAA@AEBU?$V3@M@@H@Z"(ptr %v45, ptr %v44, i32 0)
  %t7 = call ptr @"??0W@@QEAA@H@Z"(ptr %v46, i32 7)
  %t8 = load float, ptr %v43, align 4
  %t9 = sitofp i32 2 to float
  %t10 = fmul float %t8, %t9
  %t11 = getelementptr inbounds i8, ptr %v43, i64 4
  %t12 = load float, ptr %t11, align 4
  %t13 = sitofp i32 20 to float
  %t14 = fmul float %t12, %t13
  %t15 = fadd float %t10, %t14
  %t16 = getelementptr inbounds i8, ptr %v43, i64 8
  %t17 = load float, ptr %t16, align 4
  %t18 = sitofp i32 200 to float
  %t19 = fmul float %t17, %t18
  %t20 = fadd float %t15, %t19
  %t21 = fptosi float %t20 to i32
  %t22 = load float, ptr %v45, align 4
  %t23 = getelementptr inbounds i8, ptr %v45, i64 4
  %t24 = load float, ptr %t23, align 4
  %t25 = fadd float %t22, %t24
  %t26 = getelementptr inbounds i8, ptr %v45, i64 8
  %t27 = load float, ptr %t26, align 4
  %t28 = fadd float %t25, %t27
  %t29 = fptosi float %t28 to i32
  %t30 = mul nsw i32 %t29, 10000
  %t31 = add nsw i32 %t21, %t30
  %t32 = load i32, ptr %v46, align 4
  %t33 = mul nsw i32 %t32, 1000000
  %t34 = add nsw i32 %t31, %t33
  call void @"?make@@YA?AUW@@H@Z"(ptr sret([4 x i8]) align 4 %m0, i32 3)
  %t35 = load i32, ptr %m0, align 4
  %t36 = mul nsw i32 %t35, 100000000
  %t37 = add nsw i32 %t34, %t36
  ret i32 %t37
}

define linkonce_odr dso_local ptr @"??0W@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v37 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v37, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v37, align 4
  %t3 = mul nsw i32 %t2, 2
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0W@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$V3@N@@QEAA@NNN@Z"(ptr %this, double %a0, double %a1, double %a2) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v19 = alloca double, align 8
  %v20 = alloca double, align 8
  %v21 = alloca double, align 8
  store ptr %this, ptr %this.addr, align 8
  store double %a0, ptr %v19, align 8
  store double %a1, ptr %v20, align 8
  store double %a2, ptr %v21, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load double, ptr %v19, align 8
  store double %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = load double, ptr %v20, align 8
  store double %t4, ptr %t3, align 8
  %t5 = getelementptr inbounds i8, ptr %t1, i64 16
  %t6 = load double, ptr %v21, align 8
  store double %t6, ptr %t5, align 8
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0?$V3@N@@QEAA@NNN@Z" = comdat any

define linkonce_odr dso_local ptr @"??0F3@@QEAA@AEBU?$V3@N@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %m0 = alloca [12 x i8], align 4
  %this.addr = alloca ptr, align 8
  %v29 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v29, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v29, align 8
  %t2 = call ptr @"??$?0N@?$V3@M@@QEAA@AEBU?$V3@N@@@Z"(ptr %m0, ptr %t1)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t0, ptr align 4 %m0, i64 12, i1 false)
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0F3@@QEAA@AEBU?$V3@N@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$V3@M@@QEAA@MMM@Z"(ptr %this, float %a0, float %a1, float %a2) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v19 = alloca float, align 4
  %v20 = alloca float, align 4
  %v21 = alloca float, align 4
  store ptr %this, ptr %this.addr, align 8
  store float %a0, ptr %v19, align 4
  store float %a1, ptr %v20, align 4
  store float %a2, ptr %v21, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load float, ptr %v19, align 4
  store float %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  %t4 = load float, ptr %v20, align 4
  store float %t4, ptr %t3, align 4
  %t5 = getelementptr inbounds i8, ptr %t1, i64 8
  %t6 = load float, ptr %v21, align 4
  store float %t6, ptr %t5, align 4
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0?$V3@M@@QEAA@MMM@Z" = comdat any

define linkonce_odr dso_local ptr @"??0F3@@QEAA@AEBU?$V3@M@@H@Z"(ptr %this, ptr %a0, i32 %a1) comdat {
L0:
  %m0 = alloca [12 x i8], align 4
  %this.addr = alloca ptr, align 8
  %v31 = alloca ptr, align 8
  %v32 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v31, align 8
  store i32 %a1, ptr %v32, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v31, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %t1, i64 12, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t0, ptr align 4 %m0, i64 12, i1 false)
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0F3@@QEAA@AEBU?$V3@M@@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0N@?$V3@M@@QEAA@AEBU?$V3@N@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v24 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v24, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v24, align 8
  %t3 = load double, ptr %t2, align 8
  %t4 = fptrunc double %t3 to float
  store float %t4, ptr %t1, align 4
  %t5 = getelementptr inbounds i8, ptr %t1, i64 4
  %t6 = load ptr, ptr %v24, align 8
  %t7 = getelementptr inbounds i8, ptr %t6, i64 8
  %t8 = load double, ptr %t7, align 8
  %t9 = fptrunc double %t8 to float
  store float %t9, ptr %t5, align 4
  %t10 = getelementptr inbounds i8, ptr %t1, i64 8
  %t11 = load ptr, ptr %v24, align 8
  %t12 = getelementptr inbounds i8, ptr %t11, i64 16
  %t13 = load double, ptr %t12, align 8
  %t14 = fptrunc double %t13 to float
  store float %t14, ptr %t10, align 4
  %t15 = load ptr, ptr %this.addr, align 8
  ret ptr %t15
}

$"??$?0N@?$V3@M@@QEAA@AEBU?$V3@N@@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

