target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local void @"?f1@@YA?AU?$CV@N$02@@MAEBU1@@Z"(ptr sret([16 x i8]) align 8 %ret, float %a0, ptr %a1) {
L0:
  %m0 = alloca [16 x i8], align 8
  %v51 = alloca float, align 4
  %v52 = alloca ptr, align 8
  store float %a0, ptr %v51, align 4
  store ptr %a1, ptr %v52, align 8
  %t0 = load float, ptr %v51, align 4
  %t1 = load ptr, ptr %v52, align 8
  call void @"??$?DNM@@YA?AU?$V@N@@MAEBU0@@Z"(ptr sret([16 x i8]) align 8 %m0, float %t0, ptr %t1)
  %t2 = call ptr @"??0?$CV@N$02@@QEAA@AEBU?$V@N@@@Z"(ptr %ret, ptr %m0)
  ret void
}

define dso_local void @"?f2@@YA?AU?$CV@M$02@@MAEBU?$CV@N$02@@@Z"(ptr sret([8 x i8]) align 4 %ret, float %a0, ptr %a1) {
L0:
  %m0 = alloca [16 x i8], align 8
  %v54 = alloca float, align 4
  %v55 = alloca ptr, align 8
  %v57 = alloca [8 x i8], align 4
  store float %a0, ptr %v54, align 4
  store ptr %a1, ptr %v55, align 8
  %t0 = load float, ptr %v54, align 4
  %t1 = load ptr, ptr %v55, align 8
  call void @"??$?DNM@@YA?AU?$V@N@@MAEBU0@@Z"(ptr sret([16 x i8]) align 8 %m0, float %t0, ptr %t1)
  %t2 = call ptr @"??0?$CV@M$02@@QEAA@AEBU?$V@N@@@Z"(ptr %v57, ptr %m0)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %ret, ptr align 4 %v57, i64 8, i1 false)
  ret void
}

define dso_local void @"?f3@@YA?AU?$CV@M$02@@MAEBU1@@Z"(ptr sret([8 x i8]) align 4 %ret, float %a0, ptr %a1) {
L0:
  %v58 = alloca float, align 4
  %v59 = alloca ptr, align 8
  store float %a0, ptr %v58, align 4
  store ptr %a1, ptr %v59, align 8
  %t0 = load float, ptr %v58, align 4
  %t1 = load ptr, ptr %v59, align 8
  call void @"??$?DM@@YA?AU?$CV@M$02@@MAEBU0@@Z"(ptr sret([8 x i8]) align 4 %ret, float %t0, ptr %t1)
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [8 x i8], align 4
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [8 x i8], align 4
  %m4 = alloca [8 x i8], align 4
  %v62 = alloca [16 x i8], align 8
  %v63 = alloca [8 x i8], align 4
  %t0 = sitofp i32 1 to double
  %t1 = sitofp i32 2 to double
  %t2 = call ptr @"??0?$V@N@@QEAA@NN@Z"(ptr %m0, double %t0, double %t1)
  %t3 = call ptr @"??0?$CV@N$02@@QEAA@AEBU?$V@N@@@Z"(ptr %v62, ptr %m0)
  %t4 = sitofp i32 3 to float
  %t5 = sitofp i32 4 to float
  %t6 = call ptr @"??0?$V@M@@QEAA@MM@Z"(ptr %m1, float %t4, float %t5)
  %t7 = call ptr @"??0?$CV@M$02@@QEAA@AEBU?$V@M@@@Z"(ptr %v63, ptr %m1)
  %t8 = sitofp i32 2 to float
  call void @"?f1@@YA?AU?$CV@N$02@@MAEBU1@@Z"(ptr sret([16 x i8]) align 8 %m2, float %t8, ptr %v62)
  %t9 = getelementptr inbounds i8, ptr %m2, i64 8
  %t10 = load double, ptr %t9, align 8
  %t11 = fptosi double %t10 to i32
  %t12 = sitofp i32 3 to float
  call void @"?f2@@YA?AU?$CV@M$02@@MAEBU?$CV@N$02@@@Z"(ptr sret([8 x i8]) align 4 %m3, float %t12, ptr %v62)
  %t13 = load float, ptr %m3, align 4
  %t14 = fptosi float %t13 to i32
  %t15 = mul nsw i32 %t14, 10
  %t16 = add nsw i32 %t11, %t15
  %t17 = sitofp i32 2 to float
  call void @"?f3@@YA?AU?$CV@M$02@@MAEBU1@@Z"(ptr sret([8 x i8]) align 4 %m4, float %t17, ptr %v63)
  %t18 = load float, ptr %m4, align 4
  %t19 = fptosi float %t18 to i32
  %t20 = mul nsw i32 %t19, 100
  %t21 = add nsw i32 %t16, %t20
  ret i32 %t21
}

