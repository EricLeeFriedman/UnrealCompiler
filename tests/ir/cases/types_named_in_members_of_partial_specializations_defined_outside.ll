target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v44 = alloca [1 x i8], align 1
  %v45 = alloca [8 x i8], align 8
  %v46 = alloca [8 x i8], align 8
  %v47 = alloca [16 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v45, i8 0, i64 8, i1 false)
  %t0 = sitofp i32 5 to double
  store double %t0, ptr %v45, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v46, i8 0, i64 8, i1 false)
  %t1 = sitofp i32 2 to double
  store double %t1, ptr %v46, align 8
  call void @"??R?$Q@NU?$V@$02N@@U1@@@QEAA?AUResult@0@AEBU?$V@$02N@@0@Z"(ptr %v44, ptr sret([16 x i8]) align 8 %v47, ptr %v45, ptr %v46)
  %t2 = load double, ptr %v47, align 8
  %t3 = getelementptr inbounds i8, ptr %v47, i64 8
  %t4 = load double, ptr %t3, align 8
  %t5 = fadd double %t2, %t4
  %t6 = fptosi double %t5 to i32
  ret i32 %t6
}

define linkonce_odr dso_local void @"??R?$Q@NU?$V@$02N@@U1@@@QEAA?AUResult@0@AEBU?$V@$02N@@0@Z"(ptr %this, ptr sret([16 x i8]) align 8 %ret, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v39 = alloca ptr, align 8
  %v40 = alloca ptr, align 8
  %v42 = alloca [16 x i8], align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v39, align 8
  store ptr %a1, ptr %v40, align 8
  %t0 = load ptr, ptr %v39, align 8
  %t1 = load double, ptr %t0, align 8
  %t2 = load ptr, ptr %v40, align 8
  %t3 = load double, ptr %t2, align 8
  %t4 = fsub double %t1, %t3
  store double %t4, ptr %v42, align 8
  %t5 = getelementptr inbounds i8, ptr %v42, i64 8
  %t6 = sitofp i32 1 to double
  store double %t6, ptr %t5, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %ret, ptr align 8 %v42, i64 16, i1 false)
  ret void
}

$"??R?$Q@NU?$V@$02N@@U1@@@QEAA?AUResult@0@AEBU?$V@$02N@@0@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

