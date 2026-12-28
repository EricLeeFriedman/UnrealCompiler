target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v57 = alloca ptr, align 8
  %v59 = alloca ptr, align 8
  %v60 = alloca [4 x i8], align 4
  store ptr @"??$twice@M@@YAMH@Z", ptr %v57, align 8
  store ptr @"??$get@N@C@@QEBA?AU?$Opt@N@@H@Z", ptr %v59, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v60, i8 0, i64 4, i1 false)
  store i32 2, ptr %v60, align 4
  %t0 = load ptr, ptr %v57, align 8
  %t1 = call float %t0(i32 1)
  %t2 = fptosi float %t1 to i32
  %t3 = call i32 @"?take@@YAHP6AMH@Z@Z"(ptr @"??$twice@M@@YAMH@Z")
  %t4 = mul nsw i32 %t3, 10
  %t5 = add nsw i32 %t2, %t4
  %t6 = call i32 @"?take@@YAHP6AMH@Z@Z"(ptr @"??$twice@M@@YAMH@Z")
  %t7 = mul nsw i32 %t6, 100
  %t8 = add nsw i32 %t5, %t7
  %t9 = load ptr, ptr %v59, align 8
  call void %t9(ptr %v60, ptr sret([8 x i8]) align 8 %m0, i32 4)
  %t10 = load double, ptr %m0, align 8
  %t11 = fptosi double %t10 to i32
  %t12 = mul nsw i32 %t11, 1000
  %t13 = add nsw i32 %t8, %t12
  %t14 = call i32 @"?make@C@@QEAAHXZ"(ptr %v60)
  %t15 = mul nsw i32 %t14, 10000
  %t16 = add nsw i32 %t13, %t15
  ret i32 %t16
}

define linkonce_odr dso_local float @"??$twice@M@@YAMH@Z"(i32 %a0) comdat {
L0:
  %v17 = alloca i32, align 4
  store i32 %a0, ptr %v17, align 4
  %t0 = load i32, ptr %v17, align 4
  %t1 = mul nsw i32 %t0, 2
  %t2 = sitofp i32 %t1 to float
  ret float %t2
}

$"??$twice@M@@YAMH@Z" = comdat any

define linkonce_odr dso_local void @"??$get@N@C@@QEBA?AU?$Opt@N@@H@Z"(ptr %this, ptr sret([8 x i8]) align 8 %ret, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v50 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v50, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %ret, i8 0, i64 8, i1 false)
  %t0 = load i32, ptr %v50, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t0, %t2
  %t4 = sitofp i32 %t3 to double
  store double %t4, ptr %ret, align 8
  ret void
}

$"??$get@N@C@@QEBA?AU?$Opt@N@@H@Z" = comdat any

define linkonce_odr dso_local i32 @"?take@@YAHP6AMH@Z@Z"(ptr %a0) comdat {
L0:
  %v21 = alloca ptr, align 8
  store ptr %a0, ptr %v21, align 8
  %t0 = load ptr, ptr %v21, align 8
  %t1 = call float %t0(i32 3)
  %t2 = fptosi float %t1 to i32
  ret i32 %t2
}

$"?take@@YAHP6AMH@Z@Z" = comdat any

define linkonce_odr dso_local i32 @"?make@C@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v54 = alloca [4 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v54, i8 0, i64 4, i1 false)
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??$value@UC@@H@?$Args@M@@QEAAAEAU0@PEBUC@@P81@EBA?AU?$Opt@M@@H@ZH@Z"(ptr %v54, ptr %t0, ptr @"??$get@M@C@@QEBA?AU?$Opt@M@@H@Z", i32 5)
  %t2 = load i32, ptr %v54, align 4
  ret i32 %t2
}

$"?make@C@@QEAAHXZ" = comdat any

define linkonce_odr dso_local void @"??$get@M@C@@QEBA?AU?$Opt@M@@H@Z"(ptr %this, ptr sret([4 x i8]) align 4 %ret, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v50 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v50, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 4, i1 false)
  %t0 = load i32, ptr %v50, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t0, %t2
  %t4 = sitofp i32 %t3 to float
  store float %t4, ptr %ret, align 4
  ret void
}

$"??$get@M@C@@QEBA?AU?$Opt@M@@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??$value@UC@@H@?$Args@M@@QEAAAEAU0@PEBUC@@P81@EBA?AU?$Opt@M@@H@ZH@Z"(ptr %this, ptr %a0, ptr %a1, i32 %a2) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %this.addr = alloca ptr, align 8
  %v41 = alloca ptr, align 8
  %v42 = alloca ptr, align 8
  %v62 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v41, align 8
  store ptr %a1, ptr %v42, align 8
  store i32 %a2, ptr %v62, align 4
  %t0 = load ptr, ptr %v41, align 8
  %t1 = load ptr, ptr %v42, align 8
  %t2 = load i32, ptr %v62, align 4
  call void %t1(ptr %t0, ptr sret([4 x i8]) align 4 %m0, i32 %t2)
  %t3 = load float, ptr %m0, align 4
  %t4 = fptosi float %t3 to i32
  %t5 = load ptr, ptr %this.addr, align 8
  store i32 %t4, ptr %t5, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??$value@UC@@H@?$Args@M@@QEAAAEAU0@PEBUC@@P81@EBA?AU?$Opt@M@@H@ZH@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

