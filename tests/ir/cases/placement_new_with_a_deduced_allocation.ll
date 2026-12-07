target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v77 = alloca [68 x i8], align 4
  %v78 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v77, i8 0, i64 68, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v77, i8 0, i64 68, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v78, i8 0, i64 4, i1 false)
  %t0 = call i32 @"??$bind@UUser@@@?$TReg@$$A6AHXZUFPolicy@@@@QEAAHPEAUUser@@H@Z"(ptr %v77, ptr %v78, i32 7)
  ret i32 %t0
}

define linkonce_odr dso_local i32 @"??$bind@UUser@@@?$TReg@$$A6AHXZUFPolicy@@@@QEAAHPEAUUser@@H@Z"(ptr %this, ptr %a0, i32 %a1) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v68 = alloca ptr, align 8
  %v69 = alloca i32, align 4
  %v72 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v68, align 8
  store i32 %a1, ptr %v69, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??0?$TLocked@UFMode@@@@QEAA@AEAU?$TBase@UFMode@@@@@Z"(ptr %m0, ptr %t0)
  %t2 = call ptr @"??$?2UFMode@@@@YAPEAX_KAEBU?$TLocked@UFMode@@@@@Z"(i64 16, ptr %m0)
  %t3 = load ptr, ptr %v68, align 8
  %t4 = load i32, ptr %v69, align 4
  %t5 = call ptr @"??0?$Inst@UUser@@UFPolicy@@@@QEAA@PEAUUser@@H@Z"(ptr %t2, ptr %t3, i32 %t4)
  store ptr %t2, ptr %v72, align 8
  %t6 = load ptr, ptr %v72, align 8
  %t7 = getelementptr inbounds i8, ptr %t6, i64 8
  %t8 = load i32, ptr %t7, align 4
  %t9 = load ptr, ptr %this.addr, align 8
  %t10 = getelementptr inbounds i8, ptr %t9, i64 64
  %t11 = load i32, ptr %t10, align 4
  %t12 = mul nsw i32 %t11, 100
  %t13 = add nsw i32 %t8, %t12
  ret i32 %t13
}

$"??$bind@UUser@@@?$TReg@$$A6AHXZUFPolicy@@@@QEAAHPEAUUser@@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$TLocked@UFMode@@@@QEAA@AEAU?$TBase@UFMode@@@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v42 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v42, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v42, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = load ptr, ptr %v42, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 64
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t5, 1
  store i32 %t6, ptr %t4, align 4
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0?$TLocked@UFMode@@@@QEAA@AEAU?$TBase@UFMode@@@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?2UFMode@@@@YAPEAX_KAEBU?$TLocked@UFMode@@@@@Z"(i64 %a0, ptr %a1) comdat {
L0:
  %v48 = alloca i64, align 8
  %v49 = alloca ptr, align 8
  store i64 %a0, ptr %v48, align 8
  store ptr %a1, ptr %v49, align 8
  %t0 = load ptr, ptr %v49, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"??$?2UFMode@@@@YAPEAX_KAEBU?$TLocked@UFMode@@@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Inst@UUser@@UFPolicy@@@@QEAA@PEAUUser@@H@Z"(ptr %this, ptr %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v59 = alloca ptr, align 8
  %v60 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v59, align 8
  store i32 %a1, ptr %v60, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v59, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = load i32, ptr %v60, align 4
  store i32 %t4, ptr %t3, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0?$Inst@UUser@@UFPolicy@@@@QEAA@PEAUUser@@H@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

