target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local ptr @"??2@YAPEAX_KPEAX@Z"(i64 %a0, ptr %a1) {
L0:
  %v24 = alloca i64, align 8
  %v25 = alloca ptr, align 8
  store i64 %a0, ptr %v24, align 8
  store ptr %a1, ptr %v25, align 8
  %t0 = load ptr, ptr %v25, align 8
  ret ptr %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %v73 = alloca [16 x i8], align 8
  %v74 = alloca [4 x i8], align 4
  %v75 = alloca [4 x i8], align 4
  %v76 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v74, i8 0, i64 4, i1 false)
  store i32 3, ptr %v74, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v75, i8 0, i64 4, i1 false)
  store i32 4, ptr %v75, align 4
  call void @"??$c1@UStr@@AEAUSmall@@@@YAXPEAXAEAUSmall@@@Z"(ptr %v73, ptr %v74)
  %t0 = load i32, ptr %v73, align 4
  store i32 %t0, ptr %v76, align 4
  call void @"??$c1@UStr@@AEAUSmall2@@@@YAXPEAXAEAUSmall2@@@Z"(ptr %v73, ptr %v75)
  %t1 = load i32, ptr %v76, align 4
  %t2 = mul nsw i32 %t1, 10
  %t3 = load i32, ptr %v73, align 4
  %t4 = add nsw i32 %t2, %t3
  store i32 %t4, ptr %v76, align 4
  %t5 = load i32, ptr %v76, align 4
  %t6 = mul nsw i32 %t5, 10000
  %t7 = call i32 @"??$c2@UStr@@AEAUSmall@@@@YAHAEAUSmall@@@Z"(ptr %v74)
  %t8 = mul nsw i32 %t7, 1000
  %t9 = add nsw i32 %t6, %t8
  %t10 = call i32 @"??$c2@UStr@@AEAUSmall2@@@@YAHAEAUSmall2@@@Z"(ptr %v75)
  %t11 = mul nsw i32 %t10, 100
  %t12 = add nsw i32 %t9, %t11
  %t13 = add nsw i32 %t12, 0
  %t14 = call i32 @"??$c3@UStr@@AEAUSmall2@@@@YAHAEAUSmall2@@@Z"(ptr %v75)
  %t15 = add nsw i32 %t13, %t14
  %t16 = call ptr @"??$?0AEAUSmall@@@H@@QEAA@HAEAUSmall@@@Z"(ptr %m0, i32 1, ptr %v74)
  %t17 = load i32, ptr %m0, align 4
  %t18 = add nsw i32 %t15, %t17
  call void @"??1Str@@QEAA@XZ"(ptr %m0)
  ret i32 %t18
}

define linkonce_odr dso_local void @"??$c1@UStr@@AEAUSmall@@@@YAXPEAXAEAUSmall@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v49 = alloca ptr, align 8
  %v78 = alloca ptr, align 8
  store ptr %a0, ptr %v49, align 8
  store ptr %a1, ptr %v78, align 8
  %t0 = load ptr, ptr %v49, align 8
  %t1 = load ptr, ptr %v78, align 8
  %t2 = call ptr @"??$fwd@AEAUSmall@@@@YAAEAUSmall@@AEAU0@@Z"(ptr %t1)
  call void @"??BSmall@@QEBA?AUStr@@XZ"(ptr %t2, ptr sret([8 x i8]) align 4 %t0)
  ret void
}

$"??$c1@UStr@@AEAUSmall@@@@YAXPEAXAEAUSmall@@@Z" = comdat any

define linkonce_odr dso_local void @"??$c1@UStr@@AEAUSmall2@@@@YAXPEAXAEAUSmall2@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v49 = alloca ptr, align 8
  %v78 = alloca ptr, align 8
  store ptr %a0, ptr %v49, align 8
  store ptr %a1, ptr %v78, align 8
  %t0 = load ptr, ptr %v49, align 8
  %t1 = load ptr, ptr %v78, align 8
  %t2 = call ptr @"??$fwd@AEAUSmall2@@@@YAAEAUSmall2@@AEAU0@@Z"(ptr %t1)
  call void @"??BSmall2@@QEBA?AUStr@@XZ"(ptr %t2, ptr sret([8 x i8]) align 4 %t0)
  ret void
}

