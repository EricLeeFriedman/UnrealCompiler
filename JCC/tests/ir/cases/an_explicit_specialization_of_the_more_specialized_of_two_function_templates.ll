target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v39 = alloca [16 x i8], align 8
  %v40 = alloca [16 x i8], align 8
  %v41 = alloca [16 x i8], align 8
  %v42 = alloca [16 x i8], align 8
  %v43 = alloca [16 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v39, i8 0, i64 16, i1 false)
  %t0 = sitofp i32 0 to double
  store double %t0, ptr %v39, align 8
  %t1 = getelementptr inbounds i8, ptr %v39, i64 8
  %t2 = sitofp i32 0 to double
  store double %t2, ptr %t1, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v40, i8 0, i64 16, i1 false)
  %t3 = sitofp i32 10 to double
  store double %t3, ptr %v40, align 8
  %t4 = getelementptr inbounds i8, ptr %v40, i64 8
  %t5 = sitofp i32 20 to double
  store double %t5, ptr %t4, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v41, i8 0, i64 16, i1 false)
  store double 0x3FE0000000000000, ptr %v41, align 8
  %t6 = getelementptr inbounds i8, ptr %v41, i64 8
  store double 0x3FD0000000000000, ptr %t6, align 8
  call void @"??$Tern@UV2@@@@YA?AUV2@@AEBU0@00@Z"(ptr sret([16 x i8]) align 8 %v42, ptr %v39, ptr %v40, ptr %v41)
  store double 0x3FE0000000000000, ptr %m0, align 8
  call void @"??$Lerp@N@@YA?AUV2@@AEBU0@0AEBN@Z"(ptr sret([16 x i8]) align 8 %v43, ptr %v39, ptr %v40, ptr %m0)
  %t7 = load double, ptr %v42, align 8
  %t8 = getelementptr inbounds i8, ptr %v42, i64 8
  %t9 = load double, ptr %t8, align 8
  %t10 = sitofp i32 10 to double
  %t11 = fmul double %t9, %t10
  %t12 = fadd double %t7, %t11
  %t13 = load double, ptr %v43, align 8
  %t14 = sitofp i32 100 to double
  %t15 = fmul double %t13, %t14
  %t16 = fadd double %t12, %t15
  %t17 = getelementptr inbounds i8, ptr %v43, i64 8
  %t18 = load double, ptr %t17, align 8
  %t19 = sitofp i32 1000 to double
  %t20 = fmul double %t18, %t19
  %t21 = fadd double %t16, %t20
  %t22 = fptosi double %t21 to i32
  ret i32 %t22
}

define linkonce_odr dso_local void @"??$Tern@UV2@@@@YA?AUV2@@AEBU0@00@Z"(ptr sret([16 x i8]) align 8 %ret, ptr %a0, ptr %a1, ptr %a2) comdat {
L0:
  %v33 = alloca ptr, align 8
  %v34 = alloca ptr, align 8
  %v35 = alloca ptr, align 8
  store ptr %a0, ptr %v33, align 8
  store ptr %a1, ptr %v34, align 8
  store ptr %a2, ptr %v35, align 8
  %t0 = load ptr, ptr %v35, align 8
  %t1 = load ptr, ptr %v34, align 8
  %t2 = load ptr, ptr %v33, align 8
  call void @"??$Lerp@UV2@@@@YA?AUV2@@AEBU0@00@Z"(ptr sret([16 x i8]) align 8 %ret, ptr %t2, ptr %t1, ptr %t0)
  ret void
}

$"??$Tern@UV2@@@@YA?AUV2@@AEBU0@00@Z" = comdat any

