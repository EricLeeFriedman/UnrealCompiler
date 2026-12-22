target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local double @"?y_of@@YANAEBU?$TV2@N@@@Z"(ptr %a0) {
L0:
  %v60 = alloca ptr, align 8
  store ptr %a0, ptr %v60, align 8
  %t0 = load ptr, ptr %v60, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load double, ptr %t1, align 8
  ret double %t2
}

define dso_local void @"?returned@@YA?AU?$TV2@N@@AEBUMargin@@@Z"(ptr sret([16 x i8]) align 8 %ret, ptr %a0) {
L0:
  %m0 = alloca [8 x i8], align 4
  %v62 = alloca ptr, align 8
  store ptr %a0, ptr %v62, align 8
  %t0 = load ptr, ptr %v62, align 8
  call void @"?size@Margin@@QEBA?AUDep@@XZ"(ptr %t0, ptr sret([8 x i8]) align 4 %m0)
  call void @"??BDep@@QEBA?AU?$TV2@N@@XZ"(ptr %m0, ptr sret([16 x i8]) align 8 %ret)
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [8 x i8], align 4
  %m2 = alloca [8 x i8], align 4
  %m3 = alloca [8 x i8], align 4
  %m4 = alloca [16 x i8], align 8
  %m5 = alloca [8 x i8], align 4
  %m6 = alloca [8 x i8], align 4
  %m7 = alloca [16 x i8], align 8
  %m8 = alloca [8 x i8], align 4
  %m9 = alloca [16 x i8], align 8
  %m10 = alloca [8 x i8], align 4
  %m11 = alloca [16 x i8], align 8
  %v65 = alloca [8 x i8], align 4
  %v66 = alloca [16 x i8], align 4
  %v67 = alloca ptr, align 8
  %v68 = alloca ptr, align 8
  %v69 = alloca [16 x i8], align 8
  %v70 = alloca ptr, align 8
  %v71 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v65, i8 0, i64 8, i1 false)
  %t0 = sitofp i32 1 to float
  %t1 = sitofp i32 3 to float
  %t2 = call ptr @"??0Dep@@QEAA@MM@Z"(ptr %v65, float %t0, float %t1)
  call void @llvm.memset.p0.i64(ptr align 4 %v66, i8 0, i64 16, i1 false)
  %t3 = sitofp i32 1 to float
  store float %t3, ptr %v66, align 4
  %t4 = getelementptr inbounds i8, ptr %v66, i64 4
  %t5 = sitofp i32 2 to float
  store float %t5, ptr %t4, align 4
  %t6 = getelementptr inbounds i8, ptr %v66, i64 8
  %t7 = sitofp i32 0 to float
  store float %t7, ptr %t6, align 4
  %t8 = getelementptr inbounds i8, ptr %v66, i64 12
  %t9 = sitofp i32 2 to float
  store float %t9, ptr %t8, align 4
  call void @"?get@W@@QEBA?AUDep@@XZ"(ptr %v65, ptr sret([8 x i8]) align 4 %m2)
  call void @"?size@Margin@@QEBA?AUDep@@XZ"(ptr %v66, ptr sret([8 x i8]) align 4 %m3)
  call void @"??H@YA?AUDep@@AEBU0@0@Z"(ptr sret([8 x i8]) align 4 %m1, ptr %m2, ptr %m3)
  call void @"??BDep@@QEBA?AU?$TV2@N@@XZ"(ptr %m1, ptr sret([16 x i8]) align 8 %m0)
  store ptr %m0, ptr %v67, align 8
  call void @"?get@W@@QEBA?AUDep@@XZ"(ptr %v65, ptr sret([8 x i8]) align 4 %m5)
  call void @"??BDep@@QEBA?AU?$TV2@N@@XZ"(ptr %m5, ptr sret([16 x i8]) align 8 %m4)
  store ptr %m4, ptr %v68, align 8
  call void @"?size@Margin@@QEBA?AUDep@@XZ"(ptr %v66, ptr sret([8 x i8]) align 4 %m6)
  call void @"??BDep@@QEBA?AU?$TV2@N@@XZ"(ptr %m6, ptr sret([16 x i8]) align 8 %v69)
  call void @"?size@Margin@@QEBA?AUDep@@XZ"(ptr %v66, ptr sret([8 x i8]) align 4 %m8)
  call void @"??BDep@@QEBA?AU?$TV2@N@@XZ"(ptr %m8, ptr sret([16 x i8]) align 8 %m7)
  store ptr %m7, ptr %v70, align 8
  call void @"?get@W@@QEBA?AUDep@@XZ"(ptr %v65, ptr sret([8 x i8]) align 4 %m10)
  call void @"??BDep@@QEBA?AU?$TV2@N@@XZ"(ptr %m10, ptr sret([16 x i8]) align 8 %m9)
  %t10 = call double @"?y_of@@YANAEBU?$TV2@N@@@Z"(ptr %m9)
  %t11 = fptosi double %t10 to i32
  call void @"?returned@@YA?AU?$TV2@N@@AEBUMargin@@@Z"(ptr sret([16 x i8]) align 8 %m11, ptr %v66)
  %t12 = getelementptr inbounds i8, ptr %m11, i64 8
  %t13 = load double, ptr %t12, align 8
  %t14 = fptosi double %t13 to i32
  %t15 = mul nsw i32 %t14, 10
  %t16 = add nsw i32 %t11, %t15
  %t17 = load ptr, ptr %v70, align 8
  %t18 = load double, ptr %t17, align 8
  %t19 = fptosi double %t18 to i32
  %t20 = mul nsw i32 %t19, 100
  %t21 = add nsw i32 %t16, %t20
  store i32 %t21, ptr %v71, align 4
  %t22 = load i32, ptr %v71, align 4
  %t23 = mul nsw i32 %t22, 10000
  %t24 = load ptr, ptr %v67, align 8
  %t25 = load double, ptr %t24, align 8
  %t26 = fptosi double %t25 to i32
  %t27 = mul nsw i32 %t26, 1000
  %t28 = add nsw i32 %t23, %t27
  %t29 = load ptr, ptr %v67, align 8
  %t30 = getelementptr inbounds i8, ptr %t29, i64 8
  %t31 = load double, ptr %t30, align 8
  %t32 = fptosi double %t31 to i32
  %t33 = mul nsw i32 %t32, 100
  %t34 = add nsw i32 %t28, %t33
  %t35 = load ptr, ptr %v68, align 8
  %t36 = getelementptr inbounds i8, ptr %t35, i64 8
  %t37 = load double, ptr %t36, align 8
  %t38 = fptosi double %t37 to i32
  %t39 = mul nsw i32 %t38, 10
  %t40 = add nsw i32 %t34, %t39
  %t41 = load double, ptr %v69, align 8
  %t42 = fptosi double %t41 to i32
  %t43 = add nsw i32 %t40, %t42
  ret i32 %t43
}

