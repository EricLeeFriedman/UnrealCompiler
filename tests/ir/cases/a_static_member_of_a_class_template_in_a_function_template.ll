target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call double @"??$f@H@@YANH@Z"(i32 3)
  %t1 = sitofp i32 100 to double
  %t2 = fmul double %t0, %t1
  %t3 = fptosi double %t2 to i32
  ret i32 %t3
}

define linkonce_odr dso_local double @"??$f@H@@YANH@Z"(i32 %a0) comdat {
L0:
  %v32 = alloca i32, align 4
  %v35 = alloca [8 x i8], align 8
  %v36 = alloca [8 x i8], align 8
  %v37 = alloca [8 x i8], align 8
  store i32 %a0, ptr %v32, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v35, i8 0, i64 8, i1 false)
  %t0 = load i32, ptr %v32, align 4
  %t1 = sitofp i32 %t0 to double
  %t2 = fmul double %t1, 0x3FD0000000000000
  store double %t2, ptr %v35, align 8
  call void @"??G?$TVec@N@@QEBA?AU0@AEBU0@@Z"(ptr @"?One@?$Consts@N@@2U?$TVec@N@@B", ptr sret([8 x i8]) align 8 %v36, ptr %v35)
  call void @"??$?DM@?$TVec@N@@QEBA?AU0@M@Z"(ptr @"?One@?$Consts@N@@2U?$TVec@N@@B", ptr sret([8 x i8]) align 8 %v37, float 0x4000000000000000)
  %t3 = load double, ptr %v36, align 8
  %t4 = load double, ptr %v37, align 8
  %t5 = sitofp i32 10 to double
  %t6 = fmul double %t4, %t5
  %t7 = fadd double %t3, %t6
  ret double %t7
}

$"??$f@H@@YANH@Z" = comdat any

define linkonce_odr dso_local void @"??G?$TVec@N@@QEBA?AU0@AEBU0@@Z"(ptr %this, ptr sret([8 x i8]) align 8 %ret, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v16 = alloca ptr, align 8
  %v22 = alloca [8 x i8], align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v16, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v22, i8 0, i64 8, i1 false)
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load double, ptr %t0, align 8
  %t2 = load ptr, ptr %v16, align 8
  %t3 = load double, ptr %t2, align 8
  %t4 = fsub double %t1, %t3
  store double %t4, ptr %v22, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %ret, ptr align 8 %v22, i64 8, i1 false)
  ret void
}

$"??G?$TVec@N@@QEBA?AU0@AEBU0@@Z" = comdat any

define linkonce_odr dso_local void @"??$?DM@?$TVec@N@@QEBA?AU0@M@Z"(ptr %this, ptr sret([8 x i8]) align 8 %ret, float %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v19 = alloca float, align 4
  %v23 = alloca [8 x i8], align 8
  store ptr %this, ptr %this.addr, align 8
  store float %a0, ptr %v19, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v23, i8 0, i64 8, i1 false)
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load double, ptr %t0, align 8
  %t2 = load float, ptr %v19, align 4
  %t3 = fpext float %t2 to double
  %t4 = fmul double %t1, %t3
  store double %t4, ptr %v23, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %ret, ptr align 8 %v23, i64 8, i1 false)
  ret void
}

$"??$?DM@?$TVec@N@@QEBA?AU0@M@Z" = comdat any

$"?One@?$Consts@N@@2U?$TVec@N@@B" = comdat any

@"?One@?$Consts@N@@2U?$TVec@N@@B" = linkonce_odr dso_local constant [8 x i8] c"\00\00\00\00\00\00\F8?", comdat, align 8

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

