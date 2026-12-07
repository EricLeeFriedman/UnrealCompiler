target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?r1@@YAHAEBU?$V2@M@@0@Z"(ptr %a0, ptr %a1) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v46 = alloca ptr, align 8
  %v47 = alloca ptr, align 8
  %v49 = alloca [4 x i8], align 4
  store ptr %a0, ptr %v46, align 8
  store ptr %a1, ptr %v47, align 8
  %t0 = load ptr, ptr %v46, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v49, ptr align 4 %t0, i64 4, i1 false)
  %t1 = load ptr, ptr %v47, align 8
  %t2 = call i32 @"??$Concat@M@@YA?AU?$V2@M@@AEBU0@0@Z"(ptr %v49, ptr %t1)
  store i32 %t2, ptr %m0, align 4
  %t3 = load float, ptr %m0, align 4
  %t4 = fptosi float %t3 to i32
  ret i32 %t4
}

define dso_local i32 @"?r2@@YAHAEBU?$V2@M@@0@Z"(ptr %a0, ptr %a1) {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v50 = alloca ptr, align 8
  %v51 = alloca ptr, align 8
  store ptr %a0, ptr %v50, align 8
  store ptr %a1, ptr %v51, align 8
  %t0 = load ptr, ptr %v50, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %t0, i64 4, i1 false)
  %t1 = load ptr, ptr %v51, align 8
  %t2 = call i32 @"??$Concat@M@@YA?AU?$V2@M@@AEBU0@0@Z"(ptr %m0, ptr %t1)
  store i32 %t2, ptr %m1, align 4
  %t3 = load float, ptr %m1, align 4
  %t4 = fptosi float %t3 to i32
  ret i32 %t4
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v54 = alloca [4 x i8], align 4
  %v55 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v54, i8 0, i64 4, i1 false)
  %t0 = sitofp i32 1 to float
  store float %t0, ptr %v54, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v55, i8 0, i64 4, i1 false)
  %t1 = sitofp i32 2 to float
  store float %t1, ptr %v55, align 4
  %t2 = call i32 @"?r1@@YAHAEBU?$V2@M@@0@Z"(ptr %v54, ptr %v55)
  %t3 = call i32 @"?r2@@YAHAEBU?$V2@M@@0@Z"(ptr %v55, ptr %v55)
  %t4 = mul nsw i32 %t3, 10
  %t5 = add nsw i32 %t2, %t4
  %t6 = call i32 @"??$Concat@U?$V2@M@@U1@AEAU1@@@YA?A_TAEBU?$V2@M@@0AEAU0@@Z"(ptr %v54, ptr %v55, ptr %v55)
  store i32 %t6, ptr %m0, align 4
  %t7 = load float, ptr %m0, align 4
  %t8 = fptosi float %t7 to i32
  %t9 = mul nsw i32 %t8, 100
  %t10 = add nsw i32 %t5, %t9
  ret i32 %t10
}

define linkonce_odr dso_local i32 @"??$Concat@M@@YA?AU?$V2@M@@AEBU0@0@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %v28 = alloca ptr, align 8
  %v29 = alloca ptr, align 8
  store ptr %a0, ptr %v28, align 8
  store ptr %a1, ptr %v29, align 8
  %t0 = load ptr, ptr %v28, align 8
  %t1 = load ptr, ptr %v29, align 8
  call void @"??H?$V2@M@@QEBA?AU0@AEBU0@@Z"(ptr %t0, ptr sret([4 x i8]) align 4 %m0, ptr %t1)
  %t2 = load i32, ptr %m0, align 4
  ret i32 %t2
}

$"??$Concat@M@@YA?AU?$V2@M@@AEBU0@0@Z" = comdat any

define linkonce_odr dso_local i32 @"??$Concat@U?$V2@M@@U1@AEAU1@@@YA?A_TAEBU?$V2@M@@0AEAU0@@Z"(ptr %a0, ptr %a1, ptr %a2) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v41 = alloca ptr, align 8
  %v42 = alloca ptr, align 8
  %v57 = alloca ptr, align 8
  store ptr %a0, ptr %v41, align 8
  store ptr %a1, ptr %v42, align 8
  store ptr %a2, ptr %v57, align 8
  %t0 = load ptr, ptr %v41, align 8
  %t1 = load ptr, ptr %v42, align 8
  %t2 = call i32 @"??$Concat@M@@YA?AU?$V2@M@@AEBU0@0@Z"(ptr %t0, ptr %t1)
  store i32 %t2, ptr %m1, align 4
  %t3 = load ptr, ptr %v57, align 8
  %t4 = call i32 @"??$Concat@M@@YA?AU?$V2@M@@AEBU0@0@Z"(ptr %m1, ptr %t3)
  store i32 %t4, ptr %m0, align 4
  %t5 = load i32, ptr %m0, align 4
  ret i32 %t5
}

$"??$Concat@U?$V2@M@@U1@AEAU1@@@YA?A_TAEBU?$V2@M@@0AEAU0@@Z" = comdat any

define linkonce_odr dso_local void @"??H?$V2@M@@QEBA?AU0@AEBU0@@Z"(ptr %this, ptr sret([4 x i8]) align 4 %ret, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v16 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v16, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 4, i1 false)
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load float, ptr %t0, align 4
  %t2 = load ptr, ptr %v16, align 8
  %t3 = load float, ptr %t2, align 4
  %t4 = fadd float %t1, %t3
  store float %t4, ptr %ret, align 4
  ret void
}

$"??H?$V2@M@@QEBA?AU0@AEBU0@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