define linkonce_odr dso_local void @"??$Lerp@N@@YA?AUV2@@AEBU0@0AEBN@Z"(ptr sret([16 x i8]) align 8 %ret, ptr %a0, ptr %a1, ptr %a2) comdat {
L0:
  %v23 = alloca ptr, align 8
  %v24 = alloca ptr, align 8
  %v25 = alloca ptr, align 8
  store ptr %a0, ptr %v23, align 8
  store ptr %a1, ptr %v24, align 8
  store ptr %a2, ptr %v25, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %ret, i8 0, i64 16, i1 false)
  %t0 = load ptr, ptr %v25, align 8
  %t1 = load ptr, ptr %v24, align 8
  %t2 = load ptr, ptr %v23, align 8
  %t3 = call double @"??$Lerp@NN@@YANAEBN00@Z"(ptr %t2, ptr %t1, ptr %t0)
  store double %t3, ptr %ret, align 8
  %t4 = getelementptr inbounds i8, ptr %ret, i64 8
  %t5 = load ptr, ptr %v25, align 8
  %t6 = load ptr, ptr %v24, align 8
  %t7 = getelementptr inbounds i8, ptr %t6, i64 8
  %t8 = load ptr, ptr %v23, align 8
  %t9 = getelementptr inbounds i8, ptr %t8, i64 8
  %t10 = call double @"??$Lerp@NN@@YANAEBN00@Z"(ptr %t9, ptr %t7, ptr %t5)
  store double %t10, ptr %t4, align 8
  ret void
}

$"??$Lerp@N@@YA?AUV2@@AEBU0@0AEBN@Z" = comdat any

define linkonce_odr dso_local void @"??$Lerp@UV2@@@@YA?AUV2@@AEBU0@00@Z"(ptr sret([16 x i8]) align 8 %ret, ptr %a0, ptr %a1, ptr %a2) comdat {
L0:
  %v28 = alloca ptr, align 8
  %v29 = alloca ptr, align 8
  %v30 = alloca ptr, align 8
  store ptr %a0, ptr %v28, align 8
  store ptr %a1, ptr %v29, align 8
  store ptr %a2, ptr %v30, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %ret, i8 0, i64 16, i1 false)
  %t0 = load ptr, ptr %v30, align 8
  %t1 = load ptr, ptr %v29, align 8
  %t2 = load ptr, ptr %v28, align 8
  %t3 = call double @"??$Lerp@NN@@YANAEBN00@Z"(ptr %t2, ptr %t1, ptr %t0)
  store double %t3, ptr %ret, align 8
  %t4 = getelementptr inbounds i8, ptr %ret, i64 8
  %t5 = load ptr, ptr %v30, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 8
  %t7 = load ptr, ptr %v29, align 8
  %t8 = getelementptr inbounds i8, ptr %t7, i64 8
  %t9 = load ptr, ptr %v28, align 8
  %t10 = getelementptr inbounds i8, ptr %t9, i64 8
  %t11 = call double @"??$Lerp@NN@@YANAEBN00@Z"(ptr %t10, ptr %t8, ptr %t6)
  store double %t11, ptr %t4, align 8
  ret void
}

$"??$Lerp@UV2@@@@YA?AUV2@@AEBU0@00@Z" = comdat any

define linkonce_odr dso_local double @"??$Lerp@NN@@YANAEBN00@Z"(ptr %a0, ptr %a1, ptr %a2) comdat {
L0:
  %v17 = alloca ptr, align 8
  %v18 = alloca ptr, align 8
  %v19 = alloca ptr, align 8
  store ptr %a0, ptr %v17, align 8
  store ptr %a1, ptr %v18, align 8
  store ptr %a2, ptr %v19, align 8
  %t0 = load ptr, ptr %v17, align 8
  %t1 = load double, ptr %t0, align 8
  %t2 = load ptr, ptr %v18, align 8
  %t3 = load double, ptr %t2, align 8
  %t4 = load ptr, ptr %v17, align 8
  %t5 = load double, ptr %t4, align 8
  %t6 = fsub double %t3, %t5
  %t7 = load ptr, ptr %v19, align 8
  %t8 = load double, ptr %t7, align 8
  %t9 = fmul double %t6, %t8
  %t10 = fadd double %t1, %t9
  ret double %t10
}

$"??$Lerp@NN@@YANAEBN00@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

