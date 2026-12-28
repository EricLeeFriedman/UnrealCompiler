target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?f@@YAHPEBUFProperty@@AEBU?$TObjectPtr@UAActor@@@@@Z"(ptr %a0, ptr %a1) {
L0:
  %v41 = alloca ptr, align 8
  %v42 = alloca ptr, align 8
  store ptr %a0, ptr %v41, align 8
  store ptr %a1, ptr %v42, align 8
  %t0 = load ptr, ptr %v41, align 8
  %t1 = load ptr, ptr %v42, align 8
  %t2 = call ptr @"??B?$TObjectPtr@UAActor@@@@QEBAPEAUAActor@@XZ"(ptr %t1)
  %t3 = call ptr @"??$Get@H@FProperty@@QEBAPEAHPEAUUObject@@@Z"(ptr %t0, ptr %t2)
  %t4 = load i32, ptr %t3, align 4
  ret i32 %t4
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v45 = alloca [8 x i8], align 4
  %v46 = alloca [8 x i8], align 8
  %v47 = alloca [1 x i8], align 1
  store i32 4, ptr %v45, align 4
  %t0 = getelementptr inbounds i8, ptr %v45, i64 4
  store i32 5, ptr %t0, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v46, i8 0, i64 8, i1 false)
  store ptr %v45, ptr %v46, align 8
  %t1 = call i32 @"?f@@YAHPEBUFProperty@@AEBU?$TObjectPtr@UAActor@@@@@Z"(ptr %v47, ptr %v46)
  ret i32 %t1
}

define linkonce_odr dso_local ptr @"??B?$TObjectPtr@UAActor@@@@QEBAPEAUAActor@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"??B?$TObjectPtr@UAActor@@@@QEBAPEAUAActor@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$Get@H@FProperty@@QEBAPEAHPEAUUObject@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v26 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v26, align 8
  %t0 = load ptr, ptr %v26, align 8
  ret ptr %t0
}

$"??$Get@H@FProperty@@QEBAPEAHPEAUUObject@@@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

