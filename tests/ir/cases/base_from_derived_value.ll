target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local float @"?by_value@@YAMUV2@@@Z"(i64 %a0) {
L0:
  %v47 = alloca [8 x i8], align 4
  store i64 %a0, ptr %v47, align 4
  %t0 = load float, ptr %v47, align 4
  %t1 = sitofp i32 10 to float
  %t2 = fmul float %t0, %t1
  %t3 = getelementptr inbounds i8, ptr %v47, i64 4
  %t4 = load float, ptr %t3, align 4
  %t5 = fadd float %t2, %t4
  ret float %t5
}

define dso_local void @"?slice@@YA?AUV2@@AEBUBoth@@@Z"(ptr sret([8 x i8]) align 4 %ret, ptr %a0) {
L0:
  %v49 = alloca ptr, align 8
  %v51 = alloca [8 x i8], align 4
  store ptr %a0, ptr %v49, align 8
  %t0 = load ptr, ptr %v49, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v51, ptr align 4 %t1, i64 8, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %ret, ptr align 4 %v51, i64 8, i1 false)
  ret void
}

define dso_local void @"?slice_temp@@YA?AUV2@@XZ"(ptr sret([8 x i8]) align 4 %ret) {
L0:
  %m0 = alloca [16 x i8], align 4
  %v53 = alloca [8 x i8], align 4
  %t0 = sitofp i32 5 to float
  %t1 = sitofp i32 6 to float
  %t2 = call ptr @"??0Both@@QEAA@MM@Z"(ptr %m0, float %t0, float %t1)
  %t3 = getelementptr inbounds i8, ptr %m0, i64 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v53, ptr align 4 %t3, i64 8, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %ret, ptr align 4 %v53, i64 8, i1 false)
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [8 x i8], align 4
  %v55 = alloca [8 x i8], align 4
  %v56 = alloca [8 x i8], align 4
  %v57 = alloca [8 x i8], align 4
  %v58 = alloca [16 x i8], align 4
  %v59 = alloca [8 x i8], align 4
  %v60 = alloca [8 x i8], align 4
  %t0 = sitofp i32 1 to float
  %t1 = sitofp i32 2 to float
  %t2 = call ptr @"??0V2@@QEAA@MM@Z"(ptr %v55, float %t0, float %t1)
  %t3 = call ptr @"??0D2@@QEAA@MM@Z"(ptr %v56, float 0x4008000000000000, float 0x4010000000000000)
  %t4 = call ptr @"??0D2@@QEAA@MM@Z"(ptr %v57, float 0x4024000000000000, float 0x4034000000000000)
  %t5 = sitofp i32 7 to float
  %t6 = sitofp i32 8 to float
  %t7 = call ptr @"??0Both@@QEAA@MM@Z"(ptr %v58, float %t5, float %t6)
  %t8 = call ptr @"??Y@YAAEAUV2@@AEAU0@AEBUD2@@@Z"(ptr %v55, ptr %v56)
  %t9 = call ptr @"??Z@YAAEAUD2@@AEAU0@AEBU0@@Z"(ptr %v57, ptr %v56)
  call void @"?slice@@YA?AUV2@@AEBUBoth@@@Z"(ptr sret([8 x i8]) align 4 %v59, ptr %v58)
  call void @"?slice_temp@@YA?AUV2@@XZ"(ptr sret([8 x i8]) align 4 %v60)
  %t10 = load float, ptr %v55, align 4
  %t11 = getelementptr inbounds i8, ptr %v55, i64 4
  %t12 = load float, ptr %t11, align 4
  %t13 = sitofp i32 10 to float
  %t14 = fmul float %t12, %t13
  %t15 = fadd float %t10, %t14
  %t16 = load float, ptr %v57, align 4
  %t17 = sitofp i32 100 to float
  %t18 = fmul float %t16, %t17
  %t19 = fadd float %t15, %t18
  %t20 = getelementptr inbounds i8, ptr %v57, i64 4
  %t21 = load float, ptr %t20, align 4
  %t22 = sitofp i32 1000 to float
  %t23 = fmul float %t21, %t22
  %t24 = fadd float %t19, %t23
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %v56, i64 8, i1 false)
  %t25 = load i64, ptr %m0, align 4
  %t26 = call float @"?by_value@@YAMUV2@@@Z"(i64 %t25)
  %t27 = fadd float %t24, %t26
  %t28 = getelementptr inbounds i8, ptr %v58, i64 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m1, ptr align 4 %t28, i64 8, i1 false)
  %t29 = load i64, ptr %m1, align 4
  %t30 = call float @"?by_value@@YAMUV2@@@Z"(i64 %t29)
  %t31 = sitofp i32 3 to float
  %t32 = fmul float %t30, %t31
  %t33 = fadd float %t27, %t32
  %t34 = load float, ptr %v59, align 4
  %t35 = fadd float %t33, %t34
  %t36 = getelementptr inbounds i8, ptr %v59, i64 4
  %t37 = load float, ptr %t36, align 4
  %t38 = fadd float %t35, %t37
  %t39 = load float, ptr %v60, align 4
  %t40 = sitofp i32 7 to float
  %t41 = fmul float %t39, %t40
  %t42 = fadd float %t38, %t41
  %t43 = getelementptr inbounds i8, ptr %v60, i64 4
  %t44 = load float, ptr %t43, align 4
  %t45 = fadd float %t42, %t44
  %t46 = fptosi float %t45 to i32
  ret i32 %t46
}

