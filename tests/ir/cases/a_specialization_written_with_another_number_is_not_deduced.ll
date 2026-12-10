target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v65 = alloca [16 x i8], align 4
  %v66 = alloca [16 x i8], align 4
  %v67 = alloca [16 x i8], align 4
  %v68 = alloca [4 x i8], align 4
  %v69 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v65, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v65, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v65, i8 0, i64 4, i1 false)
  %t0 = sitofp i32 1 to float
  store float %t0, ptr %v65, align 4
  %t1 = getelementptr inbounds i8, ptr %v65, i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %t1, i8 0, i64 4, i1 false)
  %t2 = sitofp i32 2 to float
  store float %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %v65, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t3, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %t3, i8 0, i64 4, i1 false)
  %t4 = sitofp i32 3 to float
  store float %t4, ptr %t3, align 4
  %t5 = getelementptr inbounds i8, ptr %t3, i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %t5, i8 0, i64 4, i1 false)
  %t6 = sitofp i32 4 to float
  store float %t6, ptr %t5, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v66, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v66, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v66, i8 0, i64 4, i1 false)
  %t7 = sitofp i32 5 to float
  store float %t7, ptr %v66, align 4
  %t8 = getelementptr inbounds i8, ptr %v66, i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %t8, i8 0, i64 4, i1 false)
  %t9 = sitofp i32 6 to float
  store float %t9, ptr %t8, align 4
  %t10 = getelementptr inbounds i8, ptr %v66, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t10, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %t10, i8 0, i64 4, i1 false)
  %t11 = sitofp i32 7 to float
  store float %t11, ptr %t10, align 4
  %t12 = getelementptr inbounds i8, ptr %t10, i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %t12, i8 0, i64 4, i1 false)
  %t13 = sitofp i32 8 to float
  store float %t13, ptr %t12, align 4
  call void @"??$?D$03M@@YA?AU?$Vec@$03M@@AEBU0@0@Z"(ptr sret([16 x i8]) align 4 %v67, ptr %v65, ptr %v66)
  call void @llvm.memset.p0.i64(ptr align 4 %v68, i8 0, i64 4, i1 false)
  store i32 2, ptr %v68, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v69, i8 0, i64 4, i1 false)
  store i32 1, ptr %v69, align 4
  %t14 = load float, ptr %v67, align 4
  %t15 = getelementptr inbounds i8, ptr %v67, i64 4
  %t16 = load float, ptr %t15, align 4
  %t17 = fadd float %t14, %t16
  %t18 = getelementptr inbounds i8, ptr %v67, i64 8
  %t19 = load float, ptr %t18, align 4
  %t20 = fadd float %t17, %t19
  %t21 = getelementptr inbounds i8, ptr %v67, i64 8
  %t22 = getelementptr inbounds i8, ptr %t21, i64 4
  %t23 = load float, ptr %t22, align 4
  %t24 = fadd float %t20, %t23
  %t25 = fptosi float %t24 to i32
  %t26 = call i32 @"??$width@$03@@YAHAEBU?$Bits@$03@@@Z"(ptr %v68)
  %t27 = add nsw i32 %t25, %t26
  %t28 = call i32 @"??$pick@$03@@YAHAEBU?$Bits@$03@@0@Z"(ptr %v68, ptr %v68)
  %t29 = add nsw i32 %t27, %t28
  %t30 = call i32 @"??$pick@$03U?$Bits@$04@@@@YAHAEBU?$Bits@$03@@AEBU?$Bits@$04@@@Z"(ptr %v68, ptr %v69)
  %t31 = mul nsw i32 %t30, 10
  %t32 = add nsw i32 %t29, %t31
  ret i32 %t32
}

define linkonce_odr dso_local void @"??$?D$03M@@YA?AU?$Vec@$03M@@AEBU0@0@Z"(ptr sret([16 x i8]) align 4 %ret, ptr %a0, ptr %a1) comdat {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [8 x i8], align 4
  %v36 = alloca ptr, align 8
  %v37 = alloca ptr, align 8
  store ptr %a0, ptr %v36, align 8
  store ptr %a1, ptr %v37, align 8
  %t0 = load ptr, ptr %v36, align 8
  %t1 = load ptr, ptr %v37, align 8
  %t2 = call i64 @"??$?D$01M@@YA?AU?$Vec@$01M@@AEBU0@0@Z"(ptr %t0, ptr %t1)
  store i64 %t2, ptr %m0, align 4
  %t3 = load ptr, ptr %v36, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 8
  %t5 = load ptr, ptr %v37, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 8
  %t7 = call i64 @"??$?D$01M@@YA?AU?$Vec@$01M@@AEBU0@0@Z"(ptr %t4, ptr %t6)
  store i64 %t7, ptr %m1, align 4
  call void @"??$join@$03M@@YA?AU?$Vec@$03M@@AEBU?$Vec@$01M@@0@Z"(ptr sret([16 x i8]) align 4 %ret, ptr %m0, ptr %m1)
  ret void
}

$"??$?D$03M@@YA?AU?$Vec@$03M@@AEBU0@0@Z" = comdat any

define linkonce_odr dso_local i32 @"??$width@$03@@YAHAEBU?$Bits@$03@@@Z"(ptr %a0) comdat {
L0:
  %v46 = alloca ptr, align 8
  store ptr %a0, ptr %v46, align 8
  ret i32 4
}