define linkonce_odr dso_local void @"?size@Margin@@QEBA?AUDep@@XZ"(ptr %this, ptr sret([8 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load float, ptr %t0, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  %t4 = load float, ptr %t3, align 4
  %t5 = fadd float %t1, %t4
  %t6 = load ptr, ptr %this.addr, align 8
  %t7 = getelementptr inbounds i8, ptr %t6, i64 4
  %t8 = load float, ptr %t7, align 4
  %t9 = load ptr, ptr %this.addr, align 8
  %t10 = getelementptr inbounds i8, ptr %t9, i64 12
  %t11 = load float, ptr %t10, align 4
  %t12 = fadd float %t8, %t11
  %t13 = call ptr @"??0Dep@@QEAA@MM@Z"(ptr %ret, float %t5, float %t12)
  ret void
}

$"?size@Margin@@QEBA?AUDep@@XZ" = comdat any

define linkonce_odr dso_local void @"??BDep@@QEBA?AU?$TV2@N@@XZ"(ptr %this, ptr sret([16 x i8]) align 8 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load float, ptr %t0, align 4
  %t2 = fpext float %t1 to double
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 4
  %t5 = load float, ptr %t4, align 4
  %t6 = fpext float %t5 to double
  %t7 = call ptr @"??0?$TV2@N@@QEAA@NN@Z"(ptr %ret, double %t2, double %t6)
  ret void
}

$"??BDep@@QEBA?AU?$TV2@N@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Dep@@QEAA@MM@Z"(ptr %this, float %a0, float %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v42 = alloca float, align 4
  %v43 = alloca float, align 4
  store ptr %this, ptr %this.addr, align 8
  store float %a0, ptr %v42, align 4
  store float %a1, ptr %v43, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load float, ptr %v42, align 4
  %t2 = load float, ptr %v43, align 4
  %t3 = call ptr @"??0?$TV2@M@@QEAA@MM@Z"(ptr %t0, float %t1, float %t2)
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Dep@@QEAA@MM@Z" = comdat any

define linkonce_odr dso_local void @"?get@W@@QEBA?AUDep@@XZ"(ptr %this, ptr sret([8 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %ret, ptr align 4 %t0, i64 8, i1 false)
  ret void
}

$"?get@W@@QEBA?AUDep@@XZ" = comdat any

define linkonce_odr dso_local void @"??H@YA?AUDep@@AEBU0@0@Z"(ptr sret([8 x i8]) align 4 %ret, ptr %a0, ptr %a1) comdat {
L0:
  %m0 = alloca [8 x i8], align 4
  %v46 = alloca ptr, align 8
  %v47 = alloca ptr, align 8
  store ptr %a0, ptr %v46, align 8
  store ptr %a1, ptr %v47, align 8
  %t0 = load ptr, ptr %v46, align 8
  %t1 = load ptr, ptr %v47, align 8
  call void @"??H?$TV2@M@@QEBA?AU0@AEBU0@@Z"(ptr %t0, ptr sret([8 x i8]) align 4 %m0, ptr %t1)
  %t2 = load i64, ptr %m0, align 4
  %t3 = call ptr @"??0Dep@@QEAA@U?$TV2@M@@@Z"(ptr %ret, i64 %t2)
  ret void
}

$"??H@YA?AUDep@@AEBU0@0@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$TV2@N@@QEAA@NN@Z"(ptr %this, double %a0, double %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v24 = alloca double, align 8
  %v25 = alloca double, align 8
  store ptr %this, ptr %this.addr, align 8
  store double %a0, ptr %v24, align 8
  store double %a1, ptr %v25, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load double, ptr %v24, align 8
  store double %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = load double, ptr %v25, align 8
  store double %t4, ptr %t3, align 8
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0?$TV2@N@@QEAA@NN@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$TV2@M@@QEAA@MM@Z"(ptr %this, float %a0, float %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v24 = alloca float, align 4
  %v25 = alloca float, align 4
  store ptr %this, ptr %this.addr, align 8
  store float %a0, ptr %v24, align 4
  store float %a1, ptr %v25, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load float, ptr %v24, align 4
  store float %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  %t4 = load float, ptr %v25, align 4
  store float %t4, ptr %t3, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0?$TV2@M@@QEAA@MM@Z" = comdat any

define linkonce_odr dso_local void @"??H?$TV2@M@@QEBA?AU0@AEBU0@@Z"(ptr %this, ptr sret([8 x i8]) align 4 %ret, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v29 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v29, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load float, ptr %t0, align 4
  %t2 = load ptr, ptr %v29, align 8
  %t3 = load float, ptr %t2, align 4
  %t4 = fadd float %t1, %t3
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 4
  %t7 = load float, ptr %t6, align 4
  %t8 = load ptr, ptr %v29, align 8
  %t9 = getelementptr inbounds i8, ptr %t8, i64 4
  %t10 = load float, ptr %t9, align 4
  %t11 = fadd float %t7, %t10
  %t12 = call ptr @"??0?$TV2@M@@QEAA@MM@Z"(ptr %ret, float %t4, float %t11)
  ret void
}

$"??H?$TV2@M@@QEBA?AU0@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Dep@@QEAA@U?$TV2@M@@@Z"(ptr %this, i64 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v40 = alloca [8 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v40, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t0, ptr align 4 %v40, i64 8, i1 false)
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0Dep@@QEAA@U?$TV2@M@@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