$"??$c1@UStr@@AEAUSmall2@@@@YAXPEAXAEAUSmall2@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$c2@UStr@@AEAUSmall@@@@YAHAEAUSmall@@@Z"(ptr %a0) comdat {
L0:
  %v78 = alloca ptr, align 8
  %v58 = alloca [8 x i8], align 4
  store ptr %a0, ptr %v78, align 8
  %t0 = load ptr, ptr %v78, align 8
  %t1 = call ptr @"??$fwd@AEAUSmall@@@@YAAEAUSmall@@AEAU0@@Z"(ptr %t0)
  call void @"??BSmall@@QEBA?AUStr@@XZ"(ptr %t1, ptr sret([8 x i8]) align 4 %v58)
  %t2 = load i32, ptr %v58, align 4
  call void @"??1Str@@QEAA@XZ"(ptr %v58)
  ret i32 %t2
}

$"??$c2@UStr@@AEAUSmall@@@@YAHAEAUSmall@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$c2@UStr@@AEAUSmall2@@@@YAHAEAUSmall2@@@Z"(ptr %a0) comdat {
L0:
  %v78 = alloca ptr, align 8
  %v58 = alloca [8 x i8], align 4
  store ptr %a0, ptr %v78, align 8
  %t0 = load ptr, ptr %v78, align 8
  %t1 = call ptr @"??$fwd@AEAUSmall2@@@@YAAEAUSmall2@@AEAU0@@Z"(ptr %t0)
  call void @"??BSmall2@@QEBA?AUStr@@XZ"(ptr %t1, ptr sret([8 x i8]) align 4 %v58)
  %t2 = load i32, ptr %v58, align 4
  call void @"??1Str@@QEAA@XZ"(ptr %v58)
  ret i32 %t2
}

$"??$c2@UStr@@AEAUSmall2@@@@YAHAEAUSmall2@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$c3@UStr@@AEAUSmall2@@@@YAHAEAUSmall2@@@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 4
  %v78 = alloca ptr, align 8
  store ptr %a0, ptr %v78, align 8
  %t0 = load ptr, ptr %v78, align 8
  %t1 = call ptr @"??$fwd@AEAUSmall2@@@@YAAEAUSmall2@@AEAU0@@Z"(ptr %t0)
  call void @"??BSmall2@@QEBA?AUStr@@XZ"(ptr %t1, ptr sret([8 x i8]) align 4 %m0)
  %t2 = load i32, ptr %m0, align 4
  call void @"??1Str@@QEAA@XZ"(ptr %m0)
  ret i32 %t2
}

$"??$c3@UStr@@AEAUSmall2@@@@YAHAEAUSmall2@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0AEAUSmall@@@H@@QEAA@HAEAUSmall@@@Z"(ptr %this, i32 %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v68 = alloca i32, align 4
  %v78 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v68, align 4
  store ptr %a1, ptr %v78, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v78, align 8
  %t3 = call ptr @"??$fwd@AEAUSmall@@@@YAAEAUSmall@@AEAU0@@Z"(ptr %t2)
  call void @"??BSmall@@QEBA?AUStr@@XZ"(ptr %t3, ptr sret([8 x i8]) align 4 %t1)
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??$?0AEAUSmall@@@H@@QEAA@HAEAUSmall@@@Z" = comdat any

define linkonce_odr dso_local void @"??1Str@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Str@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$fwd@AEAUSmall@@@@YAAEAUSmall@@AEAU0@@Z"(ptr %a0) comdat {
L0:
  %v21 = alloca ptr, align 8
  store ptr %a0, ptr %v21, align 8
  %t0 = load ptr, ptr %v21, align 8
  ret ptr %t0
}

$"??$fwd@AEAUSmall@@@@YAAEAUSmall@@AEAU0@@Z" = comdat any

define linkonce_odr dso_local void @"??BSmall@@QEBA?AUStr@@XZ"(ptr %this, ptr sret([8 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = call ptr @"??0Str@@QEAA@HH@Z"(ptr %ret, i32 %t1, i32 2)
  ret void
}

$"??BSmall@@QEBA?AUStr@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$fwd@AEAUSmall2@@@@YAAEAUSmall2@@AEAU0@@Z"(ptr %a0) comdat {
L0:
  %v21 = alloca ptr, align 8
  store ptr %a0, ptr %v21, align 8
  %t0 = load ptr, ptr %v21, align 8
  ret ptr %t0
}

$"??$fwd@AEAUSmall2@@@@YAAEAUSmall2@@AEAU0@@Z" = comdat any

define linkonce_odr dso_local void @"??BSmall2@@QEBA?AUStr@@XZ"(ptr %this, ptr sret([8 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = call ptr @"??0Str@@QEAA@HH@Z"(ptr %ret, i32 %t1, i32 2)
  ret void
}

$"??BSmall2@@QEBA?AUStr@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Str@@QEAA@HH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v31 = alloca i32, align 4
  %v32 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v31, align 4
  store i32 %a1, ptr %v32, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v31, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  %t4 = load i32, ptr %v32, align 4
  store i32 %t4, ptr %t3, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Str@@QEAA@HH@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