define linkonce_odr dso_local ptr @"??0Both@@QEAA@MM@Z"(ptr %this, float %a0, float %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v44 = alloca float, align 4
  %v45 = alloca float, align 4
  store ptr %this, ptr %this.addr, align 8
  store float %a0, ptr %v44, align 4
  store float %a1, ptr %v45, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  %t2 = load float, ptr %v44, align 4
  %t3 = load float, ptr %v45, align 4
  %t4 = call ptr @"??0V2@@QEAA@MM@Z"(ptr %t1, float %t2, float %t3)
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t6, align 4
  %t7 = load ptr, ptr %this.addr, align 8
  %t8 = getelementptr inbounds i8, ptr %t7, i64 12
  store i32 2, ptr %t8, align 4
  %t9 = load ptr, ptr %this.addr, align 8
  ret ptr %t9
}

$"??0Both@@QEAA@MM@Z" = comdat any

define linkonce_odr dso_local ptr @"??0V2@@QEAA@MM@Z"(ptr %this, float %a0, float %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v16 = alloca float, align 4
  %v17 = alloca float, align 4
  store ptr %this, ptr %this.addr, align 8
  store float %a0, ptr %v16, align 4
  store float %a1, ptr %v17, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load float, ptr %v16, align 4
  store float %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  %t4 = load float, ptr %v17, align 4
  store float %t4, ptr %t3, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0V2@@QEAA@MM@Z" = comdat any

define linkonce_odr dso_local ptr @"??0D2@@QEAA@MM@Z"(ptr %this, float %a0, float %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v29 = alloca float, align 4
  %v30 = alloca float, align 4
  store ptr %this, ptr %this.addr, align 8
  store float %a0, ptr %v29, align 4
  store float %a1, ptr %v30, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load float, ptr %v29, align 4
  %t2 = load float, ptr %v30, align 4
  %t3 = call ptr @"??0V2@@QEAA@MM@Z"(ptr %t0, float %t1, float %t2)
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0D2@@QEAA@MM@Z" = comdat any

define linkonce_odr dso_local ptr @"??Y@YAAEAUV2@@AEAU0@AEBUD2@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [8 x i8], align 4
  %m2 = alloca [8 x i8], align 4
  %v32 = alloca ptr, align 8
  %v33 = alloca ptr, align 8
  store ptr %a0, ptr %v32, align 8
  store ptr %a1, ptr %v33, align 8
  %t0 = load ptr, ptr %v32, align 8
  %t1 = load ptr, ptr %v33, align 8
  call void @"??H@YA?AUV2@@AEBU0@0@Z"(ptr sret([8 x i8]) align 4 %m2, ptr %t0, ptr %t1)
  %t2 = load i64, ptr %m2, align 4
  %t3 = call ptr @"??0D2@@QEAA@UV2@@@Z"(ptr %m1, i64 %t2)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %m1, i64 8, i1 false)
  %t4 = load ptr, ptr %v32, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t4, ptr align 4 %m0, i64 8, i1 false)
  %t5 = load ptr, ptr %v32, align 8
  ret ptr %t5
}