define linkonce_odr dso_local void @"??$?DNM@@YA?AU?$V@N@@MAEBU0@@Z"(ptr sret([16 x i8]) align 8 %ret, float %a0, ptr %a1) comdat {
L0:
  %v41 = alloca float, align 4
  %v42 = alloca ptr, align 8
  store float %a0, ptr %v41, align 4
  store ptr %a1, ptr %v42, align 8
  %t0 = load ptr, ptr %v42, align 8
  %t1 = load double, ptr %t0, align 8
  %t2 = load float, ptr %v41, align 4
  %t3 = fpext float %t2 to double
  %t4 = fmul double %t1, %t3
  %t5 = load ptr, ptr %v42, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 8
  %t7 = load double, ptr %t6, align 8
  %t8 = load float, ptr %v41, align 4
  %t9 = fpext float %t8 to double
  %t10 = fmul double %t7, %t9
  %t11 = call ptr @"??0?$V@N@@QEAA@NN@Z"(ptr %ret, double %t4, double %t10)
  ret void
}

$"??$?DNM@@YA?AU?$V@N@@MAEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$CV@N$02@@QEAA@AEBU?$V@N@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v30 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v30, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v30, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %t0, ptr align 8 %t1, i64 16, i1 false)
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$CV@N$02@@QEAA@AEBU?$V@N@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$CV@M$02@@QEAA@AEBU?$V@N@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v37 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v37, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v37, align 8
  %t2 = load double, ptr %t1, align 8
  %t3 = fptrunc double %t2 to float
  %t4 = load ptr, ptr %v37, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 8
  %t6 = load double, ptr %t5, align 8
  %t7 = fptrunc double %t6 to float
  %t8 = call ptr @"??0?$V@M@@QEAA@MM@Z"(ptr %t0, float %t3, float %t7)
  %t9 = load ptr, ptr %this.addr, align 8
  %t10 = load ptr, ptr %this.addr, align 8
  ret ptr %t10
}

$"??0?$CV@M$02@@QEAA@AEBU?$V@N@@@Z" = comdat any

define linkonce_odr dso_local void @"??$?DM@@YA?AU?$CV@M$02@@MAEBU0@@Z"(ptr sret([8 x i8]) align 4 %ret, float %a0, ptr %a1) comdat {
L0:
  %v46 = alloca float, align 4
  %v47 = alloca ptr, align 8
  %v50 = alloca [8 x i8], align 4
  store float %a0, ptr %v46, align 4
  store ptr %a1, ptr %v47, align 8
  %t0 = load ptr, ptr %v47, align 8
  %t1 = load float, ptr %t0, align 4
  %t2 = load float, ptr %v46, align 4
  %t3 = fmul float %t1, %t2
  %t4 = sitofp i32 100 to float
  %t5 = fmul float %t3, %t4
  store float %t5, ptr %v50, align 4
  %t6 = load ptr, ptr %v47, align 8
  %t7 = getelementptr inbounds i8, ptr %t6, i64 4
  %t8 = load float, ptr %t7, align 4
  %t9 = load float, ptr %v46, align 4
  %t10 = fmul float %t8, %t9
  %t11 = sitofp i32 100 to float
  %t12 = fmul float %t10, %t11
  %t13 = getelementptr inbounds i8, ptr %v50, i64 4
  store float %t12, ptr %t13, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %ret, ptr align 4 %v50, i64 8, i1 false)
  ret void
}

$"??$?DM@@YA?AU?$CV@M$02@@MAEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$V@N@@QEAA@NN@Z"(ptr %this, double %a0, double %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v18 = alloca double, align 8
  %v19 = alloca double, align 8
  store ptr %this, ptr %this.addr, align 8
  store double %a0, ptr %v18, align 8
  store double %a1, ptr %v19, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load double, ptr %v18, align 8
  store double %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = load double, ptr %v19, align 8
  store double %t4, ptr %t3, align 8
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0?$V@N@@QEAA@NN@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$V@M@@QEAA@MM@Z"(ptr %this, float %a0, float %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v18 = alloca float, align 4
  %v19 = alloca float, align 4
  store ptr %this, ptr %this.addr, align 8
  store float %a0, ptr %v18, align 4
  store float %a1, ptr %v19, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load float, ptr %v18, align 4
  store float %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  %t4 = load float, ptr %v19, align 4
  store float %t4, ptr %t3, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0?$V@M@@QEAA@MM@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$CV@M$02@@QEAA@AEBU?$V@M@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v35 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v35, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v35, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t0, ptr align 4 %t1, i64 8, i1 false)
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$CV@M$02@@QEAA@AEBU?$V@M@@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