$"??$width@$03@@YAHAEBU?$Bits@$03@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$pick@$03@@YAHAEBU?$Bits@$03@@0@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v54 = alloca ptr, align 8
  %v55 = alloca ptr, align 8
  store ptr %a0, ptr %v54, align 8
  store ptr %a1, ptr %v55, align 8
  %t0 = load ptr, ptr %v54, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 4, %t1
  ret i32 %t2
}

$"??$pick@$03@@YAHAEBU?$Bits@$03@@0@Z" = comdat any

define linkonce_odr dso_local i32 @"??$pick@$03U?$Bits@$04@@@@YAHAEBU?$Bits@$03@@AEBU?$Bits@$04@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v60 = alloca ptr, align 8
  %v61 = alloca ptr, align 8
  store ptr %a0, ptr %v60, align 8
  store ptr %a1, ptr %v61, align 8
  %t0 = sub nsw i32 0, 4
  %t1 = load ptr, ptr %v60, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = sub nsw i32 %t0, %t2
  ret i32 %t3
}

$"??$pick@$03U?$Bits@$04@@@@YAHAEBU?$Bits@$03@@AEBU?$Bits@$04@@@Z" = comdat any

define linkonce_odr dso_local i64 @"??$?D$01M@@YA?AU?$Vec@$01M@@AEBU0@0@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %v36 = alloca ptr, align 8
  %v37 = alloca ptr, align 8
  store ptr %a0, ptr %v36, align 8
  store ptr %a1, ptr %v37, align 8
  %t0 = load ptr, ptr %v36, align 8
  %t1 = load ptr, ptr %v37, align 8
  %t2 = call i32 @"??$?DM@@YA?AU?$Vec@$00M@@AEBU0@0@Z"(ptr %t0, ptr %t1)
  store i32 %t2, ptr %m1, align 4
  %t3 = load ptr, ptr %v36, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 4
  %t5 = load ptr, ptr %v37, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 4
  %t7 = call i32 @"??$?DM@@YA?AU?$Vec@$00M@@AEBU0@0@Z"(ptr %t4, ptr %t6)
  store i32 %t7, ptr %m2, align 4
  %t8 = call i64 @"??$join@$01M@@YA?AU?$Vec@$01M@@AEBU?$Vec@$00M@@0@Z"(ptr %m1, ptr %m2)
  store i64 %t8, ptr %m0, align 4
  %t9 = load i64, ptr %m0, align 4
  ret i64 %t9
}

$"??$?D$01M@@YA?AU?$Vec@$01M@@AEBU0@0@Z" = comdat any

define linkonce_odr dso_local void @"??$join@$03M@@YA?AU?$Vec@$03M@@AEBU?$Vec@$01M@@0@Z"(ptr sret([16 x i8]) align 4 %ret, ptr %a0, ptr %a1) comdat {
L0:
  %v29 = alloca ptr, align 8
  %v30 = alloca ptr, align 8
  %v33 = alloca [16 x i8], align 4
  store ptr %a0, ptr %v29, align 8
  store ptr %a1, ptr %v30, align 8
  %t0 = getelementptr inbounds i8, ptr %v33, i64 4
  %t1 = getelementptr inbounds i8, ptr %v33, i64 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  %t3 = load ptr, ptr %v29, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v33, ptr align 4 %t3, i64 8, i1 false)
  %t4 = load ptr, ptr %v30, align 8
  %t5 = getelementptr inbounds i8, ptr %v33, i64 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t5, ptr align 4 %t4, i64 8, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %ret, ptr align 4 %v33, i64 16, i1 false)
  ret void
}

$"??$join@$03M@@YA?AU?$Vec@$03M@@AEBU?$Vec@$01M@@0@Z" = comdat any

define linkonce_odr dso_local i32 @"??$?DM@@YA?AU?$Vec@$00M@@AEBU0@0@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %v23 = alloca ptr, align 8
  %v24 = alloca ptr, align 8
  store ptr %a0, ptr %v23, align 8
  store ptr %a1, ptr %v24, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  %t0 = load ptr, ptr %v23, align 8
  %t1 = load float, ptr %t0, align 4
  %t2 = load ptr, ptr %v24, align 8
  %t3 = load float, ptr %t2, align 4
  %t4 = fmul float %t1, %t3
  store float %t4, ptr %m0, align 4
  %t5 = load i32, ptr %m0, align 4
  ret i32 %t5
}

$"??$?DM@@YA?AU?$Vec@$00M@@AEBU0@0@Z" = comdat any

define linkonce_odr dso_local i64 @"??$join@$01M@@YA?AU?$Vec@$01M@@AEBU?$Vec@$00M@@0@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %m0 = alloca [8 x i8], align 4
  %v29 = alloca ptr, align 8
  %v30 = alloca ptr, align 8
  %v33 = alloca [8 x i8], align 4
  store ptr %a0, ptr %v29, align 8
  store ptr %a1, ptr %v30, align 8
  %t0 = getelementptr inbounds i8, ptr %v33, i64 4
  %t1 = load ptr, ptr %v29, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v33, ptr align 4 %t1, i64 4, i1 false)
  %t2 = load ptr, ptr %v30, align 8
  %t3 = getelementptr inbounds i8, ptr %v33, i64 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t3, ptr align 4 %t2, i64 4, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %v33, i64 8, i1 false)
  %t4 = load i64, ptr %m0, align 4
  ret i64 %t4
}

$"??$join@$01M@@YA?AU?$Vec@$01M@@AEBU?$Vec@$00M@@0@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