$"??Y@YAAEAUV2@@AEAU0@AEBUD2@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??Z@YAAEAUD2@@AEAU0@AEBU0@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [8 x i8], align 4
  %m2 = alloca [8 x i8], align 4
  %m3 = alloca [8 x i8], align 4
  %v35 = alloca ptr, align 8
  %v36 = alloca ptr, align 8
  store ptr %a0, ptr %v35, align 8
  store ptr %a1, ptr %v36, align 8
  %t0 = load ptr, ptr %v35, align 8
  %t1 = load float, ptr %t0, align 4
  %t2 = load ptr, ptr %v36, align 8
  %t3 = load float, ptr %t2, align 4
  %t4 = fsub float %t1, %t3
  %t5 = load ptr, ptr %v35, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 4
  %t7 = load float, ptr %t6, align 4
  %t8 = load ptr, ptr %v36, align 8
  %t9 = getelementptr inbounds i8, ptr %t8, i64 4
  %t10 = load float, ptr %t9, align 4
  %t11 = fsub float %t7, %t10
  %t12 = call ptr @"??0V2@@QEAA@MM@Z"(ptr %m3, float %t4, float %t11)
  %t13 = load i64, ptr %m3, align 4
  %t14 = call ptr @"??0D2@@QEAA@UV2@@@Z"(ptr %m2, i64 %t13)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m1, ptr align 4 %m2, i64 8, i1 false)
  %t15 = load i64, ptr %m1, align 4
  %t16 = call ptr @"??0D2@@QEAA@UV2@@@Z"(ptr %m0, i64 %t15)
  %t17 = load ptr, ptr %v35, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t17, ptr align 4 %m0, i64 8, i1 false)
  %t18 = load ptr, ptr %v35, align 8
  ret ptr %t18
}

$"??Z@YAAEAUD2@@AEAU0@AEBU0@@Z" = comdat any

define linkonce_odr dso_local void @"??H@YA?AUV2@@AEBU0@0@Z"(ptr sret([8 x i8]) align 4 %ret, ptr %a0, ptr %a1) comdat {
L0:
  %v21 = alloca ptr, align 8
  %v22 = alloca ptr, align 8
  store ptr %a0, ptr %v21, align 8
  store ptr %a1, ptr %v22, align 8
  %t0 = load ptr, ptr %v21, align 8
  %t1 = load float, ptr %t0, align 4
  %t2 = load ptr, ptr %v22, align 8
  %t3 = load float, ptr %t2, align 4
  %t4 = fadd float %t1, %t3
  %t5 = load ptr, ptr %v21, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 4
  %t7 = load float, ptr %t6, align 4
  %t8 = load ptr, ptr %v22, align 8
  %t9 = getelementptr inbounds i8, ptr %t8, i64 4
  %t10 = load float, ptr %t9, align 4
  %t11 = fadd float %t7, %t10
  %t12 = call ptr @"??0V2@@QEAA@MM@Z"(ptr %ret, float %t4, float %t11)
  ret void
}

$"??H@YA?AUV2@@AEBU0@0@Z" = comdat any

define linkonce_odr dso_local ptr @"??0D2@@QEAA@UV2@@@Z"(ptr %this, i64 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v27 = alloca [8 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v27, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t0, ptr align 4 %v27, i64 8, i1 false)
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0D2@@QEAA@UV2@@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

